# ScriptCommands.cpp: open functions after the TU merge

`ScriptCommandsOpen.patch` applies to `src/game/scripting/ScriptCommands.cpp` as of the commit
that adds it. It adds the best draft of each open function, plus the declarations they need. The
first version of the patch compiled with the unit's flags, and the functions selected at that time
still matched at object level. The figures below were measured with that version. The present patch
is the same set of drafts carried over to the current source; it was only checked for syntax. None of
the drafts is credited.

Sizes are draft/retail bytes. "Diff" is the number of differing bytes outside relocated fields, in an object comparison.

| Function | Retail address | Size | Diff | What differs |
|---|---|---|---|---|
| ActorFollowPath::skip | 0x2f46c4 | 104/104 | 0 | matched in the first version of the patch; see below |
| Data::StoryWaitCheckpointVehicle::read | 0x306474 | 484/484 | 8 | two registers swapped; the unit source holds this body, uncredited |
| ActorFollowTarget::setup | 0x2f9e08 | 372/372 | 79 | block order |
| ActorGoTo::setup | 0x2f9ce8 | 228/228 | 82 | block order |
| Dialog::update | 0x2fca38 | 376/376 | 221 | block order |
| UpdateCheckpoint | 0x2fcf58 | 648/648 | 297 | block order and one register |
| StoryWaitEscape::hasEscapedFrom | 0x2f9ff8 | 280/264 | 197 | GCC sinks the three subtractions |
| ActorSetWeapon::setWeapon | 0x2f4164 | 328/324 | 222 | block order |
| RaceStart::update | 0x2fc79c | 300/304 | 95 | registers, and the .bss position of `buffer` |
| ActorDriveBad::update | 0x2fd3b8 | 880/884 | 561 | see below |

ActorFollowPath::skip matches only when two other things are in the file: the inline
`Character::isInAVehicle` and a body for ActorGoTo::setup that uses `isInVehicle`. With an empty
ActorGoTo::setup its last blocks move. The near-match body cannot be used as the stand-in, because
`miami_tu_v1` refuses bindings that only an extra definition needs. Tryunit reported:
"extra-only bindings are allowed only on legacy units, not in miami_tu_v1:
_ZN9Character16checkDestinationEv, ...". Matching ActorGoTo::setup should release both.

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

The earlier notes for ActorGoTo::setup, StoryWaitEscape::hasEscapedFrom, Dialog, the static
buffers, and ActorSetWeapon::setWeapon are in this folder.

## Flag tests and block order

StoryWaitPhoto::update, ActorWaitGetIn::update and ActorUpdateVehicleInteraction::setup have since been
matched. The first and the last differed only in the order of the out-of-line blocks. The cause was the form of a flag test: `(flags & mask) == mask` compiles to the same instructions as `flags & mask`, but GCC 4.4 gives
the branch another probability, and the block order follows from the probabilities. A bool helper such as

    bool hasState(unsigned int state) const { return (stateFlags & state) == state; }

gives the retail order. ActorGoTo::setup, ActorFollowTarget::setup and ActorFollowPath::skip call
`isInVehicle` and `isEnteringVehicle`, which test the same flags. With the exact
ActorUpdateVehicleInteraction::setup in the file and `isInVehicle` still written as
`(stateFlags & 0x400) && getVehicle()`, ActorFollowPath::skip has 61 differing bytes, all from the block
order. These three are at the attempt limit, so the form `hasState(0x400) && getVehicle()` was not compiled for them.
It is the first thing to try if they are reopened.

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
| StoryWaitCheckpointVehicle::read | 3 of 6, all three identical | macros, `always_inline` templates, and a plain inline byte-reversal template; see below |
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

## StoryWaitCheckpointVehicle::read: why r8 and sl are swapped

Forms: 1, the macros in the unit source; 2, the same readers as `always_inline` function templates. Both give
484 bytes with the same 8 differing bytes. All other selected functions of the unit stay equal in form 2.

The IRA dump of form 1 explains the swap. The offset of the source path string lives from the first
CustomAlloc to the second and conflicts with the three field pointers between them. GCC pushes the pointers
first (priority 266), then the string offset (352, and about 271 before the pointers are gone), so the
offset is coloured first and takes r8. Retail has the offset in sl, so there it was pushed before the pointers. One
more conflict for the offset (about 252), or an estimate above about 54% (now 50%) for the byte-swap
branch, would do that. This is the only record with three fields between two strings, so the other
readers do not show the difference. The line numbers 2556 and 2574 agree with two plain fields between
the strings (10 lines per string, 4 per field).

Form 3 (worker r13-regs): the byte reversal as a plain `inline` template `fromLittleEndian(T&)`, called after
`readAs` in this record only. Again 484 bytes with the same 8 differing bytes, and the other 2,605
selections stay equal. Three forms with the same bytes reach the stop limit, so nothing more was compiled.

What form 3 was meant to do, and why it did not:

- The pointers cost 8 * f * (2 + p), with f the entry frequency and p the probability of the byte reversal.
  The offset costs 8 * f * 3. With 11 and 13 conflicts the offset is pushed first, as in retail, when p is above 53.8%.
- In a function that ends after the reversal, the branch around it goes to the return block. GCC then
  gives the reversal 61% (early return). The last field of this record already has that value. A helper
  whose own estimate survives would therefore give retail's order for all three pointers.
- The estimate only survives if the late inliner copies the helper. The einline2 dump shows
  that the early inliner took this one, before the caller's probabilities are guessed, which gives 50% again.
- Untested: a helper that the early inliner leaves alone, for instance one that also contains the `readAs`
  call or the whole string read. That needs the coordinator's decision, as the limit has been reached.
