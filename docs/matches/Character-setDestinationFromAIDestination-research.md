# Character::setDestinationFromAIDestination

Update 2026-12-25: matched in `tu-character`, 0x30dd8c, 292 bytes, round 34 (r34-w2), 6 attempts in that visit (22 in total).

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 17 | nested tests, `const int hostile = !isFriendly(...); if (hostile > 0) {} else {...}` | 296 | 234 |
| 18 | 13 with the cases 2 and 1 exchanged, `const int friendly = ...; if (friendly == 1)`, `door && isDoorUsable(car)` | 296 | 198 |
| 19 | 16 with the driver test in an `int` helper that is compared with 1 | 300 | 236 |
| 20 | as 19, but written in the function itself with `else door = 2;` and `else door = 1;`, and `player > 0` | 284 | 193 |
| 21 | helper `chooseDoor` that ends in `return doorIndex;` for the door 2, `||` conditions, one never-written static in front of it | 292 | 166 |
| 22 | as 21, nested conditions with a `goto` to that last `return`, the failure block in front of the door choice | 292 | 0 |

- **Constants 1 and 2.** Retail loads 1 in front of the compare with 1, but has one `movs r2, #2` for the path with door 2 and the friendly path. Both paths have to share one block. An empty shared
  block is removed. With `return doorIndex;` the block holds a load. It is replaced by the constant 2 late enough for the block to stay. GCC then puts the assignment of 1 directly behind its test, and the
  first if-conversion moves it in front of the compare.
- **Block order.** It needs the block with the constant 2 and the door block below 2000, and the friendly block below 500 (the limits of the trace search: 20% in the second round, 5% in the third).
  The simulator gave retail's order for form 22 before it was compiled. `||` or a helper that returns the result of the conditions gives the friendly path 71%, because the other path has a call
  that the test guards. Nested `if` statements with a `goto` keep 50%.
- **`strb r2`** in the failure block: the copy propagation after register allocation starts a block with the values of its predecessor only if that one was visited before. The failure block must stand before the block that
  chooses the door, otherwise the instruction uses r0.
- **Inferred source.** `chooseDoor` and its `goto`, the block `noDoor`, and the static `s_ignoreVehicleDoors`. The static is never written, so GCC removes its test after the branches are estimated and retail cannot
  show it. It lowers all blocks behind it to 61%. No other form was found for that.
- `getClosestEntryPoint()` is written as the virtual call (slot 59) at this place. As the inline member it became a real call in attempts 20 and 21, where its block was cold. The member was not tried in form 22.

## Earlier notes (from the near-miss README)

Status: nonmatching after 16 attempts; the best form is attempt 13 in `setDestinationFromAIDestination.patch` (round 33). GOT generic mode (got-tools-v2). Census kinds: PLT (`__aeabi_fcmpeq`).

The semantics are fully decoded; the kept source is attempt 6, at 296/292 B with 212 non-reloc diffs.

Fields:

| Offset | Field |
|---|---|
| 0x450 | `hasDestination` (bool) |
| 0x514 | destination (Vector3) |
| 0x598 | faction |
| 0x670 | cached door side |
| Vehicle 0x280 | driver |
| Vehicle slot 59 (+236) | choose door for a character |

Retail vs ours:
- **Registers:** retail keeps `this` in r5 and `target` in r4; ours has them swapped.
- **Frame:** retail is 0x1c (GetPosition temp at sp+0, door at sp+12); ours is 0x24.
- **Door-side test:** retail tests `doorSide == 1` and `== 2` as separate compares with a constant side in r2, which looks like cross-jumped tails. Ours folds `!= 1 && != 2` into a range test.
- **Branch directions:** several differ; for example, retail puts the `isCharacter` check and `doorSide = 2` out of line.

Tried:
- A switch with a call per case: 332 B.
- Nested `if (doorSide != 1) if (doorSide != 2)`: 304 B. This gives separate compares, but the layout is still inverted.
- Inverted friendly polarity: 308 B.
- Explicit door scalars.
- An if/else-if first block: same result as attempt 1.

### Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

- Retail copies the position member by member (load and store alternate, with offsets from `this`), as the assignment operator of
  `vector3d<float>` does. The saved source uses a plain struct, which gives a block copy and a larger frame. It should be rebuilt with the types of `Character.cpp`.
