# CCustomBatchGridSceneNode::CreateCollisionsList (0x2d161c, 4840 B)

Source: `BatchGridCreateCollisionsList.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. At measure, the unit's other selected functions still have no differences
outside relocations. No linked run was made.

Status: nonmatching, 4 attempts (limit 6).

| attempt | size | frame | instruction ratio | change |
|---|---|---|---|---|
| 1 | 4596 | 372 | 0.318 | raw mapped pointers, explicit unmap at the end |
| 2 | 4640 | 388 | 0.343 | scope objects for the mapped streams with an `operator[]` that returns a reference |
| 3 | 4960 | 380 | 0.376 | `id == 0xffff && j < count` as the inner loop's test, no `break`; angle helper forced inline; unit flag `-fno-data-sections` |
| 4 | 4756 | 388 | 0.340 | attempt 2 with the angle formula written out, `if (k < 4) continue` for the thin-quad test, and `-fno-data-sections` |

Retail's frame is 380 bytes. The ratio is that of Python's difflib over the instructions
with operands, so a different register or stack slot counts as a difference. It understates
how close the block structure is.

The saved source is attempt 3, which has the best ratio and retail's frame size. Its inner
loop test is known to be wrong: retail leaves the loop straight from the `push_back` to the
quad checks, as `break` does in attempts 2 and 4.

## What is established

- `MappedIndices` and `MappedPositions` give retail's order at the end (free the merged list,
  unmap the vertices, unmap the indices) and the three separate index offsets of the inner
  loop. GCC 4.4 does not treat names of reference type as induction variables.
- `ab`, `ac` and `bc` have Z set to zero before the squared lengths are taken; the cross
  product uses the full vectors and the operand order of `crossProduct` in
  PhysicAttributes.cpp.
- Retail reads the counter through a section anchor at offset 4. That needs
  `-fno-data-sections` on the unit, and with it the unit's other functions measure the same.
  Retail's .bss order is `count` 0xaa54ec, `countcol` 0xaa54f0, `vHalf` 0xaa54f4.
- `insertVertexIndexOverflow` stands in for retail's local clone at 0x2cf858 (196 B) of
  `vector<SCollisionVertexIndex>::_M_insert_overflow_aux`. Its object code has the same 91
  instructions as the clone. A linked run still has to verify it as a local extra.

## Remaining differences

1. The outer loop's increment. Retail keeps `i` in r4 and computes `i + 1` and the next
   index offset in each early `continue` block. Attempts 2 and 4 do not: DOM threads the
   thin-quad `continue` past the outer loop's test, because `count > i + 1` is already known
   from the entry test of the inner loop. The outer loop then has two increments, and ivopts
   chooses differently. Attempt 3 avoids this only because its combined test hides that fact.
   A source with `break` in which the quad checks do not follow from the inner loop's
   entry test at the time of dom1 would give both properties. No such form is known.
   Replacing the `isThin` flag with a test of `k` did not help: vrp1 threads that as well.
2. The operand order of several corner comparisons. Retail compares `r` with `c` in that
   order for all three members, `b.X` before `q.X`, but `q.Y` and `q.Z` before `b.Y` and
   `b.Z`. GCC orders these by SSA version, so look at them again when 1 is solved.
3. Stack slots and registers throughout, which depend on 1.

## For other functions of this unit

- This function inlines `IBuffer::unmap` twice, so it is a second user of the kind that
  BatchGridUpdateBillboards.md asks for.
- It owns `countcol`, which CreateCollisionCallbackWithSleep (0x2d65f4) needs in the unit's
  .bss before its own static.

## Sources of the facts

The body was written from the retail listing. Ghidra's decompiler output helped with the
first half only; it loses the control flow after that, because retail uses `bl` for long
branches inside the function.

## Reading of the whole listing (r19-less, nothing compiled, still 4 of 6)

- The inner loop leaves with `break`: after the `push_back` at 0x2d23a8 the code goes on to the four sides
  (0x2d23ac). The test `id != 0xffff` before the `push_back` is only made on the paths where `id = ic`
  (0x2d2064). Where `id = other` it is already known. The assignments in the saved source agree with this.
- `i + 1` and the index offset of the next triangle are computed once before the inner loop (0x2d1b5c and
  0x2d1bde) and in each early `continue`. Every `continue` then goes to one test at 0x2d1a54, also the thin-quad
  one at 0x2d28ac. That is one unthreaded outer test, whose inputs partial redundancy elimination made
  available on all edges.
- For DOM to leave this test alone, the quad checks must still be reachable from a path that skips the inner
  loop when dom1 runs. So the `break` must not have been threaded past the test of `id` in vrp1. A cause for this
  was not found. One idea is that the four indices are members of a structure which GCC splits only
  after vrp1. It is a guess, without support in the listing.
- Neither the nested `if` nor the late inliner effect applies. The conditions that are joined contain no calls, and
  a thin-quad helper would be inlined before vrp1 and give the same control flow as `isThin`.
- West Coast Hustle has no counterpart, by symbol or by source search.

## Diagnosis, round 21 (r21-d13, no new attempt)

Still 4 of 6 attempts. No form was found that keeps the `break` and stops DOM from threading the outer test, so
nothing was compiled for this function.

- As the second user of `IBuffer::unmap` it confirms the cause named in BatchGridUpdateBillboards.md.
- The static initializer (0x2d41ac) and the matched functions need this function at retail's size (4840 bytes) before
  `countcol` can stand in the unit's `.bss`. See BatchGridStaticInitializer.md.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/BatchGridCreateCollisionsList.cpp` in today's `tu-batch-grid`: 4960/4840, 3160 differing bytes.

