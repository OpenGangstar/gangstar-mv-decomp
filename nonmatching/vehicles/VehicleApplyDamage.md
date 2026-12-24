# Vehicle::applyDamage near miss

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
