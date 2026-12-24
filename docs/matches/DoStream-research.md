# CCustomBatchGridSceneNode::doStream (0x2d58fc, 264 B)

## Update 2026-12-25: matched (r29-w5)

The function is in `src/game/rendering/CCustomBatchGridSceneNode.cpp`, unit `tu-batch-grid`. Attempts: 1 in this visit, 7 in all.

The matching form has no outer `if (collision) { ... }`. Each of the three conditions starts with its own `collision &&`.

The clue is the copy of the first type test behind the grid insert (0xd8 to 0xdc). The block reorderer makes such a copy only if the edge
into it has at least 10 % of the entry frequency, and the insert had 6.4 % in the old form. A condition of the form
`collision && collision->getType() == 2` with an inline accessor goes through a temporary flag, so the profile pass gives the body 50 %
instead of 28 % of 85 %. Jump threading later removes the flag and the repeated null tests but keeps the frequencies. The insert then has
13.5 %, and the tests of the type are more frequent as well, so the type gets r0 and the copy of the segment pointer r2.

The older notes follow.

Former source: `nonmatching/rendering/BatchGridDoStream.cpp` (removed, in the Git history). Externals:
- CreateCollisionCallback(int, void*, void*)
- vector<SSegment*, GameAllocator>::_M_insert_overflow (true_type)

Status: nonmatching after 6 attempts. The kept attempt (3) compiles about
8 bytes smaller than retail.

Matches:
- the descriptor lookup (records +8, stride +0x70, pointer +0x2c)
- the type-2 grid insert, with width, x and y preloaded and the inline
  push_back
- the unfolded type chain 8, 7, 6, 9, 10, 3, 5, 4
- the type-1 empty-shape-list callback
- the return of the segment byte at +0x20

Source-shape findings:
- An inline `getType()` accessor stops GCC from folding the chain into a
  range test. Retail does not fold it.
- GCC reverses the order of the `x != 0xffff && y != 0xffff` pair.

Remaining differences, register allocation only:
- Retail moves `this` to r5 before loading the mesh into r0.
- Retail keeps a copy of the segment pointer in r2 on every path and reads
  the +0x20 return byte through it. That adds three `adds r2, r1, #0`.
- Retail re-sign-extends the type into r0, not r3, for the 6..4 and ==1
  tests.

Tried: plain field compares (range-folded), the accessor, the x/y order
swap, an early return for a null descriptor, and splitting the 8/7 test
into its own if.

## Attempt count: 6 (limit 6)

Five attempts are recorded above. The sixth replaced the first `getType() == 2` test by a
switch, to change its predicted probability. It gives 256 of 264 bytes with 201 bytes different,
against 172 for the kept form, because the type 8/7 callback moves up into the chain. The kept
source is unchanged.

## Diagnosis, round 21 (r21-d13, no new attempt)

The saved form was compiled unchanged: 256 of 264 bytes. The aligned comparison shows one pattern: retail keeps the type
in r0 and a copy of the segment pointer in r2, ours has the type in r3 and the copy in r0. Our copy takes r0 because the
return byte is read through it into r0. No source form for the other choice is known. The limit is reached.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/BatchGridDoStream.cpp` in today's `tu-batch-grid`: 256/264, 172 differing bytes.
