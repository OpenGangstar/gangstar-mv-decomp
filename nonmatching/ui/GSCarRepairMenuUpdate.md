# GSCarRepairMenu::update research

Inactive source for `_ZN15GSCarRepairMenu6updateEP12StateMachine` (0x2994a1, 352 bytes). No credit.

## Build

- Generic GOT mode, with `-fno-short-enums`.
- String: CarRepair.
- GOT slots: `Player::s_player` and `AchievementManager::s_achievementManager`.

## Miami behaviour

- Calls Vehicle virtual slot 52 (vtbl+208) every frame.
- The timer is an int, decremented by the double `getTimeStamp`.
- State 0 is the switch default.
- Sounds go through fireAndForget: 96 (pay), 93 (cancel), 98 (repair).
- Phases last 500, 2000 and 500 ms.
- The driver (Vehicle+640) is reparented around `Vehicle::repair(false)`, using the nodes at +336 and +344 and the driver's node at +16.

## Attempts (6)

Kept source (attempt 2): 352 bytes, the same size as retail. non_reloc_diff is 6, from a single instruction placement. In case 2, retail emits `movs r3, #3` before `cmp r0, #0; bge`, then branches to the store tail it shares with case 0. Ours emits the `movs` after the branch.

| # | Variant | Result |
|---|---|---|
| 1 | Chained assignment | timer/fade store order wrong |
| 2 | Separate stores | fixed the store order |
| 3 | `++state` | no change |
| 4 | Early `break` | no change |
| 5 | Case reorder | no change |
| 6 | `-fno-crossjumping` | 360 bytes |
