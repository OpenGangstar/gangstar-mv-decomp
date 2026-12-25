# ScriptCommands.cpp: open functions after the TU merge

Update 2026-12-26: `UpdateCheckpoint` has been matched with attempt 29. See
`docs/matches/ScriptCommands-UpdateCheckpoint-research.md`. Its patches were removed.

Update 2026-12-26: `ActorDriveBad::update` has been matched with attempt 9. See
`docs/matches/ActorDriveBad-update-research.md`. No function of this file is open any more, and
`ScriptCommandsOpen.patch` was removed. The sections below are history.

`ScriptCommandsOpen.patch` applies to `src/game/scripting/ScriptCommands.cpp` as of the commit
that adds it. It adds the best draft of each open function, plus the declarations they need. The
first version of the patch compiled with the unit's flags, and the functions selected at that time
still matched at object level. The figures below were measured with that version. The present patch
is the same set of drafts, without those matched since, carried over to the current source. The last
carry-over was only checked to apply; it was not compiled. None of the drafts is credited.

Sizes are draft/retail bytes. "Diff" is the number of differing bytes outside relocated fields, in an object comparison.

| Function | Retail address | Size | Diff | What differs |
|---|---|---|---|---|
| UpdateCheckpoint | 0x2fcf58 | 648/648 | 292 | place of two blocks, a second `result = 1`, registers |
| ActorDriveBad::update | 0x2fd3b8 | 880/884 | 561 | see below |

Dialog::setup, ActorSetAnim2::setup and ActorWaitStop::skip have since been matched. The only change
was the return type of the callee: `MenuManager::setText`, `Character::setAnimation2` and
`Character::moveTo(vector3d)` return bool. With an ignored return value GCC sets `this` last, as
retail does. This is worth checking wherever only the order of the argument moves differs.

The bool `setText` does not change Dialog::update: its size and block order stay the same. Dialog::update
has had at least five forms, so one form or none is left.

ActorDriveBad::update has the retail instructions apart from three places. Retail keeps a separate
register copy of the vehicle pointer in the first compare and in the crash-flag block, and it
compares `wantedLevel` with `level` in the other operand order. The offsets in the byte count
follow from those four missing bytes. Declaring `target` as `Vehicle*` fixed the operand order of
the first compare.

Four more forms of ActorDriveBad::update were compiled (six in all, so the limit is reached). An
inline `int getLevel() const { return level; }` on WantedLevelManager, used for the local `level`, gives
the retail operand order of `wantedLevel < level`; it is in the patch since round 29. The other two places did
not change with user locals for `target`, with `target` as `LevelObject*` and casts, or with an inline
getter for `target` (which also turns the operands of a compare that was right). The dumps
show why the copies are missing: GCC gives the loaded `target` and the PRE phi of its reload one
variable. Retail keeps them apart, and on the edge where `vehicle == target` the phi takes `vehicle`.

UpdateCheckpoint forms tried: nested conditions per metatype, an `allowed` flag with a separate
message variable, the same with a `switch`, a message chosen from the metatype, and a message set
in each case. The `switch` gives the retail test order for metatypes 44 and 57.

The earlier notes for Dialog and the static buffers are in this folder.

## Flag tests and block order

StoryWaitPhoto::update, ActorWaitGetIn::update and ActorUpdateVehicleInteraction::setup have since been
matched. The first and the last differed only in the order of the out-of-line blocks. The cause was the form of a flag test: `(flags & mask) == mask` compiles to the same instructions as `flags & mask`, but GCC 4.4 gives
the branch another probability, and the block order follows from the probabilities. A bool helper such as

    bool hasState(unsigned int state) const { return (stateFlags & state) == state; }

gives the retail order. ActorGoTo::setup, ActorFollowTarget::setup and ActorFollowPath::skip have also been
matched since, each in one form beyond the limit of six. The first and the last needed only `isInVehicle`
written as `hasState(0x400) && getVehicle()`. ActorFollowTarget::setup already had the flag test in that
form. It also needed `clamp` as `min_(max_(value, low), high)` and the result assigned back to the
variable that is passed to `clamp`. With a separate variable for the clamped value, `factor * maxSpeed`
is compiled with `maxSpeed` as the first operand; assigned back, `factor` comes first, as in retail.

ActorWaitGetIn::update needed the found vehicle and its driver to come from inline helpers. A value
that an inlined helper returns gets a later SSA version, and GCC orders the operands of a compare by
version.

