# Character::setDestinationFromAIDestination (`_ZN9Character31setDestinationFromAIDestinationEP11LevelObject`, 0x30dd8c, 292 B)

Status: nonmatching after 6 attempts (round 7, worker audio). GOT generic mode (got-tools-v2). Census kinds: PLT (`__aeabi_fcmpeq`).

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

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

- Retail copies the position member by member (load and store alternate, with offsets from `this`), as the assignment operator of
  `vector3d<float>` does. The saved source uses a plain struct, which gives a block copy and a larger frame. It should be rebuilt with the types of `Character.cpp`.
- The door side is the constant 1 or 2 on the two early exits, so the two tests must be separate (nested `if`), not one `&&`, which folds to a range test.
- Retail has the `isFriendly` result and `doorSide = 2` out of line and `chooseDoor` inline. The probabilities behind this were not worked out, so there is no proposal.

Free recheck 2026-12-25 (not counted): `CharacterSetDestinationFromAIDestination.cpp` in today's `tu-character`: 292/292, 195 differing bytes.

## Round 29 (r29-w2; 2 attempts, total 8)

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

## Round 30 (r30-w2): 1 attempt, total 9, parked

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

## Round 31 (r31-w2): 3 attempts, total 12, parked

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

## Round 32 (r32-w2, 0 attempts, total 12)

Analysis only, nothing was compiled. An `int` that holds the friendly result and is compared with `== 1` should give the 28% estimate, but the compiler may fold it before the profile. The frequency of the door block, below 2,000 in retail, stays unexplained, so this alone would not match.
