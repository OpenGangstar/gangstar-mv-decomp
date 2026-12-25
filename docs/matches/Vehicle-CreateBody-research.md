# Vehicle::CreateBody research

## Update 2026-12-25: matched (r31-w7, attempts 9 and 10)

`src/game/vehicles/Vehicle.cpp`, unit `tu-vehicle`: `_ZN7Vehicle10CreateBodyEv` 0x34b55c (1,216 bytes), linked and exact with the
unit's flags. `-fno-short-enums` is not needed, because `b2ShapeType` has a word-sized dummy value. 10 attempts in all.

| # | Form | Size | Result |
|---|---|---:|---|
| 9 | the positions of both caps and the centre written through a reference cast to a glitch vector | 1216 | registers different everywhere |
| 10 | only the centre changed: `b2Vec2 center[1]` | 1216 | exact |

Both open pairs had one cause. A store to a member of an array element has no variable name in its memory reference, so the scheduler
compares only the field: `center[0].x` may alias `rearCap.localPosition.x`, but not `.y`, and `center[0].y` may alias the reload of
`length`. Each of the two instructions gets the one dependent that decides the tie. The array is inferred from this effect.

The rest of this file is the older history. It refers to a source file that has been removed.

## Checkpoint C5

Unmatched. Six of six source attempts used. No unit registered and no credit. Equal size, 43 non-relocation bytes differ.

| Field | Value |
| --- | --- |
| Symbol | `_ZN7Vehicle10CreateBodyEv` |
| Miami Thumb entry | `0x34b55d`, 1,216 bytes |
| Source | `VehicleCreateBody.cpp` (best attempt, C5) |
| WCH reference | `src/game/vehicles/Vehicle.cpp:5262-5341` (matched in WCH) |

## Flags

`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-rtti -fno-short-enums`

Shape `type` is a full word at +4 (`str`), so `-fno-short-enums` is required.

## Attempts

Measured with the pool harness `tryunit.py --measure`. This is an object-only check. Relocation fields are excluded and nothing is linked, so it earns no credit. This function loads `s_world` and the definition vtables through the GOT.

| # | Change | Object bytes | Non-relocation byte diffs |
| --- | --- | ---: | ---: |
| 1 | Approved C1 source, rotation constant made `float` (`-0.0174532924f`, retail `0xbc8efa35` with `__aeabi_fmul`) | 1140 | 790 |
| 2 | Box2D 2.0.1 constructor bodies (assignments), named `back` so `fadd(halfWidth, back)` keeps operand order, inertia `(float)mass * (D*w*2 + L*L) / 12` with stores after the computation, two separate `new Box2DUserInfo` sites | 1196 | 608 |
| 3 | Cap `localPosition.x = 0` stored after radius, sensor centre `x` stored before `y` is computed, branch arms assign `collisionBody->userData` | 1208 | 396 |
| 4 | `field160` as a pointer (cold-block order now matches: mesh-null fallback, then field160==0 block), body loaded inside each branch before `CustomAlloc`, fallback reads bounds floats directly | 1216 | 80 |
| 5 | WCH-style per-field hull vertices (`vertices[i].x = ...; .y = ...`), rear cap order y, x, radius | 1216 | **43** |
| 6 | C5 plus rear cap x, y, radius and `span` declared before `diameter` | 1216 | 46 (reverted) |

## Remaining differences (C5)

All remaining differences are scheduling or register choice. Control flow, calls, constants, stack layout and block order already match.

1. Rear cap, `+0x1f4`: retail loads `front` into r7 and `fp` into r3, then stores radius, x, y. C5 swaps the r3 and r7 roles and stores y before x.
2. Sensor, `+0x22e`: retail does `ldr r0,[sp,#44]` (length) before `str r1,[sp,#60]` (vtable). C5 reverses the two.
3. Mass block, `+0x2e6`-`+0x352`: retail holds D=2w in r7, L in sl and the mass in r9. It keeps 0x260 in r5 and 0x254 in r7 for the `SetMass` setup. C5 uses r5, r7 and sl, and puts 0x260 in r3.

## Inferences recorded

- Miami has 4 polygon vertex slots and the count is at +0x40. Polygon definitions are 68 bytes and circle definitions 44.
- `self+0x160` is tested as nonzero. Treating it as a pointer reproduces retail block placement. Its meaning is unresolved.
- Box2DUserInfo receives sentinel `(void*)-1`. That constant is held at SP+0x20 and also feeds the 0xffff mask halfwords.