## Round 30 (2026-12-25, r30-w3): attempts 5 to 9, nine in total

All five were compiled with `-fno-data-sections` in place of `-fdata-sections`. The saved source is now attempt 9. It is
based on the unit as it was before `buildCollisions` and `isCollisionSegment` were matched, so take only the function and its
helpers from it. The two ratios are those of a sequence comparison over opcodes and over opcodes with operands.

| Attempt | Form | Size | Differing bytes | Ratios |
|---|---|---|---|---|
| 5 | the four indices in a local array, plain `j < count` loop with `break` | 4756 | 3118 | 0.705 / 0.319 |
| 6 | `int j = i; while (id == 0xffff && ++j < count)`, no `break` | 4864 | 2984 | 0.665 / 0.437 |
| 7 | attempt 3 with `if (id != 0xffff) { merged.push_back(j); break; }` and the joined loop test kept | 4850 | 2532 | 0.727 / 0.487 |
| 8 | attempt 7 with `int j = i + 1` before the test `i < count - 1` | 4850 | 2530 | 0.725 / 0.487 |
| 9 | attempt 8 with `push_back(j)` moved behind the loop, at the start of the quad branch | 4848 | 2562 | 0.728 / 0.491 |

Confirmed:

- Remaining difference 1 above is solved by attempt 7. The joined condition `id == 0xffff && j < count` is kept in a bool
  temporary, so dom1 does not learn `i + 1 < count` from the entry of the inner loop and leaves the outer loop's test
  alone. The `break` still gives retail's direct exit from the `push_back`. The frame is 380 bytes and most
  stack slots agree.
- Attempts 8 and 9: the tree sink pass moves `j = i + 1` below the test `i < count - 1` again. Retail computes it once, before
  that test, and keeps it in r8 for both arms. So in retail the value has a use in both arms at that time, probably
  the outer loop's increment.

What still differs, mostly the order of blocks:

- The third area check continues in line in retail; ours places that copy after the next test.
- After `normalize()` retail falls into the inner loop and has the minimum and maximum section of the plain triangle at the end
  (0x2d26f8 on). Ours has that section first.
- The inner loop starts at its top in retail. Ours is rotated and entered in the middle.
- At the test of `normal.Z` retail has the `>= 0.17364822f` case in line, ours the other one.

