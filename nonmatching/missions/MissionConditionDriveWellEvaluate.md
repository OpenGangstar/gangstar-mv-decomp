# MissionConditionDriveWell::evaluate (0x2e5d50, 636 bytes) - nonmatching

Source: `MissionConditionDriveWellEvaluate.cpp`. The size is 636 against 636. The only instruction
differences are in the prologue: retail keeps the HUD manager in sl and the vehicle in r6
(`subs r6, r6, r0`), ours has the HUD manager in r6 and the vehicle in sl.

Six attempts, the limit:

- Attempts 1 to 5 (worker legacy-b): the vehicle comparison written as `vehicle == getVehicle()`,
  as a named local, as an unsigned subtraction and as an inline helper all give the same bytes;
  `getVehicle() == vehicle` is worse. They also had a second difference, swapped operands in the
  wanted-level comparison (`cmp cur, prev; bgt` instead of `cmp prev, cur; blt`).
- Attempt 6 (worker r4-ui): reading the wanted level through an inline `getWantedLevel()` fixes
  that second difference. Declaring `useDriveWellBGInSpyGauge` as returning `bool` does not change
  the prologue.

Compared with WCH, Miami has no penalty printf calls, sets the spy gauge background and visibility
at the start, and tests `Vehicle::isAirborne()` for the jump penalty.
