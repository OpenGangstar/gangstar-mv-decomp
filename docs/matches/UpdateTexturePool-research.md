# CCustomBatchGridSceneNode::updateTexturePool (0x2d5f3c, 1720 B)

## Update 2026-12-25: matched (r29-w5, attempts 7 to 10)

Source: `src/game/rendering/CCustomBatchGridSceneNode.cpp`, unit `tu-batch-grid`.

| Attempt | Change | Size | Differing bytes |
|---|---|---|---|
| 7 | attempt 6 with `unsigned int` counters over the visited bits | 1716 | 704 (shifted) |
| 8 | the bit index comes from an inline function with `int` parameters | 1720 | 63 |
| 9 | `if (texture && !texture->isStreamed())` as one condition, the test of `streamById` nested in it | 1720 | 46 |
| 10 | `const unsigned int row = y * size.Width;` in the outer loop, no index function | 1720 | 0 |

What decided each place:

- Test of `size.Width` before `x = 0` (0x2d62d4). If the outer loop's body starts with a statement, the copied header of the inner
  loop joins that block and falls through into the block with `x = 0`. If-conversion leaves that shape alone. Without the statement the copied
  header lies behind the inner loop and branches to `x = 0`, and GCC moves the assignment above the test. The product itself leaves no
  trace: induction variable optimisation turns it into the running sum. (Attempt 8 got the same bytes there with a second instruction in the
  block. Its blocks were still in the other order, so the reload registers of the last loops were rotated by one.)
- Stack slots at sp+20, sp+24 and sp+28. The slot of `newSafeCells` offers its place to spilled values in order of frequency. The parameter `streams`
  had 79 and the address of `material` 82, so the address came first and kept `streams` out. As one condition the first two tests raise the frequency of the
  block with `streams.push_back`, `streams` gets 106 and comes first, and `material` and `x1` go to the slot of the last loop counter.
- The registers of the last two loops follow from the order in which reload meets the instructions, so from the block order above.

Two local clones are stand-ins, as in `GS3DStuff.cpp`: `resizePositionsToZero` (body written) and `insertSafeCellOverflow` (empty, uncredited).
`SToProcess::in` needs a hint in the iterator's step that this function must not have, so the hint moved to a step of its own.

The rest of this file is the history before the match. The research source it mentions has been removed.

Source: `BatchGridUpdateTexturePool.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. The unit's other 24 functions stay equal at measure.

Status: nonmatching, 6 attempts (limit reached). The source is attempt 6.

| attempt | size | bytes that differ, relocations excluded | change |
|---|---|---|---|
| 1 | 1708 | not recorded | first form |
| 2 | 1688 | not recorded | positive test around the second half, operand orders of the front |
| 3 | 1692 | 1319 (shifted) | `int` loop counters over the vectors |
| 4 | 1708 | 1253 (shifted) | nested tests in the first texture loop |
| 5 | 1716 | 708 (partly shifted) | STLport's `operator+`, boost's `operator unspecified_bool_type` |
| 6 | 1728 | 60 instruction rows in an aligned comparison | `cellIndex(cell)` called from `getMaterials`; `int` counters over the visited bits (r21-d13) |

## Remaining differences of attempt 5

Attempt 5 has the blocks of retail in the same order. Three things differ:

1. In both texture loops `cell.X` and `cell.Y` have each other's register. Retail has
   `cell.Y` in sl and then r9; ours has it in r9 and then fp. The stack slots of three
   values also differ.
2. In the loop over the visited bits, retail tests `size.Width` first and then sets `x` to
   zero and loads the address of the temporary cell (0x2d62d4). Ours does both before the
   test, and the branch is then short instead of long: 4 bytes less.
3. Registers of a few short-lived values near these places.

## What the dumps say

- For 1: the two values tie in IRA (same cost, same conflicts). The tie goes by allocno
  number, which follows the pseudo number and so the order of the local declarations. Each
  level of inlining reverses that order. `getMaterials` gives one level. A second level for
  the index alone would swap the two, for example an inline `cellIndex(cell)` that returns
  `cell.Y * gridSize.Width + cell.X`, called from `getMaterials`. Not compiled.
- For 2: the first RTL if-conversion pass moves `x = 0` above the test because the block
  holds a single cheap instruction. The Thumb limit is less than two instructions. Retail
  probably had a second instruction in that block at that point, one that a later pass
  removed. No source form for it is known.

The sixth attempt used both ideas; see the next section.

## Findings

- The nested `if (texture) { if (!isStreamed()) { if (!streamById[id])` lowers the
  frequency of the push block. `streams` then stays in its stack slot, as in retail.
- `operator+` as `return result += count;` removes the early-return prediction from the
  iterator's negative-offset test (36.6% becomes 27%). This gives retail's block order for
  the visited loop and for everything after it.
- `if (material.second)` through boost's member-pointer conversion has no pointer
  prediction. `safeById` then loses its register to the cell coordinates, as in retail.
- `for (int i = 0; i < loaded.size(); ++i)` gives retail's compare order and index copy.

## Stand-ins still to be verified

- `resizePositionsToZero`: retail's local clone at 0x2d4020 (32 B) of the resize of a
  `vector<position2d<int> >`. The body is written but not compared.
- `insertSafeCellOverflow`: retail's local clone at 0x2cf524 (264 B) of the overflow
  insert of the safe cell vector. Only declared.

## Sources of the facts

Ghidra's decompiler output served as a guide to control flow and call arguments. The
offsets, operand orders, registers and block order come from the retail listing.

## Attempt 6 (r21-d13, 2026-12-24)

- The prediction for point 1 was right. With the extra inline level `cellIndex(cell)`, both texture loops have
  retail's registers for `cell.X`, `cell.Y` and the values near them. Keep this change.
- The `int` counters put a second instruction into the block with `x = 0`, so the first if-conversion leaves the block
  alone and the test of `size.Width` comes first with the long branch, as in retail. This supports the explanation of
  point 2. The type itself is wrong, though: GCC now keeps an `int` and an `unsigned int` copy of `x`, and it
  multiplies `y` by the width in that block. Retail has one register for `x` (r5) and a running
  sum for `y * size.Width` (fp, set to zero before the outer loop and increased by the width).
- So retail's counters give the code of `unsigned int`, and the second instruction in the block must be one that leaves no
  trace later. Its source is still unknown.
- The slots at sp+20, sp+24 and sp+28 still differ: retail keeps the GOT pointer at 20, the offset of `newSafeCells`
  at 24, and the shared slot of `x1` and the address of `material` at 28; ours has 24, 20 and 20.

The best form to continue from is attempt 6 with the two counters back to `unsigned int`. It was not compiled. By the
two results above it should differ from retail only at point 2 and in the stack slots.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/BatchGridUpdateTexturePool.cpp` in today's `tu-batch-grid`: 1716/1720, 682 differing bytes. The unit's own `_Bit_iter::operator+` was kept, because matched functions use it.