## ActorUpdateVehicleInteraction::setup

The function is now selected and exact after linking, with the saved sixth form unchanged. Its switch
table (0x5bc680, 48 bytes) is directly before the three vehicle transition tables (0x5bc6b0, 240 bytes),
and all four are in one plain `.rodata`. The verifier accepts that section since got-tools v3.7.15, which
allows named objects as parts of a shared `.rodata`.

## Attempt counts (2026-12-24)

| Function | Forms so far | Basis |
|---|---|---|
| UpdateCheckpoint | 5 of 6 | the five forms listed above; the ledger had no row |
| ActorDriveBad::update | 7 | see above, and round 29 at the end |
| Dialog::update | at least 5 | not established |

No new form was compiled for the functions whose count is not established or is at the limit.

## UpdateCheckpoint: what the listing and the dumps show

The saved draft was recompiled unchanged, alone on the current source: 648 of 648 bytes, 297 differ, as
before. Three facts separate it from retail:

- Retail has one copy of the block that shows the checkpoint and then tests the message
  (`displayOnMinimap(checkpoint, true, true); if (text != -1)`, 0x2fd0be), and every path goes through the
  test, also those where the message is a constant. In the draft the first VRP pass threads the
  `!result` test, so that block gets several predecessors, and the first dominator pass then threads the
  message test and copies the block. A correct form must keep that test unthreaded to the end.
- After the `!complete` branch retail returns 1 directly, and after a completed checkpoint it goes straight to
  the code that clears the objective. The draft tests `complete` again on both paths, because VRP joins the
  two `result = true` edges in one block. A `return true` in the `!complete` branch should remove the join.
- Retail places the `!complete` branch in line and the wanted-level block at the end. Both have a call, so
  GCC gives them 50% each, and the order probably follows the source: `if (!complete)` first.

Retail also sets the message in each of the cases 44 and 57 (0x2fd096, 0x2fd0b6), where the draft computes it
from the metatype. The last two points and the message per case are easy to write, but no form was found that
explains the first. The remaining attempt was therefore not used.

## StoryWaitCheckpointVehicle::read: matched with the fifth form

The offset of the source path string goes to sl, as in retail, when the byte-reversal branch is estimated at
61% instead of 50% for all fields between the two strings. That needs an inline helper that contains both the
`readAs` call and the reversal, and that only the late inliner copies. GCC then keeps the helper's own estimate
(the branch around the reversal goes to the return block).

Form 4 used the helper in this record only and still had the 8 differing bytes. The helper for `unsigned int`
had just two callers there, so the early inliner took it (removing the function pays for two copies) and its
branch went back to 50%. In form 5 the neighbouring StoryWait records use the same helper. With more
callers it is left to the late inliner, and the function is exact.

## UpdateCheckpoint: reading of the whole listing (r19-less)

The draft in the patch was recompiled unchanged with the current source (648 bytes, retail 648; 5 of 6 attempts
used). Three differences in control flow explain the block order:

- Retail tests the message once, after displayOnMinimap (`adds r2, r7, #1`, 0x2fd0ca), for all five ways to set it.
  In the draft jump threading resolves this test for each constant, and displayOnMinimap appears twice.
- Metatypes 44 and 57 have their own tests of the vehicle state and set 12314 and 12315 there. The draft joins
  the two tests and computes the message from the metatype afterwards.
- When `complete` is false, retail returns true directly. The draft tests `complete` again.

The last two are plain source changes: set the message in each case, and `return true`. A form with a message set
in each case was already tried. What keeps retail's message test from being threaded is not known, so no form
explains every difference, and the last attempt is unused. Nested `if` statements do not bear on it, since no
condition here joins calls. West Coast Hustle has no counterpart.

## Round 21 analysis (saved forms recompiled unchanged)

- `UpdateCheckpoint` (0x2fcf58): retail returns true directly when the checkpoint is not complete, sets texts 12314 and 12315
  in the cases for types 44 and 57, and has one shared display block with a `text != -1` test that GCC did not thread. That
  needs a block of more than 15 statements or a separate block for the test. No natural form was found.
- `ActorDriveBad::update` (0x2fd3b8): not analysed in this round.

## ActorDriveBad::update: round 21 (r21-d21)

