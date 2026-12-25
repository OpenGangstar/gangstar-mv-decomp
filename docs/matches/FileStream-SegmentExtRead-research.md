# operator>>(ReadFileStream&, SSegmentExt&) (0x2956f0, 544 B): research record

Update 2026-12-25: matched in `src/game/rendering/GS3DStuff.cpp` (round 29, 2 attempts, at least 9 in total).

What was missing:
- The growth of the index vector is STLport's `_M_insert_overflow_aux(position, value, __false_type, fill length, at end)`, a member
  template defined outside the class with all its branches, called with the constants 1 and true. In this size it is over the limit of
  the early inliner (the einline2 dump shows the call left in place), so it is expanded in line at its only call after the branch
  estimates were made. A growth function with the constants written into it is either not expanded at the unit's inline limit or is
  expanded too early, which rotates the loop.
- `GameAllocator::deallocate` calls `CustomFree` without a test of the pointer.
- `SCollisionVertexIndex` has a constructor that clears the four indices and then the flag. `T()` clears the flag through another
  register.
- The constructor of `CollisionBodyDef` needs no `noinline`: GCC expands it here and calls it in the compile callback.

# Earlier notes (the source files and patches they name were removed)

Source: `FileStreamSegmentExtRead.cpp`. Externals:
- the ushort, uint, bool and SCollisionVertexIndex readers;
- CollisionBodyDef::Alloc;
- the local `vector<b2Body*>::vector(unsigned).clone.11`;
- `operator>> <CollisionBodyDef>`;
- CustomAlloc, CustomFree, memcpy and drop.
The harness was not run.

Local opcode diff: ours 255 against retail 245 instructions, 240 lines.
Every block's contents match retail:
- the capping test, written 6/9/10, so GCC emits 9, 6, 10;
- the material id read;
- the inline CollisionBodyDef constructor: vector clone first, then the
  b2BodyDef defaults and shape = 0;
- the 9-byte (as-base) element copies, from a user-declared empty
  destructor;
- the STLport overflow, with max(size, 1);
- the element move loop;
- the reverse destroy loop, whose closed-form end pointer feeds
  CustomFree(…, 0);
- the end-of-storage update.

The difference is the loop layout. Retail lays out the index loop as
init → read → `beq overflow` → fast copy → latch (`bhi` to init), with
the overflow block out of line. Ours rotates the loop (fast copy and latch
first, entered with `b.n`), which changes register allocation (stream in
sl rather than r8 and r9) and adds about 10 spills.

Variants tried, all still 240 lines:
- `__builtin_expect` on `finish != end`: 1 gives 242, 0 gives 274;
- a template vector with out-of-class insertOverflow;
- an int counter;
- a while loop;
- a hand-inlined push_back.

## Attempt count (2026-12-24)

At least 7 forms: the saved one and the six variants above (`__builtin_expect` with 1 and with 0 are two). That is
over the limit of 6, and no new form was compiled. The saved source, unchanged, compiled with the flags of `tu-gs3dstuff`
(`-finline-limit=80`, `-fstack-protector`): 352 bytes against 544, because the overflow path is no longer
inlined. The source also names the vector constructor clone through an assembler label, which the
unit rules do not allow, so it cannot be used as it is.

Free recheck 2026-12-25 (not counted), `operator>>(ReadFileStream&, SSegmentExt&)` (0x2956f0): `FileStreamSegmentExtRead.cpp` in today's `tu-gs3dstuff`: 300/544, 186 differing bytes.
