# Character::getProperty (0x31a81c) research

## Update 2026-12-25: matched

Unit `tu-character`, 6392 bytes, exact (round 32, r32-w2, 3 attempts in this visit, 19 in total).

| Attempt | Form | Differing bytes outside relocations |
|---|---|---|
| 17 | the form proposed below: case 22 with `if (!isInAVehicle()) bursts = false; else bursts = true;`, and tests of `this` in cases 18, 57 and 123 | 109 |
| 18 | the same case 22, with cases 18, 57 and 123 written plainly, without tests of `this` | 26, registers only |
| 19, matched | case 38 stands in front of case 24 | 0 |

What was wrong in the earlier notes: the block order that the simulations used as retail's order had two mistakes. Read again from the listing, the `isVisible()` part of case 18
(retail +0x14dc) comes before the calls of cases 104 and 44, and the preheader load of case 57 (+0x184a) comes before the `isGun()` test of case 22. With the corrected order the
simulator gives retail's layout with the plain forms of cases 18, 57 and 123, and only case 22 needs a special shape. The tests of `this`, and the conclusions below that the third tests of
cases 18 and 123 and the load of case 57 must weigh less than the others, are therefore obsolete.

- Case 22: the zero block needs a frequency of about 33 to 40. `isInAVehicle()` true has to be the first edge into the join of `bursts`; the join is reused for that edge
  and the `canBurst()` block gets 7, which leaves 40 for the zero block.
- Case 38: reload hands out r2 and r3 in turn, in source order. In retail the first free choice of the function had already taken r2 before case 24. The only reload with a free choice that
  gets r2 in retail at a place which breaks the rotation is the load of `faction` in case 38, so that case comes before case 24 in the source. Its place between cases 0 and 24 is not known more exactly.

`isWatchedCharacterAttackingEnemy`, `hasMovementFlag` and `Weapon::isVisible` are inferred inline helpers; retail has no symbols for them.

## Earlier notes (from the near-miss README)

The patches and the source that these notes mention have been removed; they are in the Git history before this commit.

| `getProperty(int) const` | 0x31a81c | 6392 / 6392 | 234, order of 2 tail block groups | 16 |

