# ScriptCommands.cpp: open functions after the TU merge

`ScriptCommandsOpen.patch` applies to `src/game/scripting/ScriptCommands.cpp` as of the commit
that adds it. It adds the best draft of each open function, plus the declarations they need. The
first version of the patch compiled with the unit's flags, and the functions selected at that time
still matched at object level. The figures below were measured with that version. The present patch
is the same set of drafts, without those matched since, carried over to the current source. The last
carry-over was only checked to apply; it was not compiled. None of the drafts is credited.

Sizes are draft/retail bytes. "Diff" is the number of differing bytes outside relocated fields, in an object comparison.

| Function | Retail address | Size | Diff | What differs |
|---|---|---|---|---|
| Dialog::update | 0x2fca38 | 376/376 | 221 | block order |
| UpdateCheckpoint | 0x2fcf58 | 648/648 | 297 | block order and one register |
| StoryWaitEscape::hasEscapedFrom | 0x2f9ff8 | 280/264 | 197 | GCC sinks the three subtractions |
| ActorSetWeapon::setWeapon | 0x2f4164 | 328/324 | 222 | block order |
| RaceStart::update | 0x2fc79c | 300/304 | 95 | registers, and the .bss position of `buffer` |
| ActorDriveBad::update | 0x2fd3b8 | 880/884 | 561 | see below |

RaceStart::update forms tried here: a local for the remaining time, and references instead of
pointers for the two managers. Neither gave the retail registers.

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
the retail operand order of `wantedLevel < level` and is not in the patch yet. The other two places did
not change with user locals for `target`, with `target` as `LevelObject*` and casts, or with an inline
getter for `target` (which also turns the operands of a compare that was right). The dumps
show why the copies are missing: GCC gives the loaded `target` and the PRE phi of its reload one
variable. Retail keeps them apart, and on the edge where `vehicle == target` the phi takes `vehicle`.

UpdateCheckpoint forms tried: nested conditions per metatype, an `allowed` flag with a separate
message variable, the same with a `switch`, a message chosen from the metatype, and a message set
in each case. The `switch` gives the retail test order for metatypes 44 and 57.

The earlier notes for StoryWaitEscape::hasEscapedFrom, Dialog, the static
buffers, and ActorSetWeapon::setWeapon are in this folder.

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
| StoryWaitEscape::hasEscapedFrom | 6 of 6 | five in StoryWaitEscapeHasEscapedFrom.md, and the `Vector3` form in the patch |
| ActorDriveBad::update | 6 of 6 | see above |
| Dialog::update | at least 5 | not established |
| ActorSetWeapon::setWeapon | at least 5 | not established: the note names variants without saying how they were combined |
| RaceStart::update | at least 5 | not established, for the same reason |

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

- `RaceStart::update` (0x2fc79c): apart from the .bss buffer position, only registers differ. Retail has sound r7, menu r8, elapsed
  sl; the saved form has elapsed r7, menu r8, sound sl. Elapsed costs 12,880 and sound and menu 11,576 each. Retail needs elapsed below
  them, which needs a timer block frequency below about 4,470 (now a stale 6,100, because `||` with a call goes through a
  temporary). Two test functions repeated this condition, one in the saved and one in the opposite polarity, and count as 2
  attempts on top of the earlier ones (at least 5, exact number not established). The opposite polarity moved the start block out of line, unlike retail.
- `ActorSetWeapon::setWeapon` (0x2f4164): only the order of the last two blocks differs. The block for
  `getPreviousWeapon() == -1` has a frequency of 1,371 and the ammunition block 2,249. Retail needs the first at about 2,249 to
  2,900, or the second below 1,371. An inline predicate that hides the comparison would give about 29 %, a tie; this is a
  low-confidence idea.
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

Free recheck 2026-12-25 (not counted): `nonmatching/scripting/ScriptCommandsOpen.patch` (ActorSetWeapon::setWeapon) in today's `tu-script-commands`: 328/324, 222 differing bytes.

Free recheck 2026-12-25 (not counted): `nonmatching/scripting/ScriptCommandsOpen.patch` (RaceStart::update) in today's `tu-script-commands`: 300/304, 98 differing bytes.

Free recheck 2026-12-25 (not counted): `nonmatching/scripting/ScriptCommandsOpen.patch` (UpdateCheckpoint) in today's `tu-script-commands`: 648/648, 297 differing bytes.

Free recheck 2026-12-25 (not counted): `nonmatching/scripting/ScriptCommandsOpen.patch` (ActorDriveBad::update) in today's `tu-script-commands`: 880/884, 561 differing bytes.