## Next hypothesis

Copy WCH's local-alloc priority hints to the mass block. WCH repeats a no-op `restitution = 0.0f` store so a float-zero pseudo outranks another. Try the same trick, or a no-op extra use of D or L, to steer D into r7. For the rear-cap and sensor swaps, try small statement-order changes around `rearCap.density`/`filter` and `sensor.isSensor`.

## Diagnosis, worker r21-d24 (no attempt used)

The saved form reproduces 1216 of 1216 bytes only with `-fno-short-enums` added to the unit flags. Three independent spots differ:
the roles of r3 and r7 and the store order at the rear cap; the store of the sensor's virtual table; and the mass block, whose
registers are shifted by one (r5 to r7, r7 to sl, sl to r9). The last one fits a reload that takes r5 as spill register for
the 0x260 offset of the `bodyMass.I` store. No source form was found, so there is no proposal.

Free recheck 2026-12-25 (not counted): `VehicleCreateBody.cpp` in today's `Vehicle.cpp`: 1216/1216, 43 differing bytes.

## Attempt 7, visit r29-w6 (2026-12-25): 6 differing bytes

One attempt this visit, 7 in all. `VehicleCreateBody.cpp` is now this form (1216/1216, 6 differing bytes, measured with
the unit's flags plus `-fno-short-enums`). Two changes against C5:

1. `bodyMass.I = mass * (...) / 12.0f` is written directly and before the other three stores. GCC expands the address of the
   store first, so the offset 0x260 is live through the whole calculation. It takes r5 and moves the other values to r7,
   sl and r9, as in retail. The later stores overtake this one in the second scheduler. The mass block is exact now.
2. The rear cap sets `radius`, `x`, `y` in the same order as the front cap. The roles of r3 and r7 are right now.

What remains are two pairs of independent instructions in the wrong order, both decided in the second scheduler:

- 0x1fa: retail stores `localPosition.x` before `localPosition.y`. Both have priority 465 and are ready in the same cycle. The
  build takes `y` because more instructions depend on it (it also blocks the next use of r7).
- 0x22e: retail loads `length` before it stores the sensor's virtual table. Both have priority 459 and three dependents, so
  the build takes the one that comes first in the code, which is the store.

The scheduler starts a new dependence list after about 33 memory accesses. In the build that happens at the last
halfword of `rearCap.filter`. If it happened two accesses later, at the store of `x`, the first pair would come out as in retail.
No source order was found that moves it, because the number of accesses before it is fixed. The second pair is not explained.
No further form was compiled.

## Attempt 8, visit r30-w7 (2026-12-25): no gain, 8 in all

Form: `localPosition.Set(0.0f, rear)` and `.Set(0.0f, front)` for the caps, and `b2Vec2(0.0f, expression)` passed straight to
`SetAsBox`. Result 1204/1216. `Set` gives exactly the bytes of the separate assignments, so the first pair is unchanged. The unnamed
centre is wrong: its `x` is stored after the soft-float calls and its address is not kept in r8. Retail has a named centre whose `x` is
stored before `y` is calculated. The saved source stays the attempt 7 form.

What the second scheduler's dependence lists show (rebuild of the saved form, `-fdump-rtl-sched2-details -fsched-verbose=6`):

- The pending memory list cannot explain either pair. Retail makes the same accesses, and every store before the flush must be
  scheduled before it. That leaves `hull.filter.categoryBits` and the last halfword of `rearCap.filter` as the only possible flush points,
  the same as in the build. The idea of attempt 7 (a flush two accesses later) is therefore excluded.
- Both pairs are ties of equal priority, decided by the number of dependent instructions, then by source order.
- Second pair: load of `length` 3 dependents, vtable store 3. Retail's order needs a fourth dependent for the load. The only
  candidate is the store of `center.y`. It would depend on the load if its memory reference had no variable name (`<variable>.y`
  in the dumps, as the `hull.vertices[i]` stores have), that is, if it were written through a pointer or as a member of an array element.
- First pair: `y` has 4 dependents, `x` 3. `x` needs two more. It gets them only if `x` alone is written through such a nameless
  reference and comes after `y` in the source. No natural form with that property was found.

Next visit: look for a Box2D or glitch helper that writes one component through a pointer. Do not try orders of the three rear cap
stores again: radius, x, y in any order that keeps radius before y gives the same schedule.