- `getProperty`: jump table (0x5bcd3c, 172 entries), all case blocks before case 44 and their order are
  equal. After the case 44 tests retail and ours have the same blocks, but five groups are placed in
  another order: the three tests of case 171, the `isInAVehicle` and `isInDeepWater` calls, the vehicle
  distance blocks of cases 33 and 34, and the zero block of case 22. The changed distances turn
  `beq` + `b` pairs into single branches, which is the size difference of 8 bytes, and shift the scratch
  register (r2 or r3) in the distance blocks of cases 24 and 42. The other 243 selected functions and
  `meleeKick` keep their bytes with this definition in the unit.
  Findings that gave the current form:
  - The order of the blocks comes from the Fibonacci heap in `bb-reorder.c`. All cases have the same key,
    so the order depends only on the sequence of insertions and removals. A simulation of the last
    round, checked against the `-fdump-rtl-bbro-details` log, reproduced the order of all cases. It showed
    that case 31 must not have a zero block of its own. Its helper therefore returns `int`; as `bool` it
    gets a private zero block, and case 48 moves.
  - `value = x ? expr : 0` with an `int` expression shares the common zero block. `value = x && expr`
    gets a private one.
  - Case 36 needs the flag test as `(movementFlags & flag) == flag` in an inline helper. Every form with
    `movementFlags & 0x10000` becomes a shift and `bic` where retail has `and`, `neg`, `adc`.
  - Casting `LevelObject*` directly to `const Character*` selects the non-const `isDriving()`. Case 30
    needs the cast through `Character*`.
  - Calling `currentTime()` here exceeds the inline growth limit of the unit and breaks `meleeKick`.
  Update 2026-12-25 (3 new attempts, 9 in total): 6392/6392, 627 differing bytes, and all 2742 instructions
  have a counterpart; only the place of four block groups differs. `declarations-3.patch` still applies to
  today's unit after dropping its `hasAmmo`, `isUnderVehicle` and `canMoveInCover` lines, which the unit now has.
  - Confirmed cause of the 8 missing bytes: case 171 must not be the last case of the source. GCC 4.4 gives
    the early return prediction (39%) to every edge into a block that leads to the return, except when that
    block is the last one of the function. With case 171 last, its first test had 71/29; with any one-block
    case after it (case 167 in the saved form) it has 61/39, and its tests move to the retail place.
  - Attempt 7: that order, and case 22 as nested `if`/`else` statements with `value = 0` in the last `else`:
    6392/6392, 579 bytes, but wrong code. Case 22 then shares the common zero block, where retail has its own.
  - Attempt 8 (saved): that order with case 22 as before.
  - The simulation of the older form (attempt 6), changed by hand, gives
    the full retail order of all 308 blocks when these frequencies also change. The zero block of case 22 needs 33 to 40 (ours 19).
    Also, the second `isGun()` block of case 22 needs at least 14 (ours 11), or the PRE block of case 57
    needs 7 to 10 (ours 13). Last, the third tests of cases 30, 104 and 44 must have a higher frequency than those of
    cases 18 and 123. Examples: 18 for cases 30 and 104 with 13 for the rest, or 13 for cases 30, 44 and
    104 with 9 for cases 18 and 123. In our form all five have 13. No source form for this was found yet.
  - Attempt 9 (6388/6392, 3995 bytes, not kept): `getWeapon() && isGun()` of case 18, `target && isCharacter(target)` of
    case 123 and the part of case 22 after `getWeapon()` as inline `bool` helpers. A helper that ends with the call raises
    the block after it from 13 to 23 (50% instead of 29%), so it joins the trace of the test, which retail does not have.
    With the helper, the zero block of case 22 rises from 19 to 29, but the results of `canBurst` and `isReady` get a common block that
    retail does not have.
  Next idea: a form of cases 30 and 104 in which the `isCharacter` test gets 39% instead of 29%, and a form of
  case 22 in which the first `getWeapon()` test gets about 49% instead of 70%.

- Free recheck 2026-12-25 (not counted): `getProperty`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 6384/6392, 1139 differing bytes.

### Round 30: `getProperty` (r30-w2, 1 attempt, total 10, parked)

- 10: case 22 as one inline `bool` member with one `return` for each arm (`if (!getWeapon()) return false; if (firesInBursts()) return canBurst(); ...`). 6392 / 6392, 628 differing
  (saved form: 627), again with every instruction present. The first `getWeapon()` test gets 78.3% (early return estimate, because the edge goes directly to the join), the `firesInBursts()` and
  `isProjectile()` tests stay at 50%, and the `isGun()` block gets 13. It needs at least 15 there and 33 for the zero block.
- Simulation, refined: retail's whole order also follows when the third test of cases 18 and 123 has 9 and that of cases 30, 44 and 104 has 13 (9 is 45 * 20.7%), or 13 and 18 (45 * 39%).
  The second tests must keep 45: with 50 (78.3%) in these cases the order gets worse (222 of 308 blocks), so an `if (a && b && c) value = 1; else value = 0;` form is ruled out.
  In case 22 one change is enough if the `isGun()` block has about 19 or more, because its failing edge then also raises the zero block to 33.
- The early return estimate applies only to an edge that goes directly to the join, not to an arm that computes the result with a call.

### `getProperty` (0x31a81c), 6 attempts, total 16, parked with one precise next form

The saved form is now attempt 12: 6392 / 6392, 234 differing bytes (627 before). It needs `declarations-7.patch`, made against `Character.cpp` of commit 7ce9d613. Every instruction
has a counterpart, and only the zero block of case 22 and the last blocks of case 171 are in another place. Block numbers below are those of the RTL dump. The bb-reorder simulator gives our order exactly for every form.

What the attempts proved:

