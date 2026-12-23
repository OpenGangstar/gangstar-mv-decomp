# SideMissionManager.cpp with setNextMissionTimer absorbed

`SideMissionManager.cpp` is the tu-side-mission-manager source with
`SideMissionManager::setNextMissionTimer` (0x2e42d9, 40 bytes) absorbed from the bespoke
unit side-mission-next-timer (miami_side_mission_next_timer_v1).
`tu-side-mission-manager.json` is the unit entry for it (11 symbols; suggest output for
this source). The absorb also deletes the side-mission-next-timer unit (config, source,
objdiff entry, config/tu-legacy-units.txt line) and tests/test_side_mission_next_timer.py.

Result on got-tools of current main: tools/tryunit.py stops before comparing with
"MISMATCH (ValueError): SideMission next timer requires its dedicated verification profile".
That guard is tools/build.py's import of tools/side_mission_next_timer.py (`SELECTED`),
which refuses the symbol in any unit whose verification_mode is not
miami_side_mission_next_timer_v1. The committed TU therefore keeps the bespoke unit
(waiting for got-tools v3.7.7).
