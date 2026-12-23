# ScriptCommands::Dialog::update (0x2fca38, 376 B): near match

Source: `ScriptCommandsDialogUpdate.cpp` (unit `script-commands-dialog-update`,
GOT generic, removed from config).

obj_size 376 = retail. The instruction content is the same, but the
blocks are laid out differently. Retail keeps the `index >= 0 && idle`
animation body inline (`cmp r3,#0; beq` skips it) and places the
screen-press/canSkipDialog block and the `index < 0` listen block at the
end through `beq +2; b far` pairs. GCC 4.4 predicts `animationDone == 0`
false and moves the body out of line. Tried: nested `if (speaker &&
animationDone == 0)`, `idle` computed first with split
`index < 0` / `index >= 0` branches (in both orders), and a bool field
(strb, worse).

## Block-order analysis (r19-less, saved form recompiled unchanged)

Only the animation body differs. With the plain test it has a frequency of 1799 and a 29% branch (guarded
call), so it forms its own trace behind the main path. Retail has it straight after the
`index >= 0` / idle test. That needs the idle test to prefer the body when the traces are connected. A
condition evaluated through a temporary (`&&` with a call or other side effect in it) makes that test 50/50
and the body about 2465. This is still not enough: on a tie GCC takes the longer trace, which is the main
path. Something that puts the body above 50% is missing. The form count is at least 5, so nothing was compiled.

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged, no new form compiled)

This replaces the analysis above, which overlooked four of the five differences. Compared with the listing,
the saved form differs in these points and in no others:

1. The animation body stands behind the main path. Retail has it straight after the idle test, and retail has
   **two copies** of the `listening` test (`movs r3, #69; ldrb; cmp`), one at the end of the body and one at 0x2fcb94.
2. `animationDone` (+36) is loaded before the null test of the speaker (0x2fca96), not after it.
3. The final `screenPressed` test falls through to the epilogue; the end block stands behind the two time tests.
4. The mask is made from `isCurrentAnimation` and applied to `isAnimationEnded` (0x2fcad0 to 0x2fcad8). Ours does the
   opposite and needs one more move.
5. `mov r0, sl` stands after the store to +52 before the first `setText`. In the saved form it stands before it.

Causes (each shown on a snippet with unrelated types, or by a rule already confirmed in this project):

- 1 and 2: `index >= 0 && done == 0` with **both operands plain locals** is folded by GCC (`fold_truthop`, Thumb branch cost
  2) into one condition `index >= 0 & done == 0`. The tree profile sees one branch (29%, call). The expander then
  makes two jumps, and only the RTL heuristics predict them: 79% for the sign test and 50% for the other one.
  This is also why retail materialises `done == 0` with `negs; adcs`. With a
  `bool` local the fold does not happen, because the second operand is not a comparison. `done` is a local that is read before the
  null test, which is difference 2.
- 1, second half: the listen test is a separate `if` after the body, not its `else`. The true edge of the body skips the
  second test of `done` (jump threading), so the body ends in the `listening` test, and bb-reorder copies that
  8-byte block for the other path.
- 3: the end condition is stored in a `bool` before it is tested. Then the last test has a probability of 50%, not
  the 61% of the early-return heuristic.
- 4: `current && ended`, in this order.
- 5: `MenuManager::setText` returns `bool` (already declared so in the unit).

A simulation of bb-reorder on the predicted flow graph (tree frequencies 8500, 2465, 8500, 4250, 1232 for the
speaker, body, done, listening and listen blocks, updated for the two threaded edges) gives retail's order for all 22 blocks,
including the copied one. The result does not change while the `done` block has a frequency between 2100 and 2850
(predicted 2677) and its true edge at least 50% (predicted 67%).

### Proposed form (not compiled), for `src/game/scripting/ScriptCommands.cpp`

Place it between `Dialog::skip` and `Dialog::setup` or wherever the unit order requires it. New declarations: `static AnimationManager*
AnimationManager::getInstance()`, `static bool AnimationManager::isSubAnimation(int animation)` and
`int AnimationManager::getAnimation(const Data::AnimationSet& set, int animation) const` if missing,
`bool CharacterAnimator::isCurrentAnimation(int animation, bool sub) const`,
`bool CharacterAnimator::isAnimationEnded(bool sub) const`, `bool ScriptManager::canSkipDialog() const`,
`void ScriptManager::setCanSkipDialog(bool)`, and `bool screenPressed` at ScriptManager+24.

```cpp
bool Dialog::update(int elapsed)
{
    Character* speaker = static_cast<Character*>(script->target);
    Application::GetInstance();
    AnimationManager::getInstance();
    ScriptManager* manager = ScriptManager::getInstance();
    MenuManager* menu = MenuManager::getInstance();
    soundTime -= elapsed;
    displayTime -= elapsed;
    textTime -= elapsed;
    if (manager->screenPressed && manager->canSkipDialog()) {
        end();
        manager->setCanSkipDialog(false);
    }
    int index = animation >= 0
        ? AnimationManager::getInstance()->getAnimation(speaker->animator, animation)
        : -1;
    int done = animationDelay;
    if (speaker) {
        if (index >= 0 && done == 0) {
            bool sub = !AnimationManager::isSubAnimation(index);
            bool current = speaker->animator.isCurrentAnimation(animation, sub);
            bool ended = speaker->animator.isAnimationEnded(sub);
            animationDelay = current && ended;
        }
        if (done == 0 && !listening)
            setListenAnimation();
    }
    bool finished = ((currentScriptSoundCompleted || currentScriptSound == -1) && textTime <= 0
                     && displayTime <= 0)
        || manager->screenPressed;
    if (finished) {
        manager->setAnimBarsDown(ECinematics_hud::ANIM_DOWN);
        manager->setAnimBarsUp(ECinematics_hud::ANIM_UP);
        displayTime = -1;
        menu->setText(MenuManager::TEXT_DIALOG, -1, 0);
        menu->hideDialogArrow();
        MenuManager::getInstance()->setText(MenuManager::TEXT_DIALOG_NAME, -1, 0);
        MenuManager::getInstance()->setText(MenuManager::TEXT_DIALOG_NAME_HIGH, -1, 0);
        if (!listening)
            setListenAnimation();
        return true;
    }
    return false;
}
```

Prediction: 376 bytes, all five differences gone. Confidence about 85%. The remaining risk is the register choice in the
first blocks and the effect of the new declarations on `GetMetatypeFromName`-like functions of the unit
(declaration UIDs), so the whole unit has to be checked again.
Attempts: at least 5, unchanged.