The saved draft was compiled again unchanged with dumps: 367 instructions against 369, aligned ratio 0.959. Only the three
known places differ. The first two have one cause. In the `uncprop` dump the loaded `target` (`prephitmp_13`, `_97`) and
the PHI of its reload (`_442`, `_440`) belong to one variable, so no copy is needed. The other loads of `target` stay in
`D.39502`. In retail the load before each PHI is a separate variable: `ldr r2; adds r3, r0, #0; cmp r0, r2` takes the PHI
value from `vehicle` on the equal edge, and `ldr r3; adds r0, r3, #0` copies the load. The third place is solved by the
`getLevel()` getter described above. No source form that separates the two variables is known. No proposal; no new form was
compiled (6 of 6 used).

Free recheck 2026-12-25 (not counted): `nonmatching/scripting/ScriptCommandsOpen.patch` (UpdateCheckpoint) in today's `tu-script-commands`: 648/648, 297 differing bytes.

Free recheck 2026-12-25 (not counted): `nonmatching/scripting/ScriptCommandsOpen.patch` (ActorDriveBad::update) in today's `tu-script-commands`: 880/884, 561 differing bytes.

Update 2026-12-25: `ActorSetWeapon::setWeapon` and `Dialog::update` have been matched and are no longer in the patch. See
`docs/matches/ActorSetWeapon-setWeapon-research.md`. The patch applies to the current `ScriptCommands.cpp`.

Update 2026-12-25: `RaceStart::update` has been matched and is no longer in the patch. See
`docs/matches/RaceStart-update-research.md`.

## ActorDriveBad::update: round 29 (r29-w7), 7 attempts in total

One form was compiled: the `getLevel()` getter together with a separate user local for each of the four loads (`last`, `car`,
`crashed`, `moving`). It has 880 bytes against 884, with 560 differing bytes, all of them from the two missing copies (0x22 and
0x148) and the offsets after them. The operand order of `wantedLevel < level` is right. The patch has the getter without the
locals. That combination was compiled in an earlier round, but not again after this edit.

Why the locals do not help, from the dumps: PRE gives `car` and `moving` the value of its own phi, and these two variables are
then propagated away. In the `uncprop` dump the phi has the variable of its remaining user argument (`last`, `crashed`), so the load
and the phi are one variable again. Retail takes `vehicle` as the phi argument on the equal edge. A likely reason, not checked in a
dump: the dominator pass puts `vehicle` there, and `uncprop` undoes it only when the old argument has the same variable as the phi.
Separate variables would then explain both missing copies. The variables stay apart only when their types are
incompatible or when both are user variables, so the phi would have to be tied to another user variable, for example through a later merge.
No natural form with that property was found.

Update 2026-12-25: `StoryWaitEscape::hasEscapedFrom` has been matched and is no longer in the patch. See
`docs/matches/StoryWaitEscape-hasEscapedFrom-research.md`. The patch applies to the current `ScriptCommands.cpp`.

## UpdateCheckpoint: attempts 6 to 8 (r30-w7, 2026-12-25), parked, 8 in total

The question of the unthreaded message test has an answer now. An inlined constructor leaves a label at its end, and the label keeps
a block boundary (first seen in `RetroEffect::draw2d`). When the last `displayOnMinimap` call is made by an inline constructor, the test
`text != -1` is no longer in the block with the phi of `text`, and it stays one test for all five values, as in retail. The class
(`CheckpointMarker` in the patch) is inferred from this effect only; its name and purpose are made up.

| Attempt | Change | Size | Result |
|---:|---|---:|---|
| 6 | the constructor, the texts set in the cases 44 and 57, `return true` when `complete` is false | 656 | message block as in retail; direct edges for both `result = true` paths; the result is in r0 and `result = 1` is set again after the objective is cleared; the wanted-level block is in line |
| 7 | 6 with `result = true` in place of `return true`, wanted-level code in the `else` | 644 | the `!complete` block in line and the result kept in one variable, as in retail; both `result = true` paths share one block that tests `complete` again |
| 8 | 6 with `if (result & complete)` | 656 | the result is in r5 and is not set again, as in retail; the condition becomes one `tst`, retail has two compares |

The patch holds attempt 7. What is left, from the dumps:

- Retail has the structure of attempt 7 with separate edges from the two `result = true` places: one to the return, one to the block that clears
  the objective. In attempt 7, VRP1 threads both edges of the `!result` test through one new block (258 of 10000), DOM1 cannot thread `complete`
  through this block because it is known on neither side, and the empty block then stays to the end.
