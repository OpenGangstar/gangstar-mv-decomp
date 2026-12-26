# Weapon::AOEDamage (0x2c5c40) research

## Update 2026-12-26: matched

Unit `tu-weapon`, 768 bytes, exact (round 50, r50-w3, attempt 8, 1 attempt in this visit). No `__builtin_expect`.

The saved form was rebuilt unchanged with dumps first: 768/768, 14 differing bytes. The block order simulator reproduces it. With E for the
entry block (546 of 10000), F for the cone test (488) and G for the block after it (142):

- The slot of the dot product and the X distance weighs 4F + 3G, each of the two addresses 4F + E. Retail's slot order needs 3G >= E, so G
  has to be about 182 or more. Above roughly 280 (estimated from the costs of two forms, not compiled) `radius` would
  get a register, which retail does not give it.
- The hint in `clamp` only replaced retail's block order. With the usual `min_(max_(value, low), high)` and one common frequency behind the
  cone test, none of the 14 values of G simulated between 142 and 488 gives retail's order. It comes out when the first block behind the cone test has about 244 and the
  blocks after the clamp have 488.
- That is what one joined condition gives: `if (object->isEnabled() && cone)` holds temporaries and calls, so GCC stores its result in a
  flag and tests the flag. The arm keeps the estimate 488 (29% of 1684), and jump threading gives its first block the real path
  frequency, 50% of 488.

The changes against the saved form are therefore: `isEnabled()` and the cone test in one condition instead of a separate `continue`; the clamp
that the other files use; the distance written as `(a - b).getLength()`, as in the exact sister `Character::AOEDamage`, so that no label
splits the first block. They were compiled together, not one by one.

Checks after the match, not attempts: the type tests in the order 3, 4, 5, 6 give a range test and 760 bytes. Reading `s_type` in each test
instead of the local `type` gives another order of the four compares with 3, 5, 6, 4. Both stay as they are. The names `unknown6e4`
and `type` are ours.

The source file `WeaponAOEDamage.cpp` that the notes below mention has been removed; it is in the Git history before this commit.

## Earlier notes

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN6Weapon9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi` | 0x2c5c40 | 768 | `WeaponAOEDamage.cpp` (removed) |

Compiled inside `src/game/combat/Weapon.cpp` with the flags of unit `tu-weapon`. The object has the
retail size and frame, and every instruction, register, branch and literal agrees. Zero match credit.

The only difference is the order of three spill slots (14 instructions):

| Value | Retail | GCC here |
| --- | --- | --- |
| partial dot product, then X distance | sp+0x14 | sp+0x1c |
| address of the first `source->GetPosition()` | sp+0x18 | sp+0x14 |
| address of the normalized difference | sp+0x1c | sp+0x18 |

Forms tried (6): a named direction vector and the `min_`/`max_` clamp; the direction as a temporary
(this fixes the stack layout); a ternary clamp; an assignment clamp; `__builtin_expect` on both the
cone test and the clamp (the cone hint moves `radius` into a register); the hint on the clamp alone
(this file). The type tests must be written 3, 5, 6, 4 to compile to retail's 5, 3, 4, 6.

GCC orders spill slots by the estimated reference frequency, so a form that raises the block after
the cone test slightly, less than `__builtin_expect` does, is the next thing to try.

## Round 21 (r21-d20)

The saved source was read only; no command was run on this function and nothing was compiled. No new lead beyond the frequency of the block after the cone test.
Attempts: 6, unchanged.

Free recheck 2026-12-25 (not counted), `Weapon::AOEDamage` (0x2c5c40): `WeaponAOEDamage.cpp` in today's `tu-weapon`: 768/768, 14 differing bytes.

## Round 28 (r28-d2)

During the diagnosis no form of this function was compiled, and no dump of it was made: an earlier worker had that command denied. The numbers
below come from dumps of the exact sister function `Character::AOEDamage` (0x3142d8) and are calculated for this one.

- GCC numbers the slots by summed reference frequency. With E for the entry block, F for the block with the cone test and G for the
  block after it, both addresses have 4F + E and the dot product slot has 4F + 3G. Retail needs 3G > E.
- In the saved form E is 54, F 48 and G 14, so the slot comes third. The two addresses are equal and keep their order.
- F and G keep the frequency from before jump threading. They depend on where the condition with the friend test starts.
- A hint on the cone test raises G to 48. The radius then costs more than the addresses (2496 against 1968) and takes a register.
- Proposed (medium confidence): `if (!data) continue;`, then the other pointer tests and the friend test in one
  condition. Calculated: F 67, G 19, retail's slot order, the same registers and the same block order.

### Result of the extra compile (attempt 7, allowed by the user)

The proposed filter was compiled once in `tu-weapon`: a miss, 760 of 768 bytes, worse than the saved form.

```cpp
if (!data)
    continue;
if (!*data || *data == source
    || (source && GameObjectManager::isCharacter(source) && GameObjectManager::isCharacter(*data)
        && FactionsManager::getInstance()->isFriendly(static_cast<Character*>(*data)->faction,
                                                      static_cast<Character*>(source)->faction)))
    continue;
```

The GOT base lost r9 and is spilled to sp+0x1c; r9 holds an address used in the loop instead. The calculation had 2744 for the GOT
base against 2576 for `radius` and 2032 for the addresses, assuming equal conflict counts. That assumption or the hand-written
flow graph is wrong. The saved form (`WeaponAOEDamage.cpp`, 14 bytes) stays the best one.

Attempts: 7.