Next idea: a form in which the outer increment shares the value `i + 1` with `j`, and the reason for the lower
estimate of the triangle section. The size of 4840 bytes is needed before `updateBillboards`, CreateCollisionCallbackWithSleep
and the static initializer can be added to the unit.

## Round 31 (2026-12-25, r31-w4): attempts 10 and 11, eleven in total

The saved source is still attempt 9. Both forms start from it and only change the three tests of the squared side lengths.

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 10 | all three tests in an inline helper that returns one bool | 4776 | 3087 |
| 11 | the first test alone, the last two in an inline helper that returns one bool | 4776 | 3088 |

A condition joined into a bool by an inline helper raises the frequency of the code behind it (VehicleCamera::update and
MenuManager::_drawMap were matched with such helpers). Here that is wrong, and the dumps give the reason:

- PRE only inserts a value into the early `continue` blocks when an edge on which the value is already known counts as hot.
  In attempt 9 the edges out of the loop body are cold, so the outer loop keeps one `i + 1`, and the copies in the `continue`
  blocks come from the later RTL pass. In attempts 10 and 11 the edges are hot. PRE then creates six more uses of
  `i + 1`, and ivopts takes a counter that starts at 1 (cost 52 against 76 for one that starts at 0). Retail keeps `i`
  in r4, a counter that starts at 0. So the body must stay as cold as in attempt 9.
- Retail still computes `i + 1` once before the test `i < count - 1`. In attempt 9 the sink pass moves it below the test,
  because vrp1 has already threaded the path that skips the inner loop past the test of `id`, which removes the use of `j`
  on that path. This suggests, without proof, that retail threads this path only in dom2 or vrp2, after the sink pass.
  That would also give the triangle section its low estimate and its place at the end of the function.

Next step: find a natural form in which vrp1 and dom1 cannot thread the test of `id` after the inner loop. One way is
more than 15 statements between the loop and the test. Moving the four side vectors there gives only 12, so it was not compiled.

## Round 32 (2026-12-25, r32-w3): saved form rebuilt with dumps, no new form compiled, eleven attempts in total

What the listing and the dumps add:

- The offset of the next triangle is computed once in each arm (0x2d1b70 and 0x2d1bde), which is what RTL partial redundancy elimination does with a value that only one arm
  uses. `i + 1` (0x2d1b5c) stands before the test. So at the end of the tree passes `j = i + 1` was still in the block of the test `i < count - 1`, and the sink pass did
  find a use of `j` on the path that skips the inner loop. The test of `id` after the loop was therefore still a real join when the sink pass ran, and
  neither vrp1 nor dom1 had threaded it. Only a pass after sink (vrp2, dom2, or a jump pass on RTL) can have removed it.
- The inner loop of retail tests only `j < count`, in the copied header (0x2d1bd0) and at the bottom (0x2d21b4). The joined test of attempts 3 and 7 to 9 is thus not
  retail's. It only hides the entry condition from dom1, which an unthreaded join would do as well.
- A source `if (j < count)` instead of `if (id != 0xffff)` after the loop is ruled out: the path that skips the loop would need a compare there, and retail has none.
- The four side vectors were not computed before the test. The saved form, which fills `sides` after `push_back`, gives retail's instruction sequence for
  them (only the first side stays in registers, the other three are read again from the array). So the idea of a join with more than 15 statements has no
  candidate left except the three index subtractions, which are far too few.
- A bool that holds `id != 0xffff` does not stop vrp1 as far as the source of GCC 4.4 is remembered here; this was not tested.

Still open: what kept the join from being threaded before the sink pass. One mechanism that fits every fact above is `id` in memory until tree PRE
(088), which replaces a load at the join by constants and leaves the threading to dom2. It needs an object that neither scalar replacement pass can split (for example one
with a variable index) and whose stores are dead afterwards. No use of such an object is visible in the listing, so no form was compiled.