- The door side is the constant 1 or 2 on the two early exits, so the two tests must be separate (nested `if`), not one `&&`, which folds to a range test.
- Retail has the `isFriendly` result and `doorSide = 2` out of line and `chooseDoor` inline. The probabilities behind this were not worked out, so there is no proposal.

Free recheck 2026-12-25 (not counted): `CharacterSetDestinationFromAIDestination.cpp` in today's `tu-character`: 292/292, 195 differing bytes.

### Round 29 (r29-w2; 2 attempts, total 8)

Both forms were compiled in today's `Character.cpp` with its own types (`destinationPending`, `doorIndex`, `m_driver`, `getClosestEntryPoint`). The
saved source stays the best form (292 / 292, 195 differing).

- Form 1: one `(isVehicle || isCharacter) && !sceneNode` test, nested `!= 1` and `!= 2` tests, `return` after a failed door choice, a named
  `const vector3df door`. 300 / 292, 236 differing. The member copies and the two door tests are now like retail's.
- Form 2: as form 1, with `if (doorIndex) { ... } else destinationPending = false;` and no `return`. 292 / 292, 223 differing.
- Block layout, by simulation from form 1: the first ten blocks of retail need the door choice to fail with 50% or more (ours 39%) and
  `isFriendly()` to be true with at most 50% (ours 50%). The vehicle tests, the door tests and the player test then need 71 to 86% (ours 51% for `!= 2` and
  50% for the player test). In 150,000 sampled combinations none gave retail's tail, where `doorIndex = 2` and `getDoorPosition()` come after the position branch.
  So the flow graph itself differs, probably with separate `getDoorPosition()` calls that were merged later.
- Next: work out a form in which each door value has its own call and the shared tail is made by cross jumping. The round 7 switch (332 bytes) did not do this.

### Round 30 (r30-w2): 1 attempt, total 9, parked

- Attempt: an inline member `setDestinationToDoor(car, door)` (call, copy, the -1.0f test, both stores), called from four places: `== 1`, `== 2`, friendly driver, and
  chosen door. 400 / 292, 241 differing. Cross jumping merges three of the four copies. The fourth stays because GCC reuses the zero result of `isCurrentPlayer()`
  for `destinationPending = false` on that path. The block order is close to retail's (the merged door code is at the end), but the tail must be one block in the source.
- Retail loads 1 and 2 as constants before the call, so the door number is a local variable (or separate arguments), not `doorIndex` read again.
- The "100%" after the door choice in form 2 is left behind by jump threading. It ties the choice to the `destinationPending = false` block and changes the order.
- The retail flow graph (one door block, constant 2 shared by the `== 2` and the friendly path) was simulated. It gives retail's exact order when all of these hold:
  `!= 1` 72% to 91% and `!= 2` 51% (both as in the nested tests today); the friendly result leads to `doorIndex = 2` with 39% or less (ours 50%); the door block
  has a frequency below 2000 (ours 2059 to 2768); the choice fails with 39 to 71%.
- With a `switch` on `doorIndex` the third of 7100 for the default case also gives the order, again only with a door block below 2000 and a friendly result below 40%.
- Next: find a form that gives the friendly path 29 to 39% and leaves the door block a stale frequency near 1400.

`Character::roundCorner` was read again in the same visit; no form is justified by its dumps, so nothing was compiled (5 in total).

### Round 31 (r31-w2): 3 attempts, total 12, parked

All forms use the types of today's `Character.cpp`. The saved source stays the best by bytes (292 / 292, 195 differing), but attempt 3 below has the closest flow graph.

1. Each door value with its own `getDoorPosition()` call and copy, one shared -1.0f test after them: 320 / 292, 236 differing. The call blocks do merge, except those whose temporary has another
   stack slot. Retail loads the door number before the `== 1` test, so it has one call block and a local door variable, not separate calls.
2. The same in an inline member with a `return` for each case, and nested `if` statements for the friendly test: 328 / 292, 233 differing. The nested tests remove the stored result of the `&&` expression,
   and the choice and the failure then follow the friendly test as in retail.
3. A local `door`, nested tests, `goto` after `doorIndex = 2`, the position branch first and `if (this && door)`: 300 / 292, 216 differing, 79 of 135 instructions equal (48 before):

