# buildCollisions and createCollisions

They are free functions of CCustomBatchGridSceneNode.cpp (unit `tu-batch-grid`):

- removeCollisions, 0x2d3a14, 500 B: matched and selected in the unit (2026-12-24)
- buildCollisions, 0x2d5340, 692 B: nonmatching; compiled in the unit as an uncredited open extra
- createCollisions, 0x2d55f4, 608 B: nonmatching; source in `BatchGridCollisions.cpp`

6 attempts each (limit reached). All three compile to exactly the retail size.

## Why buildCollisions is in the unit

removeCollisions is exact only while buildCollisions is in the same translation unit. Without it 18 bytes
differ: the operands of the comparison in `std::min(g_collisionIterations, count)` are exchanged, and with
them the stack slots sp+0 and sp+4.

Cause, from the inliner dumps of the two builds: `std::min` is inlined early in both and plays no part.
`queue<void*>::size()`, `queue<void*>::pop()` and `aabbox3d<float>::intersectsWithBox` differ. With one
caller in the file, GCC's early inliner takes them. With a second caller it answers "Not inlining: code
size would grow" and the later inliner takes them. The value `count` comes from `size()`, so this is
probably what changes the operand order. A legitimate context is therefore a second caller of these
helpers, and in this file only buildCollisions and createCollisions use the queues that way.

buildCollisions is the only code in the unit that uses isCollisionSegment, SSegmentExt::Restore and
CreateCollisions, so the unit lists it in `open_extras` (tools v3.7.17, docs/BUILDING.md). Once it
matches, select it and remove that entry.

## buildCollisions

82 non-relocation bytes differ, all from one block placement: the
`node->CreateCollisions(segment->index)` block (types 6, 9 and 10).

- retail: `cmp r2, #10; beq <end of function>`, body creation falls through
- ours: `cmp r2, #10; bne <body creation>`, the call falls through

The register choices at 0x1da and 0x236 also differ.

Cause, from the `profile` and `bbro` dumps: GCC predicts the test
`6 || 9 || 10` at 50/50, because both arms start with a call. Jump threading then
takes the edge of type 1 from the body-creation arm and leaves it with
probability 0. Retail fits when only the CreateCollisions arm has a call in its first
block (71 percent for the other arm). Swapped arms, an early `continue` and a
redundant `else if (ext->body)` did not give that result.

## createCollisions

58 non-relocation bytes differ, from 0x128 to 0x18a: the inlined segment lookup.
Retail loads the segment array and the stride (mesh +8 and +112) after the
group and range; ours loads the array first. The registers and stack slots of
those two values are swapped as a result. Everything before and after is equal.

## Findings

- `deque::size()` copies only the start iterator: `const iterator first = start;
  return finish - first;`. The label at the end of the inlined copy constructor keeps
  the loads of `cur`, `last` and `node` out of the size expression.
- `if (!box) continue; if (isCollisionSegment(...)) {...}` puts the segment work out
  of line, after the loop latch and the epilogue.
- The box corners are computed as two named vectors, all subtractions first.
- An `int` counter with `static_cast<unsigned int>(i) < count` gives `cmp count, i`.
- A second view of the segment pool (`SSegmentPool`) stops GCC from reusing the array
  and stride of the first lookup in removeCollisions.

## Diagnosis, round 21 (r21-d6, no new attempt)

The saved form was recompiled unchanged.

**createCollisions.** Only the inlined segment lookup differs: retail loads the group entry, the group table (+32),
index and count, then the stride (+112) and last the array (+8). In buildCollisions `getSourceSegment` gives that
order when its result is used at once. No form for createCollisions was found.

**buildCollisions.** In the optimized dump the second `type == 10` test has 100 percent towards CreateCollisions and 0
towards body creation, because jump threading removes the frequency of the type 1 edge from it. Retail needs the
body arm to stay the likelier one. No source form known.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/BatchGridCollisions.cpp` (createCollisions) in today's `tu-batch-grid`: 608/608, 58 differing bytes.

## Round 29 (r29-w5): buildCollisions attempts 7 to 12, 6 bytes left, parked

Best form: `BatchGridBuildCollisions.patch` (attempt 11, against `CCustomBatchGridSceneNode.cpp`), 692/692, 6 differing non-relocation bytes.
`removeCollisions` stays exact with it. The unit itself is unchanged.

| Attempt | Form | Result |
| --- | --- | --- |
| 7 | type read once into `const short type` | 808 bytes, GCC merges the tests into range tests |
| 8 | the eight type tests in the same `if` as `ext && ext->body && size() == 0` | 692, 18 bytes |
| 9 | 8 with the existing helper `getSegmentExt` | same bytes as 8 |
| 10 | 8 with the segment work in a static function with one caller | same bytes as 8, but better frequencies |
| 11 | 10 with `if (!isSegmentLoaded(..) \|\| !intersectsWithBox(..)) push; else ...` | 692, 6 bytes |
| 12 | 10 with `const bool ready = a && b; if (!ready) push; else ...` | same bytes as 8 |

Confirmed causes:

- Placement of the `CreateCollisions` block. Type 1 has its own jump past the last `type == 10` test, and GCC subtracts its frequency (28 percent of
  the first type test) from that test. With two nested `if`s the rest has 0 percent for body creation. With one `if` the edge of the outer condition
  is larger and body creation keeps 54 to 59 percent.
- Order of the `_M_push_back_aux_v` call and the `CreateCollisions` block at the end: by frequency. A call as the first statement of the
  loaded arm (the static function) gives that arm 29 percent, so the two become 37 and 38 instead of 26 and 39.
- Registers at +0x1da and +0x236: the reload registers go round in the order of the blocks. Retail's entry block of the segment work comes after the loop
  latch in that order, which the negated condition with `push` first gives.

The six bytes left (+0x14e to +0x15e) exchange r2 and r3 in the inlined `push`. The entry block of `push` has frequency 179 in ours and its
continuation 507, so the copy of `handle` is allocated before `finish.cur` and takes r3. Retail needs an entry block of more than half the
continuation's frequency; in attempts 8, 10 and 12 it has 654 and the registers are right, but there the segment work is in line again.

To try next: `if (!isSegmentLoaded(..)) push; else if (!intersectsWithBox(..)) push; else ...`, whose two equal copies GCC can merge after the register
allocation, or the condition in an inline predicate with an early `return false`. Attempts so far: 12.