- In attempt 6 DOM1 threads the edge, and DOM2 then replaces the result by the constant 1 behind `result != 0`. The phi in the clearing block
  becomes constant, so 1 is set again. Retail keeps this phi (`subs r5, r0, #0`, no second assignment). The edge must therefore be
  threaded in DOM2 or later, not in DOM1. This is an inference from the passes of our forms.
- The early return in attempt 6 gives 39% to 61% for the `!complete` test and puts the wanted-level block in line. Attempt 7 gives 50%.
- Retail keeps `complete` in fp and the distance on the stack. All three forms keep the distance in r6 and r7 and spill `complete`.

Next step: a form of attempt 7 in which the shared block disappears after DOM1. Not known yet. Three of the six attempts of this visit are
unused, because no form was justified by the dumps.

## UpdateCheckpoint: attempts 9 and 10 (r31-w5, 2026-12-25), parked, 10 in total

Forms 6 and 7 were rebuilt unchanged first (656 bytes with 393 differing, 644 with 379).

| Attempt | Change | Size | Differing bytes | Result |
|---:|---|---:|---:|---|
| 9 | form 6 with an object of the whole function that has an empty destructor, and `result` as `int` | 648 | 292 | the wanted-level block is out of line and both `result = true` paths have direct edges, as in retail; the result is still replaced by the constant 1 |
| 10 | form 9 with `Shop::triggered` and `UpdateCheckpoint` returning `int` | 644 | 320 | the result stays in r5 (`subs r5, r0, #0`) and is not set again, as in retail |

The patch now holds attempt 9.

What this settles:

- The early return in form 6 put the wanted-level block in line. With an object of the whole function the returns go through the clean-up, the
  `!complete` test gets 50%, and the order is retail's. That object is inferred from the layout only.
- The second `result = 1` comes from DOM2, which knows the value of a bool behind `result != 0`. With `int` all the way it knows only that the
  value is not zero, and the code is retail's.
- Attempt 10 cannot be the source as it stands. `StoryWaitCheckpoint::update` returns the result directly in retail (0x2fd2ec), but with an `int`
  callee it gets `subs r3, r0, #1; sbcs r0, r3`. It would need every `update` of the script commands to return `int`, for which there is no evidence.
- With bool, the edge from the completed checkpoint must be threaded in DOM2 or later. In form 7 the empty block stays because it is not a plain
  forwarding block. The likely reason is a PHI for memory, since both edges follow a call; the dumps do not show virtual operands, so this was not
  confirmed.

Still different in both forms: the place of the `text = -1` block and of the return, and the registers. Retail keeps `complete` in fp, the type
table offset in r6, the metatype in r7 and the distance on the stack. All forms keep the distance in r6 and r7 and spill `complete`.

Next step: find a bool form in which `!result` is threaded in DOM1 and not in VRP1, so that `complete` is threaded in DOM2. Four of the six
attempts of this visit are unused, because no such form is justified.

## ActorDriveBad::update: round 31 (r31-w5), no form compiled, 7 in total

The listing was compared with the saved form again. The two missing copies need the loaded `target` and the PHI of its reload in two variables, as
round 29 says. No source form with that property is known.

## Round 32 (2026-12-25, r32-w7): UpdateCheckpoint and ActorDriveBad::update, no form compiled

`UpdateCheckpoint` (10 attempts in total): the finding about conditions that contain a call does not explain the difference. The two tested values are
a call result and a bool parameter, and no block weight decides the open instructions. Three other explanations were checked on paper and
dropped: `result && complete` as one expression (it is split at expand only when both operands are comparisons), duplicated clearing code that
is joined again (it does not fit the `movs r5, #1` before the jump), and threading that is delayed until the second dominator pass. One idea is
untested: an expression of two integer comparisons would keep `result` unknown in the second dominator pass and still expand to two compares.
Attempt 8 (`result & complete`) had the right r5 but a single `tst`.

`ActorDriveBad::update` (7 attempts in total): read again against the round 31 findings; none gives a new form.