```cpp
void Character::setDestinationFromAIDestination(LevelObject* object)
{
    if ((GameObjectManager::isVehicle(object) || GameObjectManager::isCharacter(object)) && !object->sceneNode)
        destinationPending = false;
    if (!GameObjectManager::isVehicle(object)) {
        destination = object->GetPosition();
        destinationPending = true;
    } else {
        Vehicle* car = static_cast<Vehicle*>(object);
        int door = doorIndex;
        if (door != 1) {
            if (door != 2) {
                if (!isCurrentPlayer()) {
                    if (car->m_driver) {
                        if (FactionsManager::getInstance()->isFriendly(faction, car->m_driver->faction)) {
                            doorIndex = 2;
                            door = 2;
                            goto chosen;
                        }
                    }
                }
                door = car->getClosestEntryPoint(*this);
                doorIndex = door;
            }
        }
    chosen:
        if (this && door) {
            const vector3df position = car->getDoorPosition(door);
            destination = position;
            if (position.X == -1.0f && position.Y == -1.0f && position.Z == -1.0f)
                destinationPending = false;
            else
                destinationPending = true;
        } else {
            destinationPending = false;
        }
    }
}
```

- `goto` has no estimate in C++ with this compiler (the friendly test stays at 50%). `this && door` is folded to one test without a jump, so it does not lower the door block; two nested `if` statements would.
- Simulation of retail's graph (`!= 1` at 72%, `!= 2` at 51% as they are now): the order is right when the friendly result has at most about 30% and the door block is below 2000. With `!= 1` at 61% or less, 39% to 45% is
  enough for the friendly result. A choice that fails with 39% to 79% is fine.
- The door block gets below 2000 with the failure branch last in the source (29%, 2299) and one folded pointer test in its own `if` (about 1950).
- Open: what gives the friendly result 30% or less. A call in that block that disappears later would (29%), or an early return estimate from a helper that is inlined late. A helper with one caller is inlined early,
  and no other function of the unit contains this code.

### Round 32 (r32-w2, 0 attempts, total 12)

Analysis only, nothing was compiled. An `int` that holds the friendly result and is compared with `== 1` should give the 28% estimate, but the compiler may fold it before the profile. The frequency of the door block, below 2,000 in retail, stays unexplained, so this alone would not match.

### Round 33 (r33-w2): 4 attempts, total 16, parked

`setDestinationFromAIDestination.patch` holds attempt 13. It applies to today's `Character.cpp` and replaces the old standalone source: 288 / 292, 182 differing. Up to the friendly test the
instructions and registers are retail's, except that the constant 2 is loaded before its compare and not the constant 1. After that the same instructions stand in another block order. The helpers are inferred.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 13 | an inline `chooseDoor(car)` with a `switch` on `doorIndex` (default first) that returns the door, one test and one door block after it | 288 | 182 |
| 14 | nested `!= 1` and `!= 2` tests, an inline `setDoor(door)`, and `door && isDoorUsable(car)`, where the helper tests a static level that is never written | 284 | 204 |
| 15 | as 14, the tests in the helper with `return 1` and `return 2`, and the static test in `setDoor` too | 296 | 222 |
| 16 | as 15 without `setDoor`, the friendly condition as one `&&` | 296 | 218 |

- **Door block, solved.** The door block needs a frequency below 2000. `door && isDoorUsable(car)` with the folded test gives it 1988 (attempts 14 to 16; attempt 13 has 2767).
- **Friendly test, open.** Its arm must have at most 45%; it has 50% in all forms. The simulator then gives retail's order (`5c`, `74`, `7c`, `86`, `8c`, `92`, `9c`, `bc`, `c4`, the door block) from the graph of attempt 13.
  - A visible call in the friendly arm would give 29%. `setDoor` was meant as a helper that is inlined late, but two uses are not enough to stop the early inliner here, even with the static test and a call in it.
  - The `&&` condition keeps natural frequencies on both sides (457 and 2162), so the arm with the lower frequency still comes first.
- In attempt 16 the inline `getClosestEntryPoint` became a real call. The unit has one more use of it because the helper `isDoorUsable` calls it. Use another call there.
- **Constant 1.** Retail loads 1 before the compare with 1 and shares one `movs r2, #2` between the `== 2` path and the friendly path. No form gives that yet.
- Call targets compared with retail: `isVehicle()` has three calls in retail and two in ours. The third is the copy of the test block that the block order makes (0x30de20), not another call in the source.
- Tools checked: joined and negated conditions (16), static level that is never written (14, 15), late inlining (14, 15), a `switch` with an extra case (attempt 13 has the third of 7100, no effect on the friendly test),
  an early return in the arm (it does not lead straight to the return). None gives the friendly arm less than 50%.
