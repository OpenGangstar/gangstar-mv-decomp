# MissionConditionDriveWell::evaluate (0x2e5d50, 636 B): matched

## Update 2026-12-25: matched (r31-w6, attempt 8)

The function is now in `src/game/missions/MissionConditionDriveWell.cpp` and selected in `tu-mission-condition-drive-well`.

The change against the earlier form: `s_hudManager` is declared as a constant pointer (`static CHudManager* const s_hudManager`), as other matched units have it, and the first two calls
read it directly, without the local `hud`. All 636 bytes agree. The prologue then keeps the vehicle in r6 and the HUD manager in sl, as in retail. The earlier note had
the condition (the HUD manager must be cheaper than the table offset); a constant pointer lowers the memory cost of the value that holds it, see
`Mission-start-research.md`. The constructor and the destructor keep their local pointers and stay exact.

`evaluate` is the key function of the class, so the object now also emits the vtable. It is declared in `extra_definitions` and `comdat_referrers`, and its 32 bytes and its
relocations equal retail's.

## Earlier research: MissionConditionDriveWell::evaluate (0x2e5d50, 636 bytes) - nonmatching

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

## Remaining register exchange (round 21, no new attempt)

The saved form was recompiled unchanged: 636 of 636 bytes. Retail has the vehicle in r6 and the HUD manager in sl, the saved form
the reverse. The HUD variable has three references and the vehicle two, so the HUD variable is allocated first. Retail needs the
vehicle first, for example because it shares one variable with the difference computed from it. No source form was found.

Free recheck 2026-12-25 (not counted): `MissionConditionDriveWellEvaluate.cpp` in today's `tu-mission-condition-drive-well`: 636/636 bytes, 393 differing bytes.

## Round 29 (attempt 7, parked)

Attempt 7 reads `Player::s_player` into a named local before the comparison: 636 bytes, 396 differing bytes, worse. It loads
the vehicle after the player, retail loads it before. The allocation does not change.

The allocator dump gives the exact condition. A value's priority is its cost divided by the conflicts left after the easily
coloured values are gone, plus one. In the saved form these are: vehicle 16000/11 = 1454, offset of `s_hudManager` in the global
offset table 24000/13 = 1846, HUD manager 24000/11 = 2181. The lowest is put on the stack first and gets its register last.
Retail's registers (vehicle r6, table offset r8, HUD manager sl) need the order HUD manager, table offset, vehicle. The HUD manager
must therefore be below 1846 and not above the vehicle. A cost of 16000, which is two references in place of three, does that
(16000/11 = 1454). More references to the vehicle alone do not: the table offset would then go first and get sl.

Next: a form in which the first call uses the loaded pointer and only the second call uses the saved variable. A plain copy
does not survive copy propagation. Attempts: 7.
