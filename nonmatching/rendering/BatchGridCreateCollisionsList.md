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