The later round 32 finding (`const int x = boolCall(); if (x > 0)` gives 86.9% instead of 71%) was checked as well for
`UpdateCheckpoint`. Form 9 was rebuilt unchanged with dumps (648 bytes). Its test `result != 0` is at 50%, and `complete` (r163) is spilled. A
`result > 0` test would raise the block that tests `complete` and so its chance of a register, which is retail's fp. This is untested. It cannot give
the whole match, because the value stays a bool from the call: its range is 0 to 1, `> 0` then means equal to 1, and the constant 1 in the clearing block remains.
It should only be tried together with a solution for that constant.

## UpdateCheckpoint: round 33 (r33-w6), attempts 11 to 14, parked, 14 in total

Form 9 was rebuilt unchanged with dumps first (648 bytes). `ScriptCommandsOpen.patch` still holds form 9, which has the fewest differing
bytes. `UpdateCheckpointForm11.patch` and `UpdateCheckpointForm14.patch` apply on top of it.

| Attempt | Change | Size | Differing bytes | Result |
|---:|---|---:|---:|---|
| 11 | form 9 with `bool result` and the last test in an inline helper with two `int` parameters (`first != 0 && second != 0`) | 644 | 383 | the last test and the clearing block have retail's instructions: `subs r5, r0, #0`, two compares, no second `result = 1` |
| 12 | 11 with `inside = false` in the cases, a helper for the two player flags, an inline constructor for the `!complete` display, `stopsPlayer > 0` on an int copy | 644 | 375 | the `climbing` test and the `!complete` block move out of line |
| 13 | 12 with an early `return false` for both player flags and a bool local in case 57 | 640 | 371 | same order as 12 |
| 14 | 13 with the three reach tests in an `extern template` helper and an inline helper for the wanted-level range | 648 | 322 | `Stop()` in line and the wanted-level tests start like retail's; the texts of the cases become store-flag sequences, and `!complete` is out of line |

What this settles:

- The open question of the second `result = 1` is answered by form 11 (compiled, but not proved by a match). As two `int` comparisons the condition
  stays one expression through the second dominator pass, so the result is not replaced by 1, and expand splits it into two jumps.
- The rest is mainly block order, and that follows from the estimates. A simulation of the block reordering reproduces the order of form 11
  exactly. With changed estimates it gives retail's order when all of these hold: `hurdling` or `climbing` not set is at least about 61%,
  `!complete` is at least about 61%, and the call of `Stop()` is above about 39% (52% is enough).
  The upper level test must also come before the lower one, with a share of at least half for the range that fails.
- `const int stopsPlayer = ...; if (stopsPlayer > 0)` gives 52.5% and puts `Stop()` in line, as in retail.
- An early return inside a helper gives 61% for going on (`early return` heuristic), but only if the helper is still a call when the caller is
  estimated. In form 14 the helper was small enough for the early inliner in spite of `extern template`, and its tests went back to 50%.
- `inside = false` in the cases (forms 12 to 14) removes the inverted bool (`eors`) in case 57, which retail has. The `allowed` flag of form 11 is right.

Checked against the known tools: the inline constructor in front of the `!complete` display did not hide its call (both arms count, 50%), the early
return is hidden by the object of the whole function, and `if (x > 0)` was used for `stopsPlayer`. The registers (`complete` in fp, the distance on the
stack) were not studied separately, because the weights behind them change with the block order.

Next step: form 11 with the `stopsPlayer` copy, the range helper of form 14, and a reach helper that is large enough to stay a call until the
estimate. No natural helper of that size was found, so the two remaining attempts of this visit were not used.

## ActorDriveBad::update: round 33 (r33-w6), no form compiled, 7 in total

The saved form was rebuilt unchanged with dumps: 880 of 884 bytes, 560 differing, and the call targets agree with retail (65 calls). Only the two missing copies
are left. In the PRE dump the load in the first condition is still a temporary of its own (`D.39048_13`), while the reloads on the other edges are `pretmp` values and
the PHI is `prephitmp`. In the `uncprop` dump the load has the PHI's variable. So the merge happens between these two passes, which points to the
pass that renames SSA copies (inferred from the pass order, its own dump was not made). That pass merges a temporary with a PHI, but not two user
variables. Checked and not applicable: a removed test, an int from a bool call, late helpers and constructor labels, because they change the
blocks and not the variables. A user local for the load and an inline getter were tried in earlier rounds.

## UpdateCheckpoint: round 34 (r34-w4), attempts 15 and 16, parked, 16 in total

