# Vehicle::Load(Structs::Vehicle const&) research

## Update 2026-12-25: matched (r32-w4, attempt 19)

`src/game/vehicles/Vehicle.cpp`, unit `tu-vehicle`: `_ZN7Vehicle4LoadERKN7Structs7VehicleE` 0x34d7e0 (1,484 bytes), linked and exact with
the unit's flags unchanged. The other selections of the unit stay exact. 19 attempts in all, 1 in this visit.

Form 19 is form 18 with `init98 * (double)9.80665f` for the gravity constant. The retail literal 0x40239d0140000000 is the float
9.80665f widened to double, and a double literal with rounded digits missed its low word.

Inferred, not observed: the list of morphing meshes at +0x164 with its iterator, and the written-out constructors of `GameAllocator` and of
that iterator. The written-out `case 9: break;` is inferred from retail's jump table and block order.

The rest of this file is the older history. It refers to source files that have been removed.

## Update 2026-12-25 (r31-w7): form 18, one constant left

Attempts: 6 in this visit (13 to 18), 18 in total. Parked at the limit of the visit. No credit is claimed.

`VehicleLoad.patch` holds form 18 and all configuration rows (symbol, jump table, external functions). It applies to `b14880f1` plus the CreateBody match.
All 1484 bytes are equal except one literal, the low word of the gravity constant at +0x338: retail 0x40000000, ours 0x3ffffffe. The
linked check of `tu-vehicle` accepts the rest of the function's declarations and stops only there. It has not reported on the functions after Load.

**Next step, not compiled.** The retail constant 0x40239d0140000000 is exactly the float 9.80665f converted to double. In `Vehicle::Load`, replace

    inita4 = init98 * 9.80665016174316;

by `inita4 = init98 * (double)9.80665f;` and run `tryunit.py . tu-vehicle`.

| Form | Change | Size | Result |
|---|---|---:|---|
| 13 | form 11 with `GameAllocator` (written-out constructor, as in `Player.cpp`), and an explicit guard around the loop | 1476 | the loop is rotated, worse |
| 14 | 13 without the guard | 1476 | order of the stores in the slow path right |
| 15 | 14 with the sound cases in another source order | 1476 | same sound order as 14 |
| 16 | 14 with `case 9: break;` written out | 1484 | loop, registers and sound order right |
| 17 | 16 with the morphing mesh as the first element of a list, read through an iterator | 1484 | load order at 0x3b4 right |
| 18 | 17 with the six node names as the named arrays that the unit already has | 1484 | same code, read-only data as declared |

What each step showed:

- **`case 9`.** Retail's jump table sends 9 to the code after the switch, like the default. Written out, the case is a separate edge at profile time. This changes
  the block order (RUF last) and also gives `i = 0` in front of the loop guard with the retail registers (0x25e).
- **Iterator.** The written-out constructor of the iterator ends the basic block, so `sceneNode` is loaded before the offset 0x164. The list at +0x164 is
  inferred from this and from the read at +8, which is the value of a list node.

The older notes follow.

- Symbol: `_ZN7Vehicle4LoadERKN7Structs7VehicleE`, retail 0x34d7e0 (Thumb), 1484 bytes, unit `tu-vehicle`.
- Source: `VehicleLoad.cpp`, form 3: 1488 bytes, 120 changed lines. `CustomVector::push_back` and
  `insertOverflow` are in `Vehicle.cpp`.
  Attempts: 6 of 6, the limit. No credit is claimed.

All field copies, the switch on the engine type and the node setup are equal.

## Remaining differences

1. The loop that fills `customVector` (0x34da3e to 0x34daec): ours is rotated by the block layout; retail is not, and has the
   slow path of `push_back` out of line, with `i = 0` set before the guard.
2. 0x34db94: retail loads `sceneNode` before the offset of the morphing record.
3. The engine sound blocks are in the order F450, V12, RUF in retail; ours has RUF before V12, whatever the source order.

## Forms

| Form | Change | Size | Changed lines |
|---|---|---:|---:|
| 1 | first version | 1480 | 130 |
| 2 | local `root` for the scene node | 1488 | 178 |
| 3 | the same without the local | 1488 | 120 |
| 4 | full `_M_insert_overflow` signature with fill length and `atEnd` | 1488 | 186 |
| 5 | growth size as `oldSize > 1 ? oldSize : 1` | 1480 | 148 |
| 6 | growth as a free function on references; local for the morphing record | 1488 | 120, same differences as form 3 |

The frequency of the loop body decides difference 1: 9100 with a guard probability of 85% in form 6, 93.3% in
form 5. See "Block order" in `docs/matches/Vehicle-updateNPCEngine-research.md`.

