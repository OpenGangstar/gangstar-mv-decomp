# Initializers refused because of a shared `.rodata` with jump tables

Four static initializers, 68 bytes each, set `glitch::ps::vHalf` and the three `gameloft::ai`
transition tables:

| File | Address | Unit | `.rodata` |
| --- | --- | --- | --- |
| DrivingControlHandler.cpp | 0x2c1788 | `tu-driving-control-handler` | 104 bytes of jump tables, then 240 bytes of tables |
| FlyingControlHandler.cpp | 0x2c2290 | `tu-flying-control-handler` | 84 bytes, then 240 bytes |
| SideMissionManager.cpp | 0x2e4294 | `tu-side-mission-manager` | 28 bytes, then 240 bytes |
| CControlManager.cpp | 0x2c120c | `tu-ccontrol-manager` | 28 bytes, then 240 bytes |

Attempts: 1 each. The header statics were added as in
`src/game/missions/MissionConditionStayWithin.cpp`, and the units were built with
`-fno-data-sections`. In all four objects the initializer has 68 bytes and no difference outside
relocation fields. None was proven in a link, so none is selected.

The initializer needs `-fno-data-sections`, because it reaches the tables from shared anchors. That
flag also moves the jump tables of the file into the same plain `.rodata`. In `tools/got_generic.py`,
`shared_rodata_parts` describes such a section as a list of jump tables and `CSWTCH.N` objects only, so
`civ_vehicle_trans`, `cop_vehicle_trans` and `scripted_vehicle_trans` cannot be declared. The rule that
stops the unit is "part ... must be a 4-aligned jump table (of a selected function, 4n bytes) or
object, in offset order". Without `parts` the message is ".rodata: a shared jump table section
(miami_tu_v1, -fno-data-sections) has address, size, sha256 and parts".

A `.rodata` that holds only `CSWTCH.N` objects and the tables is accepted as `local_rodata` (see
`tu-weapon-manager`). If `parts` accepted named local objects as well, these four should pass.
