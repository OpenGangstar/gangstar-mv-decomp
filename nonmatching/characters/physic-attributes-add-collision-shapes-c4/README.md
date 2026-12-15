# PhysicAttributes::AddCollisionShapes, checkpoint C4

Unmatched. Four of six source attempts used. No unit registered and no credit.

| Field | Value |
| --- | --- |
| Symbol | `_ZN16PhysicAttributes18AddCollisionShapesEit` |
| Miami Thumb entry | `0x2acae9`, 1,884 bytes |
| Source | [PhysicAttributesAddCollisionShapes.cpp](PhysicAttributesAddCollisionShapes.cpp) |
| WCH reference | `src/game/characters/PhysicAttributes.cpp:2140-2218` (matched in WCH) |

## Flags

`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-short-enums`

`-fno-short-enums` is required: retail stores the shape type at polygon+4 as a full word (`0x2ad126`).

## Attempts

Measured with the pool harness `tryunit.py --measure`. This is an object-only check. Relocation fields are excluded and nothing is linked. It earns no credit.

| # | Change | Object bytes | Retail bytes | Non-relocation byte diffs |
| --- | --- | ---: | ---: | ---: |
| C1 | First WCH-derived hypothesis (Codex era) | 1696 | 1884 | not recorded (STRB at polygon+4) |
| C2 | C1 plus `-fno-short-enums` | 1696 | 1884 | 1224 |
| C3 | Neighbour test repeated inside a `switch (edge)` arm, as in WCH. Retail has two copies of the test (`0x2ace3c`, `0x2acf2c`) | 1712 | 1884 | 1248 |
| C4 | Irrlicht-style `min_`/`max_` returning `const T&`: `min_(min_(second.Z, first.Z), third.Z)` and `max_(third.Z, max_(first.Z, second.Z))` | 1868 | 1884 | 1378 |

C4 shows that `first`, `second` and `third` live in memory in retail. Retail zero-initialises four `vector3d` locals at entry (SP+0x100, +0x10c, +0x118, +0x124), stores x/y/z after each unpack, and selects the height through stack addresses (`0x2ad058`-`0x2ad0b4`). C4 reproduces this, which closes most of the size gap. The raw non-relocation count rose because every later offset now shifts.

## Remaining differences (C4)

- Frame is `sub sp, #316`; retail uses `#308`, so C4 keeps 8 bytes too many on the stack. All SP-relative offsets differ as a result.
- The vertex search loop: C4 tail-duplicates the not-found path (`adds r3, r5, #3`). Retail has a single loop with `beq` to the common join (`0x2acba0`-`0x2acbae`).
- Register allocation in the triangle loop: retail keeps the triangle in r7 and vertexIndex in r5. C4 uses r5 and r4.
- The order of the min/max comparisons was not re-checked after C4. Retail order is LT, LT, GT, LT.

## Next hypothesis

Find the extra 8 bytes of frame. Candidates are `position` or `pointA`/`pointB` kept as an addressable `b2Vec2`, or the `normal` temporary. Retail stores `normal` at SP+0xf4 and copies it to spill slots after `normalize`. Try `pointA`/`pointB` as `vector2d<float>` fields assigned separately, as in WCH, and a WCH-style `b2Vec2 delta(0,0); delta.x = ...`. Then revisit the vertex-search loop.
