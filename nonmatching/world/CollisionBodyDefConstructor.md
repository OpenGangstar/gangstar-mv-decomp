# CollisionBodyDef::CollisionBodyDef (near match)

- Symbol: `_ZN16CollisionBodyDefC1Ev`, retail 0x2914e0, 56 bytes.
  - Retail binds it WEAK, so the definition carries
    `__attribute__((weak))`.
  - Retail has no C2. Unit spec used: `discarded_definitions:
    ["_ZN16CollisionBodyDefC2Ev"]`, flags as game-object-list.
- Previous blocker (a tool gap) is fixed: the call to the local clone
  `_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EEC1Ej.clone.11` now binds
  through the v3.1 asm-label declaration.
- Attempts: 5.
  - Best was attempt 4, which is this source: 56/56 bytes, non_reloc_diff=13.
    It also had a WEAK binding error, which this file now fixes.
  - +12..+24 and +32..+48 are floats. Their `0.0f` is a separate
    constant from the integer/bool zero, which explains retail's two
    zero registers.
- Remaining diff, in the bool/pointer group:
  - Retail allocates true=r1, offsets=r3, zero=r2, with the zero
    materialised before the +52 store.
  - The draft allocates true=r2, offsets=r3, and materialises zero=r3
    after the +52 store.
  - Moving `userInfo = 0` first made it worse (nrd 31).

## Diagnosis, round 20 (2026-12-24, r20-regs2): cause found, nothing of this function compiled

This note and its source come from the world worker. **The attempt count stays at 5, so one attempt is
left.**

**Cause.** The object holds a Box2D `b2BodyDef` at +12, not separate members. `GS3DStuff.cpp` already has
that view (`CollisionBodyDef` with `bodies`, `bodyDef`, `shape`) and an inline `b2BodyDef()` constructor.
The saved form assigns the user data after the bools as a separate statement. In the inline constructor
the statement `userData = 0` comes before the position, `position.Set` passes float zeros, and the pointer
and the bools share one integer zero that is set up before the first byte store.

**Evidence.** The exact `CoverObject::Load` (0x31dea8) inlines the same constructor and has the same
sequence: one, then zero, then the byte stores, and the user data and bool stores from the integer zero.
A snippet with an unrelated, smaller class (a member built by a call, a member with such a constructor, a
pointer) gives `movs r1,#1; movs r3; movs r2,#0; strb r1; ... adds r0,r4,#0; str r2; strb r2; str r2`,
which is retail's register choice and order for the whole tail.

**Proposed form (not compiled), in `src/game/rendering/GS3DStuff.cpp`:**

    CollisionBodyDef::CollisionBodyDef() : shape(0) {}

with the vector member's constructor calling the local clone, as in the saved source, without an
assembler label (a local stand-in, as the unit uses for its other clones).

**Prediction.** Equal at 56 bytes, every difference covered. Confidence about 93%.