- Case 18 as an inline member with `if (!getWeapon()) return false;` and a folded test of `this` before `isGun()` has 40 in its second block and 12 in its third. Case 123 as
  `target && (this && isCharacter(target) && ...)` has 38 and 11. With these two, cases 18, 30, 44, 104 and 123 are all in retail's place.
  `target && this && ...` without the brackets does not work, because the front end joins two simple tests into one.
- Case 57 needs less than the `isGun()` block of case 22 in its `isCritter()` block. One folded test of `this` behind `target` gives 11, enough when `isGun()` has 13.
- Case 22 needs 33 to 41 in its zero block. That block is made when GCC leaves SSA form, and its frequency is 65 minus the blocks that assign a call result: `canBurst()`, the
  first `isReady()` and the second `isReady()`. It is not the sum of its edges, as the notes above assumed.
- With one early return for each case (first test 78.3%, `isGun()` 13, second `isReady()` 5) the zero block is 65 - 13 - 5 - `canBurst()`, so the `canBurst()` block has to have 6 to 14.
- The `canBurst()` block stands behind the join of the `isAutomatic() || isInAVehicle()` result. All edges into that join are threaded in `vrp1`. The join is reused for the target of its first
  edge and keeps the frequency of that edge only; the other target gets a copy with the sum. First edge `isAutomatic()` true: 36, zero block 11. First edge "neither": 44, zero block 3.
  First edge `isInAVehicle()` true: 8, zero block 39, and the simulation then gives retail's order for all 308 blocks.

| Attempt | Case 22 | Result | `canBurst()` / zero block |
|---|---|---|---|
| 11 | saved form, `this` before `isGun()`; 123 without brackets | 6416 / 6392, 4196 | 32 / 23 |
| 12 (saved) | saved form, `this` before and inside the conditional; three tests in case 57 | 6392 / 6392, 234 | 27 / 26 |
| 13 | member with early returns; `firesInBursts()` as `if (automatic) return true; if (!vehicle) return false; return true;` | 6392 / 6392, 688 | 36 / 11 |
| 14 | the same, `firesInBursts()` as `if (!automatic) { if (vehicle) return true; return false; } return true;` | 688 | 36 / 11 |
| 15 | in the case itself, `bool bursts = true; if (!automatic) { if (!vehicle) bursts = false; } else { bursts = true; }` | 688 | 44 / 3 |
| 16 | in the case itself, `if (!automatic) { if (vehicle) bursts = true; else bursts = false; } else { bursts = true; }` | 688 | 44 / 3 |

Order of the edges, read from the CFG dumps: in a helper that is inlined, the edges follow the order of the blocks in the helper, so `isAutomatic()` always comes first. In the function itself the `then` branch of the nested
`if` ends in a jump that is resolved later, so its edge comes last, and the edge of the `else` branch comes first. Removing a block that only sets a constant keeps the place of its edge.

Next attempt (17), not compiled because the visit limit of 6 was reached. It is attempt 16 with the inner `if` turned round, so that the `else` branch is `bursts = true`. Expected 0 differing bytes.
Cases 18, 57 (one test of `this`) and 123 are as described above, `firesInBursts()` is not used, and case 22 is:

```cpp
        {
            bool ready = false;
            if (getWeapon()) {
                bool bursts;
                if (!getWeapon()->isAutomatic()) {
                    if (!isInAVehicle())
                        bursts = false;
                    else
                        bursts = true;
                } else {
                    bursts = true;
                }
                if (bursts)
                    ready = canBurst();
                else if (getWeapon()->isProjectile())
                    ready = getWeapon()->isReady(unknown1732 * 0.25f);
                else if (getWeapon()->isGun())
                    ready = getWeapon()->isReady(unknown1732);
            }
            value = ready;
        }
```

```cpp
    case 57:
        value = target
            && (this && ((GameObjectManager::isCharacter(target) && static_cast<Character*>(target)->unknown1452)
                || GameObjectManager::isCritter(target))
            && (!static_cast<Character*>(target)->isCurrentPlayer()
                || (CHudManager::s_hudManager->isInWalkHud()
                    && !Application::GetInstance()->controls->isInTransition())));
```
