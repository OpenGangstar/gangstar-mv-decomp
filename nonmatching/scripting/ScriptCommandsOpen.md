# ScriptCommands.cpp: open functions after the TU merge

`ScriptCommandsOpen.patch` applies to `src/game/scripting/ScriptCommands.cpp` as of the commit
that adds it. It adds the best draft of each open function, plus the declarations they need. The
patched file compiles with the unit's flags, and all 2,599 functions selected at that time still matched at
object level. None of the drafts is credited.

Sizes are draft/retail bytes. "Diff" is the number of differing bytes outside relocated fields, in an object comparison.

| Function | Retail address | Size | Diff | What differs |
|---|---|---|---|---|
| ActorFollowPath::skip | 0x2f46c4 | 104/104 | 0 | matches in the patched file; see below |
| ActorWaitStop::skip | 0x2f3d3c | 62/62 | 2 | order of two argument moves |
| ActorWaitGetIn::update | 0x2fd8c4 | 76/76 | 3 | operand order of two compares, and which equal register is read |
| StoryWaitPhoto::update | 0x2f2530 | 312/312 | 8 | order of the out-of-line setText blocks |
| Data::StoryWaitCheckpointVehicle::read | 0x306474 | 484/484 | 8 | two registers swapped; the unit source holds this body, uncredited |
| ActorFollowTarget::setup | 0x2f9e08 | 372/372 | 79 | block order |
| ActorGoTo::setup | 0x2f9ce8 | 228/228 | 82 | block order |
| Dialog::update | 0x2fca38 | 376/376 | 221 | block order |
| ActorUpdateVehicleInteraction::setup | 0x2fd910 | 920/916 | 258 | order of the out-of-line blocks only |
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

Dialog::setup and ActorSetAnim2::setup have since been matched. The only change was the return type
of the callee: `MenuManager::setText` and `Character::setAnimation2` return bool. With an ignored
return value GCC sets `this` last, as retail does. This is worth checking wherever only the order of
the argument moves differs. ActorWaitStop::skip has the same pattern at its call of
`Character::moveTo(vector3d)`, which Character.cpp declares as bool. That form was not compiled,
because earlier workers had already used six forms on the function.

The bool `setText` does not change StoryWaitPhoto::update or Dialog::update: their sizes and block
order stay the same. With this form StoryWaitPhoto::update has had five forms, and Dialog::update has
had at least five, so one form or none is left for each.

ActorDriveBad::update has the retail instructions apart from three places. Retail keeps a separate
register copy of the vehicle pointer in the first compare and in the crash-flag block, and it
compares `wantedLevel` with `level` in the other operand order. The offsets in the byte count
follow from those four missing bytes. Declaring `target` as `Vehicle*` fixed the operand order of
the first compare.

Three more forms of ActorDriveBad::update were compiled (five in all). An inline
`int getLevel() const { return level; }` on WantedLevelManager, used for the local `level`, gives the
retail operand order of `wantedLevel < level` and is not in the patch yet. The other two places did
not change with user locals for `target`, or with `target` as `LevelObject*` and casts. The dumps
show why the copies are missing: GCC gives the loaded `target` and the PRE phi of its reload one
variable. Retail keeps them apart, and on the edge where `vehicle == target` the phi takes `vehicle`.

UpdateCheckpoint forms tried: nested conditions per metatype, an `allowed` flag with a separate
message variable, the same with a `switch`, a message chosen from the metatype, and a message set
in each case. The `switch` gives the retail test order for metatypes 44 and 57.

ActorUpdateVehicleInteraction::setup forms tried: the opened door read twice and once (once is
right), and three control-flow forms of case 5, which gave the same size and byte count.

The earlier notes for ActorGoTo::setup, StoryWaitEscape::hasEscapedFrom, Dialog, the static
buffers, StoryWaitPhoto::update and ActorSetWeapon::setWeapon are in this folder.
