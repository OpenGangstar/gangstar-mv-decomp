# MissionConditionProtectCar.cpp: absorbed form

This is the TU unit `tu-mission-condition-protect-car` with the three destructors (D1 0x2e6318, D0 0x2e6350, D2 0x2e6364) absorbed from the bespoke-profile unit `mission-condition-protect-car-destructors`.

- `MissionConditionProtectCar.cpp`: the TU source with `~MissionConditionProtectCar` defined. The destructor is the key function, so `_ZTV26MissionConditionProtectCar` is emitted here (it is an extra definition).
- `tu-mission-condition-protect-car.json`: the unit record, with `source` pointing at this snapshot.

## Result

- Measure gives all 6 selected functions as byte-exact (evaluate, draw, cause, D1, D0, D2). That is diagnostic only, with no credit.
- tryunit then refuses the unit before linking, because the guard in tools/build.py (line 129) rejects it:
  `ProtectCar destructors require their complete dedicated verification profile`
- The committed TU therefore keeps the destructors in their legacy unit. It waits on got-tools v3.7.7 (profile retirement).
- After the profile is retired:
  - replace the TU source and unit record with this form;
  - remove `mission-condition-protect-car-destructors`, with its source, context JSON, objdiff entry and legacy-list line.