## Diagnosis, worker r21-d24 (no attempt used)

Form 3 was rebuilt unchanged in the current unit, whose vector helper has changed since: 1484 of 1484 bytes, 113 differing lines.

- Difference 1: `bb-reorder.c` rotates a loop only if its back edge has more than 4/5 of the frequency of the loop header. Here it
  has 91%, because only the loop-exit heuristic applies. Retail's loop is not rotated, so its back edge has at most 80%.
  Retail also sets `i = 0` before the guard. The original loop therefore needs another exit prediction, or another shape.
  No form with this effect was found.
- Differences 2 and 3 are unchanged. There is no proposal.

Free recheck 2026-12-25 (not counted): `VehicleLoad.cpp` in today's `Vehicle.cpp`: 1484/1484, 209 differing bytes.

## Diagnosis, round 29 (r29-w6, 2026-12-25): no attempt used, parked

The saved form was rebuilt unchanged with dumps: 1484/1484, 215 differing bytes. The cause of difference 1 is not the back edge, as the
previous diagnosis says, but the slow path of `push_back`:

- `rotate_loop` in `bb-reorder.c` puts the block with the most frequent exit from the trace last. Here the edge to the slow path (15% of 9100 =
  1365) beats the loop exit (9% = 819), so the loop is rotated behind the test `finish != endOfStorage`. In retail the bottom test is last, so
  the edge to the slow path has to be below 819, a probability of less than 9%.
- The pointer heuristic alone gives 15%. Together with the call heuristic it gives 6.7% (610), which also puts the slow path and
  its `oldSize != 0` arm where retail has them. The call heuristic applies only if the first block of the slow path contains a call when the profile
  is made. So `insertOverflow` was still a call at that time in the original, and was inlined later, by the IPA inliner.
- Here `einline2` already inlines it, because it has one caller and its removal makes the unit smaller.
  A next visit needs evidence for a reason why the original kept the call, for example a second caller in the unit. Load is the only
  function of the retail unit with this growth code (the next one is in `DebugCamera::updateTouchInputs`).
- `i = 0` stands before the guard in retail and behind it here.

## Attempts 7 to 12 (r30-w7, 2026-12-25): parked, 12 in total

The unit now has `-finline-limit=160` (see `docs/matches/Vehicle-updateNPCEngine-research.md`). That solves the main part of difference 1. The
best form is attempt 11, saved as `VehicleLoad.patch` against `Vehicle.cpp`. `VehicleLoad.cpp` is the older form 3.

| Attempt | Change | Size | Result |
|---:|---|---:|---|
| 7 | growth as a static template function on the vector, with count and `atEnd` | 1484 | growth still inlined early, loop rotated |
| 8 | growth as an ordinary member with a `__true_type` parameter, as in `Metro.cpp` | 1484 | same bytes as 7 |
| 9 | 8 with `-finline-limit=72` | 1476 | loop not rotated, slow path out of line as in retail; the memmove block is at the end of the function |
| 10 | 8 with `-finline-limit=160` | 1476 | same bytes as 9 |
| 11 | 10 with `extern template` on the copy helper, and an accessor for the morphing record | 1476 | the memmove block is behind the `max` block as in retail; the accessor changes nothing |
| 12 | 11 with the allocator of `Player.cpp` (`GameAllocator() {}` written out) and `CustomVector<int>& values = customVector;` before the loop | 1476 | `stm r6!` before `CustomFree` and the finish pointer stored before the start pointer, as in retail; the reference stays in a register, which is wrong |

What is left after attempt 11, with the allocator of attempt 12:

- `i = 0` before the guard. This is an if-conversion (RTL pass ce1, "IF-CASE-2"), which moves the single instruction of the block `i = 0` above the
  test. It is possible only if the copied loop header does not fall through into that block. In our build the header is placed directly before
  the loop. The loop passes create the block before the loop again several times (profile, vrp1), and its place alternates: behind
  `Init4CylNaSounds()`, then behind `InitRUFSounds()`. If the first of these blocks survived until the header is copied (ch), the header
  would stay behind `Init4CylNaSounds()` and the if-conversion should apply. That needs a statement before the loop that lives until vrp1 and leaves no
  code. This is a reading of the dumps and not proved. The reference of attempt 12 does live that long, but it never disappears.
- The registers of the three vector offsets and the order of the load of `sceneNode` and the offset 0x164 (difference 2) probably follow
  from the reload order after `i = 0`. Not proved.
- Difference 3, the order of the V12 and RUF blocks, was not looked at again. The comparison of attempts 7 to 12 does not show call targets in retail.

Next step: attempt 11 with the allocator of attempt 12 and without the reference, then a form that keeps the block before the loop.