Form 9 was rebuilt unchanged with dumps first (648 bytes, 292 differing). `ScriptCommandsOpen.patch` still holds form 9, which has the fewest
differing bytes. `UpdateCheckpointForm16.patch` applies to the unit without any other patch and holds attempt 16.

| Attempt | Change | Size | Differing bytes | Result |
|---:|---|---:|---:|---|
| 15 | the whole decision (metatype cases, reach tests, wanted level) in one `extern template` helper with early returns; `isSet`, the `stopsPlayer` copy, the upper level first | 428 | 218 | the helper is too large and stays a call |
| 16 | 15 with the helper as an ordinary `static` function that is called once | 652 | 352 (194 lines, form 9 has 202) | the helper is inlined after the estimates; `Stop()`, the clearing block, the `!complete` block and the metatype cases are in retail's order |

What this settles:

- A `static` function with one caller is inlined after the branch estimates. This is the "larger reach helper" that round 33 was looking for:
  its early returns give 61% for `inside`, `hurdling`, `climbing` and `!complete`.
- The simulator (`bbro_fixed.py`) reproduces the order of form 16 exactly. Two changes of its estimates give retail's order completely
  (42 of 42 neighbours): the shared `text = -1` block needs a frequency of at least 2000 (ours has 1200), and the test of the lower level
  must go on with at most about 45% (or its target needs 90 instead of 76).
- The reason for the 1200: GCC builds the block for `text = -1` when it leaves SSA form. Conditional edges with the same assignment
  share one new block, and that block gets no frequency at all. The three failing reach tests are such edges. Only the two arms "not allowed,
  not inside" of the metatype cases count (600 each). So retail either has more weight in these two arms (the product of "not allowed" and
  "not inside" at least 42%, ours has 25%), or only one conditional edge, which would then keep its frequency.

Checked against the tools: a joined condition for the three reach tests gives one edge, but GCC merges `hurdling == 0 && climbing == 0` into one
`orr`, which retail does not have. `x > 0` on the vehicle test shifts weight between the two cases and leaves the sum at 1200. An early return in the cases lowers
"not allowed" to 39%. Empty or equal `case` labels would leave a compare or lower the share of the arms. A redundant test does not
help, because the block does not exist before the end of the tree passes. Four attempts are unused.

Also open in form 16: the comparison of radius and distance has its operands exchanged (`__aeabi_fcmplt` instead of `__aeabi_fcmpgt`), because the distance is a
parameter of the helper. Computing `inside` in the caller, as in form 9, should cure that. `isSet` tests `complete` before the result, form 11 has the right order.

Next step: a natural form of the two metatype cases in which "not allowed" and "not inside" together get at least 42%, on top of form 16.

## ActorDriveBad::update: round 34 (r34-w4), no form compiled, 7 in total

Rebuilt unchanged with dumps: 880 of 884 bytes, 560 differing; all 65 call targets agree with retail. Aligned with retail, only the two known copies
(0x22 and 0x148) and the offsets after them differ. New from the dumps:

- `target` has exactly two PHIs made by PRE, and retail has the additional copy at exactly these two. So there is one cause: retail's PHI
  variable is never joined with the variable of the load in front of it. In our build the pass `copyrename4` joins them (`D.39048_13`
  becomes `prephitmp_13`).
- For the first copy the dominator pass does not put `vehicle` into the PHI in our build: it only uses equalities known in the whole predecessor block,
  and the edge has no block of its own. This corrects the guess of round 29. The value `vehicle` in retail can come from RTL, once the variables are apart.
- `copyrename` refuses to join only two user variables that are not from inline functions, two parameters, or incompatible types. Both
  loads and both PHIs come from the same member, so their types are the same.

Checked against the tools: late helpers, inline getters and constructor labels give variables from inline functions, which are joined; redundant tests, `case`
labels, `> 0` tests and early returns change only blocks and frequencies; class arguments by value do not occur; an accessor's
result is a temporary, which is joined as well. A plain user local disappears before `copyrename4` (attempt 7).

## UpdateCheckpoint: round 35 (r35-w3), attempts 17 to 22, parked, 22 in total

Form 16 was rebuilt unchanged with dumps first (652 bytes, 194 lines). `UpdateCheckpointForm20.patch` applies to the unit without any other patch and
holds attempt 20, whose **block order is retail's in full** (the first form for which that is true). All call targets agree. "Lines" is the count of `ndiff` lines.

