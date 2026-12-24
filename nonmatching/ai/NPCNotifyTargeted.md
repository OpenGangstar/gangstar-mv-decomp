# NPC::notifyTargeted (object match, not selected yet)

- Symbol: `_ZN3NPC14notifyTargetedEbP9Character`, 0x325f04 (Thumb 0x325f05), 136 bytes.
- Source: `NPCNotifyTargeted.cpp`. Flags: the usual Thumb GOT flags (`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-rtti -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`), mode `miami_got_generic_v1`.
- Result of the form in the source file: object match, see the last section. The older form, described in the next lines, had the retail size with 25 differing bytes outside relocations, the first at +0x46.
- Remaining difference: two cold blocks come out in the wrong order. In retail, the `onTargeted(5)` block (NPC vtable +0xcc) comes before the "player targets a cop" block, at +0x5e and +0x6c. GCC 4.4 emits them in the opposite order. Everything else, including all instructions in each block, matches retail.
- About 14 source forms tried; none changed the block order:
  - `&&` merged into the condition, swapped `==` operands, a local player pointer, an empty-then/else-if form;
  - if/else and early-return forms of the targeter store;
  - an inline helper for the cop check or for the player compare;
  - nesting the melee or `targeted` checks.
- Next idea: the original may use a different structure, such as a switch on the targeter or a helper that is not inlined at that point. `-fno-reorder-blocks` has not been tried and is not an allowed per-unit flag.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Remaining difference: the order of two cold blocks. In the saved form both have the same frequency (160), because both
tests get 6.7% (pointer predictor and call predictor). Retail needs the `onTargeted(5)` block to be the hotter one;
the simulation gives retail's order from 6.8% on.

The early return predictor would raise that test to 10.1%. It applies when the block after the test, here the final
store, jumps to the return. That happens when another branch follows it in the source:

```cpp
void NPC::notifyTargeted(bool targeted, Character* character)
{
    Application::GetInstance();
    if (targeted) {
        if (WeaponManager::isMeleeWeapon(character->getWeapon()->getWeaponType()))
            return;
        if (Player::s_player == character) {
            if (GameObjectManager::isCop(this))
                WantedLevelManager::getInstance()->incrementMayhemPoints(0);
        }
        if (!m_targeter)
            onTargeted(5);
        m_targeter = character;
    } else {
        m_targeter = 0;
    }
}
```

Prediction: covers the difference, as long as the first test keeps at least 50% on the clearing path (the simulation
fails at 39%). Confidence: about 45%. The note above lists "if/else forms of the targeter store" without the source,
so this form may already have been tried. Check that before spending an attempt.

## Diagnosis r21-d5 (saved form recompiled unchanged; the proposed form is not compiled)

The first test of the form above gets 29 % / 71 % when the clearing branch is the final `else`, and the pointer test 10.1 %. The simulation with these values gives retail's order of the two cold blocks. The statement that this form was "already tried" can still not be checked.

Attempts: about 14 compared with retail, plus 6 counted for reduced snippets that repeat part of this function (the tests and the store). The limit is reached.

## Approved extra compile, round 21: object match

Attempts so far: 21 (about 14 compared with retail, 6 snippets in round 21, and this form, the one extra compile that
the user approved). No attempt is left.

`NPCNotifyTargeted.cpp` now holds the approved form: the earlier file with only the body replaced, compiled with the
flags of unit `tu-npc`. The object has 136/136 bytes with no differing byte outside relocations. The six calls name
the functions that retail calls, and the one GOT reference is `Player::s_player`. It has not been linked or verified by
`tryunit`, so it earns no credit yet.

Folding it into `src/game/ai/NPC.cpp` needs two other names in the body, because the class view of the unit differs:
the virtual at +0xcc is `playSFX` there (`onTargeted` here), and the member at +0x4b8 is the integer `unknown4b8`
(`m_targeter`, a `Character*`, here). The unit also lacks `WeaponManager::isMeleeWeapon` and the declaration of the
function. The approved text had to stay word for word, so this was not done. It needs a decision by the coordinator.
