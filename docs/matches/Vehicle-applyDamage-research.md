# Vehicle::applyDamage research

## Update 2026-12-25: matched (r30-w7, attempts 17 and 18)

`src/game/vehicles/Vehicle.cpp`, unit `tu-vehicle`: `_ZN7Vehicle11applyDamageEiiP11LevelObject` 0x34ca00 (416 bytes), linked and exact. No
`__builtin_expect` is used.

| # | Form | Size | Result |
|---|---|---:|---|
| 17 | in the unit; `this == Lock::getInstance()->target`; the damage test in an inline bool helper | 416 | block order after the driver test wrong |
| 18 | the same with the test written in the `if`, player side `Player::GetPlayer() == driver` | 416 | exact |

Cause: the condition calls an inline function, so its value goes through a flag that is tested again. When jump threading removes the
retest, the block behind it takes the frequency of the first incoming edge only, not the sum. In form 17 that edge is the flag
test of the driver (450). In form 18 the edges are created in another order and the first is the flag test of the empty vehicle (80).
The health update then falls below the last limit of block reordering, is laid out after the other traces are found, and is joined
directly behind the driver's flag test. `LevelObject::applyDamage` returns bool.

The source file that the older notes name was removed after the match.


- Symbol: `_ZN7Vehicle11applyDamageEiiP11LevelObject`, retail 0x34ca00, 416 bytes.
- The best form is `VehicleApplyDamage.cpp`. Against retail it leaves 16 normalized lines of difference:
  - The same instructions and registers as retail, except for one block.
  - After `Lock::getInstance()->animate()`, GCC duplicates the `m_health > 0` test and `return true` (6 instructions). Retail branches back to the shared test instead (`b.n 34cb22`).
- Forms tried (16 probes):
  - Loop index type: `unsigned`, `int` cast to `unsigned`, `unsigned short`, do/while, or a local passenger pointer. The `int` index matches.
  - Driver flag test: an owner pointer, a ternary, an if/else bool, or an `&&`/`||` chain. The ternary is best.
  - The tail written as an early return, a combined `if`, nested returns, or a ternary mayhem argument.
  - Lock comparison operand order, and `__builtin_expect` on the lock or health tests. Expecting the lock test true got from 26 to 16 lines.

Attempts: 16, over the limit of 6. No new form may be compiled without a ruling.

## Round 21 (r21-d3): cause of the remaining difference

No changed form was compiled. The attempt count stays at 16.

GCC copies the health test because `__builtin_expect` gives the `animate()` block a frequency of 609. Copying stops below 284, a tenth of the entry frequency. Retail needs three things: the lock block below 284, both sides of the lock test about equal, and the flag test in favour of the health update. No source form with all three is known.

## Visit r29-w6, 2026-12-25 (no attempt used, total stays at 16)

The saved form was rebuilt unchanged with dumps and its block order was reproduced with the shared simulator.

- The matched `Character::applyDamage` and `Vehicle::_handleDestruction` test the lock with
  `this == Lock::getInstance()->target`. That gives the `animate()` block 6.7%. Here it cannot be right as it stands:
  the lock test would then continue into the health test, because the health test's block is the start of a trace.
- Retail puts the health test after the player test (0x34cb0e). So the player test and the health test are in one trace,
  which is found before the lock test's trace ends. The lock test's sides are then about equal, as noted above.
- WCH's `Vehicle::applyDamage` nests the tests: `if (!(flags & 4)) { if (player != driver) return; }`. A Miami form
  with this shape has not been compiled. No calculation shows that it moves the lock test to 50%, so it was not tried.
