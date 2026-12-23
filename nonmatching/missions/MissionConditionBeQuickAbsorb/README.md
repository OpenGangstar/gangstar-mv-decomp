# MissionConditionBeQuick.cpp: absorbed form (waiting for profile retirement)

This is the TU unit `tu-mission-condition-be-quick` with the BeQuick destructors
(D1 0x2e5aad, D2 0x2e5ae5, D0 0x2e5c1d) absorbed from the closed profile unit
`mission-condition-be-quick-destructors` (mode
`miami_mission_condition_be_quick_dtors_v2`). The destructor becomes the key
function, so `_ZTV23MissionConditionBeQuick` is emitted here and declared as an
extra definition.

## Status

- Object-only measure (`tryunit --measure`): all 7 functions have
  `non_reloc_diff=0`, including D1/D2 (56 bytes) and D0 (18 bytes).
- A full tryunit run refuses the unit before linking:

  ```
  MISMATCH (ValueError): BeQuick destructors require their complete dedicated verification profile
  ```

  The guard is in `tools/build.py` (`owns_be_quick` / `BE_QUICK_DTORS_MODE`,
  near line 120). got-tools v3.7.6 keeps it.

## Steps once profile retirement lands

1. Copy `MissionConditionBeQuick.cpp` over
   `src/game/missions/MissionConditionBeQuick.cpp`.
2. Replace unit `tu-mission-condition-be-quick` in `config/android-arm.json` with
   the entry in `tu-mission-condition-be-quick.json`.
3. Delete unit `mission-condition-be-quick-destructors`: its config entry, objdiff
   entry, line in `config/tu-legacy-units.txt`, source
   `src/game/missions/MissionConditionBeQuickDestructors.cpp` and
   `tests/test_mission_condition_be_quick_destructors.py`. Its tool and context files
   (`tools/mission_condition_be_quick_destructors.py`,
   `config/android-arm-mission-condition-be-quick-destructors-context.json`) are
   for the coordinator's cleanup.
4. Run `tryunit` on `tu-mission-condition-be-quick` and `mission-trivial`.
   IMissionCondition::cause stays in `mission-trivial` (retail WEAK with no matched
   caller, got-tools v3.7.6 item E).