| Attempt | Change | Size | Bytes | Lines | Result |
|---:|---|---:|---:|---:|---|
| 17 | on 16: `inside` computed in the caller, `return false` in the metatype cases, `text = -1` in the block of `!inside`, the level range in a bool that is returned, the shop arm first | 648 | 291 | 144 | `__aeabi_fcmpgt`, the result before `complete`, and the shared `text = -1` block at 5397 |
| 18 | 17 with `text = -1` in each case and `return true` for the level range | 656 | 338 | 138 | GCC turns the two texts of a case into a store-flag sequence |
| 19 | 18 with a `goto` from the cases to one shared `text = -1` block | 648 | 279 | 130 | cases as in retail, but the shared block is taken apart and has frequency 0 |
| 20 | 17 with `int inside`, `inside > 0` in the cases, and inline constructors with a base constructor around the display and the message | 632 | 342 | **50** | retail's block order; the rest is listed below |
| 21 | 20 with `bool inside` and an int copy for the two `> 0` tests | 656 | 340 | 72 | GCC does not connect the copy with `inside`, so the second test of `inside` stays |
| 22 | 20 with `bool inside`, a constructor that stores the text, the shop arm last, `const bool& complete` | 672 | 353 | 282 | the constructor does not hide the early return; the reference makes GCC compute `!complete` as a value |

What this settles (dumps and simulator; no match yet):

- The shared `text = -1` block. An assignment `text = -1; return false;` in the helper is a block of its own, and all failing tests add their frequency to it.
  It survives only if the edge from the cases reaches it through the test of `inside`, which `vrp1` threads. A direct `goto` lets the second
  `mergephi` pass dissolve it (form 19).
- The display block must stay at its place in the source, in front of the message. That is what makes GCC set the result to 0 twice, as retail does. It happens when the
  first return of the helper is not threaded in `vrp1`; the returned bool of form 17 has that effect.
- The return block moves behind the message call only if the display block's frequency times the probability of `text != -1` is at least 2000. A call in the
  display arm gives 2088 * 51%. With an inlined base constructor in front of both calls it is 3600 * 72%, and the order is right.
- In the cases, `inside` must lead to the text with about 45 to 71%. A plain bool gives 39% because of the early return.
- Retail needs the arm that is not a shop first. With the shop first, reload's rotation of r2 and r3 is one step off from `movs r3, #0` (0xb6) on.
- The order of the last two tests follows the SSA numbers of the result and of `complete`. With the shop arm last `complete` has the lower number. Passing it by reference to the helper
  gives it a new, higher number (172 against 79), and the condition is then `result & complete`, as in retail (form 22, seen in the dumps).

Left in form 20: `int inside` loses the two zero extensions and is compared with 1 instead of 0; the rotation of r2 and r3 (shop arm first); `result = 0` is
missing after the message call because the constructor ends the block.

Next step: form 20 with the shop arm last, `complete` by reference but copied to a local bool at the start of the helper (so that `!complete` stays a plain test), the message
call without its constructor if the display arm can reach 4000 otherwise, and a bool `inside` whose test in the cases is not lowered by the early return. No form for the last point is known.

## ActorDriveBad::update: round 35 (r35-w3), no form compiled, 7 in total

The saved form was rebuilt unchanged with dumps: 880 of 884 bytes, 560 differing, 65 of 65 call targets agree. The cause is the one of rounds 33 and 34 (the load and the PHI of
its reload are one variable after `copyrename4`). Two details were added by reading:

- In retail both copies stand in the block in front of the branch (0x22 before the compare, 0x148 before the test), although they are needed only on the edge to the join. This fits a copy on that
  edge that a later RTL pass moves up. It is inferred, and it agrees with one common cause for both places.
- The reads of the vtable pointer and the base conversion of `target` are member accesses (`target->D.3319`) and not conversions, so splitting the class views (for example `getSpeed` in a base class) gives
  no second variable. The PRE dump already has `getSpeed` in `LevelObject`.

Checked against the tools of this round: an inline constructor that ends a block, the order of loop conditions, `int` in place of `bool` results, and the inline level of temporaries. None of
them separates the two variables. Next step: as in round 34.

## UpdateCheckpoint: round 36 (r36-w1), attempts 23 to 27, parked, 27 in total

