# ContactListener::Add research

## Update 2026-12-25 (round 34): matched

Form 9 below is exact in `src/game/world/PhysicAttributes.cpp` (unit `tu-physic-attributes`, 0x2b2610,
3244 bytes), together with every other selected function of the unit. No new form was needed.

The unit was blocked by the vtable order in `.data.rel.ro`. `ContactFilter::ShouldCollide` is now
compiled in its place as an uncredited open extra (`open_extras`). Its body is not matched, but it has
retail's size (2884 bytes) and is ContactFilter's key function, so all three vtables come out at retail's addresses.
It is matched since round 51 (`ContactFilterShouldCollide-research.md`). The
vtables of ContactFilter and ContactListener are declared as `comdat_referrers`; the verifier compares their
words with retail. They now refer to the inline destructors, so the unit's `kept_weak` list was no longer
allowed and was removed. `CappingCollisionManager::pairExist` stays exact with the final set of declarations.

The patch and the older source are in the history at commit d1292551 (nonmatching/world/).

## Update 2026-12-25 (round 32): the function is exact, the unit is not

The saved patch now compiles to 3244 of 3244 bytes with 0 differing bytes (relocations masked). It
still has no credit, because the unit cannot be verified without `ContactFilter::ShouldCollide`:

- `Add` is the key function of `ContactListener`, so the unit now emits that vtable. Retail has the
  vtables of `DestructionListener`, `ContactFilter` and `ContactListener` next to each other in
  `.data.rel.ro` (0x642e88, 0x642ea0, 0x642eb8). The one in the middle is only emitted once
  `ShouldCollide` is defined, so `ContactListener` lands 0x18 bytes too low. The tool reports
  "shared relro members are not at one retail base in compiled order".
- `CappingCollisionManager::pairExist` changes by one byte with forms 9 and 10. The order of its SSA names depends on the
  declaration numbers, which every added function shifts. Check it again in the final unit.
- `numContacts` gets its retail place in `.bss` (0xb4024) with `Add` in the unit.

The patch holds the source and the config rows. The two digests of the vtable are still zero
in it; the tool prints the right values when the layout agrees.

Attempts of this visit (5, total 10):

| Form | Change | Bytes | Differing bytes |
| --- | --- | --- | --- |
| 6 | helper for the type test with separate returns, energy helper, `i != 5` | 3268 | 2159 |
| 7 | `velocity.Set(x, y)` in the grenade blocks, scale evaluated first | 3248 | 750 |
| 8 | no helpers: `getType() == 3 \|\| getType() == 5`, a separate energy test, the mesh assigned after `GetInstance()` | 3248 | 760 |
| 9 | form 8 with the segment address written out, the scale in a local, and a reference to the slot | 3244 | 0 |
| 10 | form 9 with two more members of `SSegmentExt` declared | 3244 | 0 |

Causes, each confirmed by the form that removed it:

1. A condition with inlined accessor calls is evaluated into a 0/1 value that is tested at 50%. Jump
   threading then gives the slot entry the frequency of the first type test, and the slot body stays at 10 or
   more, so that the products use shifts. This also gives the retail order of the cold blocks.
2. `b2Vec2(x, y)` leaves a constructor label that hides the early return behind it. `velocity.Set(x, y)`
   leaves none, so the exploded test gets the early return estimate as well (20.7% instead of 29%).
   The second null block then gets the retail order.
3. The slot search blocks must have a frequency below 20. Above that, the GOT offset and the array address
   are coloured in the other order. The two separate 50% tests of form 8 give that.
4. `DestructibleInfo& info = s_destructibleInfos[i]` expands the product before the array address. With
   the array written out in each statement the address comes first and the product gets r3 instead of r2.