Form 20 was rebuilt unchanged with dumps first (632 bytes, 342 differing, 28 of 28 call targets agree). `UpdateCheckpointForm27.patch` applies to the unit without any other
patch and holds attempt 27, now the best form.

| Attempt | Change | Size | Bytes | Result |
|---:|---|---:|---:|---|
| 23 | 20 with the shop arm last, `bool inside`, `const bool& completes` copied to `const bool complete`, an empty constructor before the texts and the message | 672 | 352 | `movs r3, #0` and both zero extensions as in retail; the const copy still makes GCC compute `!complete` as a value; the display arm reaches only 1844 of the 2000 it needs |
| 24 | 23 with a plain `bool` copy, no return in the metatype cases (`text != -1` is tested after the switch), and an int result compared with 1 | 648 | 194 | `!complete` is a plain test; the return block comes too early, because the test of `inside` has 1199 |
| 25 | 24 with one joined condition for the four failing reach tests | 648 | 277 | the test of `inside` has 4798, but the block of `text = -1` only 171 |
| 26 | 25 with `text = -1` in the block of `!inside` | 648 | 277 | same bytes as 25: the assignment is propagated away |
| 27 | 23 with the plain copy of 24, the int result of 24, and a third constant (2) returned by the two metatype cases | 648 | **194** | **block order, size and all instructions are retail's except the points below**; 28 of 28 call targets agree |

What is left in form 27:

1. Retail clears the result again after the message call (`movs r5, #0` at 0x180). In form 27 the second clear exists until reload; `postreload` removes it, because the
   label in front of the message block is gone by then and r5 is known to be 0.
2. The rotation of r2 and r3 is one step off from 0x172 on (`adds r2, r7, #1` in retail, r3 in ours). That is the scratch register of the `text != -1` test. The last correct step is the
   load for `Stop()` at 0x17e.

Both can have one cause (inferred, not shown): retail has one more reload between the success arm and the text test, in code that disappears after reload, and the label of the message block
is still used when `postreload` runs. That is also the case if the second if-conversion (`ce2`) does not move the first clear in front of the branch and only `ce3` does.
Form 17 was rebuilt unchanged for comparison and loses the second clear in the same way, so the sentence in round 35 that its display block makes GCC set the result twice in the output is wrong.

What this settles (dumps and simulator):

- A `const bool` copy or reference keeps `!complete` as a computed value (`forwprop1` does not fold it into the condition). A plain `bool` copy is folded.
- An int result compared with 1 gives the success arm 28%, so the display arm has 5183. With the call heuristic (51%) the message arm gets 2655, above the 2000 it needs.
- The early-return estimate (39%) does not apply to a branch whose path returns a constant other than 0 and 1. GCC predicts that path as taken (67%). A separate
  "refused" constant for the two metatype cases is the form that was missing for the last point of round 35.
- `vrp1` gives the shared failure block its full frequency only if the returned level-range value is still a variable there. If it is an int that is itself 0 or 1 by threading (forms 24 to 26), most of
  that frequency is subtracted.
- The simulator reproduces the order of form 24 exactly, and it gave retail's order for the estimates of form 27 before that form was compiled.

The names `CHECKPOINT_MISSED`, `CHECKPOINT_REACHED` and `CHECKPOINT_REFUSED`, the helper and the constructors are inferred from code generation only.

Next step: form 27 plus a construct between the success arm and the `text != -1` test that needs one reload (r3) and leaves no instruction, or one that gives the block of the first clear a
second predecessor or a second instruction until `ce2`. One attempt of round 36 is unused, because no form with that property is known.

## ActorDriveBad::update: round 36 (r36-w1), attempt 8, parked, 8 in total

The saved form was rebuilt unchanged as part of the forms above: 880 of 884 bytes, 560 differing, 65 of 65 call targets agree. The cause is unchanged.

Attempt 8 gives the two loads in front of the PHIs a different type: `const Vehicle* last = target;` before the first compare and `const Vehicle* crashed = target;` before the
crash-flag test. The result is byte for byte the same as before (880, 560 differing). In the PRE dump the load is `const Vehicle*` and the PHI is `Vehicle*`, but `copyrename4` still
joins them (`last_445`, `crashed_443`). A `const` on the pointed-to type therefore does not make the types incompatible for that pass. The load always has the type of the
member, so no natural difference in type is left.

Next step: only a form in which the PHI is tied to another user variable, as in round 34. None is known.