The older sections below describe forms 1 to 5.

Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN15ContactListener3AddEPK14b2ContactPoint` (0x2b2610, 3244 bytes). No credit. The function
is complete: every call, field offset, constant and branch of the retail listing has a
counterpart.

Measured on the object file, not linked: 3212 bytes against 3244, 1451 instructions against
1464, opcode similarity 0.902. The frame agrees, and so do the instructions from 0x2b2646 to
0x2b2f12 apart from one inverted and one longer branch, the first null block, the literal
pools and one displaced block.

## Facts

- `b2ContactPoint`: shape1, shape2, position (+0x08), velocity (+0x10), normal (+0x18).
- `b2Body`: linear velocity +0x40, shape list +0x64, mass +0x74. `b2Shape`: restitution +0x1c.
- `LevelObject::s_type[objectType at +0x24]`: 8 character, 18 rocket, 19 grenade, 20 molotov.
  The three projectiles hold their launcher at +0x34; the exploded flag is at +0x58, +0x60 and
  +0x64.
- The launcher is a `Character*`. With a `LevelObject*` member GCC swaps the operands of all
  six launcher compares.
- `Vehicle`: explosion flag +0x1c9, driver +0x280, sensor contact count +0x2a4, horn flag
  +0x2ac, explosion timer +0x3a4 (set to 6000). `Character`: wall flag +0x452, movement flags
  +0x584 (bit 0x40 is set on the driver of a vehicle hit by the player).
- `DestructibleInfo`: the two shapes at +0 and +4, the velocity of the hitting body (b2Vec2) at
  +8, the scaled hit direction at +16, a 2000 ms timer at +0x98c.
- Ghidra gave the control flow, the offsets and the constants correctly. It showed the shared
  epilogue as a separate function and lost by-value structure arguments and the float
  arguments of `powf` and `sqrtf`.

## Attempts (5)

1. Straight reconstruction: 3200 bytes, similarity 0.752.
2. Body data set inside the null tests, a local for the player, explicit energy steps: 3176
   bytes, 0.877.
3. Typed launchers, body data copied after the owner, slot search separate from the slot use:
   3212 bytes, 0.902. This is the form in the patch.
4. Form 3 with `LevelObject::s_type[object->objectType]` in the tests in place of an accessor:
   3296 bytes, 0.663. Block frequencies rise about threefold and the first half is laid out
   differently.
5. Form 3 with the horn tests nested under the sensor test: 3224 bytes, 0.849.

## Remaining differences

- Multiplication by the 2448-byte record size in the two slot blocks. Retail uses shifts and
  adds, which GCC only chooses where the block frequency is at least 10 of 10000. Form 3
  gives 5 and 6. Forms 4 and 5 reach the threshold and then use shifts too.
- The order of the cold blocks at the end. Retail: horn test of the first object, second slot,
  police test, wall test, first slot, horn test of the second object. In form 3 the entry
  frequencies are 17, 24, 12, 12, 18 and 9, so retail needs both slot entries at roughly 0.51
  to 0.65 of these values, while their bodies stay at 10 or more.
- The first null block. GCC copies the load of the second body data into it because it visits
  that block before the second null block; both have frequency 1500 and retail visits them in
  the other order.
- The object-level comparison also shows 109 changed bytes in `CollisionMesh::intersectLine`
  with forms 3 and 5, but not with forms 1, 2 and 4.

## Next hypothesis

A call inside the block guarded by the segment type test would give that test the 29% call
prediction, which is inside the required range. The slot search must then be predicted to
succeed, as with a helper that returns the free index. One attempt is left.

## Live range shrinking (worker r18-world, no new attempt)

A dump of the saved patch shows that pass `128t.lrs` skips every region of this function. The largest basic
block has 34 statements and the pass needs 39. In this form the pass therefore has no part in
the remaining differences. Five of six attempts remain used.

## Round 21 (r21-d14, no attempt used)

The patch no longer applies to the current source; it applies to the file as of commit b5bef85b. There the unchanged form gives 3212
bytes against 3244.

- Correction: in a hot block GCC uses shifts only for the product with 153 (`index * 153 + 1`). The products with 2448 and 306 stay
  `muls`. The mix in retail therefore fits one rule for both slots: both bodies are hot (10 or more).
- In the saved form the slot bodies have frequency 0 when RTL is made, because jump threading subtracts it. Their entries have 18 and 24.
- The 29% call prediction proposed above gives entries of about 10.4 and 13.6, which is retail's order. With a 50% energy test behind
  it the bodies get at most 5 to 7, which is not hot. Retail needs almost no loss between the entry and the body. The proposal alone is
  therefore not enough.
- The visiting order of the first null block is still unexplained.

No form is predicted to be exact, so the last attempt stays unused. Attempts: 5 of 6.

Free recheck 2026-12-25 (not counted): `ContactListenerAdd.patch` in today's `tu-physic-attributes`: 3212/3244 bytes, 2320 differing bytes.

Round 29, 2026-12-25: not compiled. No form is predicted to explain all differences, so the sixth attempt
stays unused (5 of 6). Parked.

Round 30, 2026-12-25: no attempt used (5 in total). The patch was merged into today's source in a scratch
copy, which gives the same 3212 bytes with 2320 differing bytes. The merge needs three things: the contact flags of `LevelObject`
move into a view class of their own, and the fields at +0 and +4 of `DestructibleInfo` are the two shapes,
so `SayGoodbye` uses the second one. In the profile dump the blocks with the energy have frequencies 24 and 18,
the energy test halves them to 12 and 9, and the slot body gets 6 and 5. Reasoned from the dump, not compiled:
writing the slot body inside the search loop removes the threaded test, but each round then leaves the loop
with only 4.5 %, so the body gets about 2. A helper called for both shapes does not help either, because an inlined
body never gets more than the frequency of its call. No form is predicted to reach the required 10.

Round 31, 2026-12-25 (r31-w1): no attempt used (5 in total). The patch (same form) was adapted to the present unit, with the member names of
the matched `DestructibleInfo::update`. It gives the same 3212 bytes with 2320 different.

Call targets (round 32, `callees.py` on the saved form): 121 of 121, no difference.
