# CCustomBatchGridSceneNode::updateTexturePool (0x2d5f3c, 1720 B)

Source: `BatchGridUpdateTexturePool.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. The unit's other 24 functions stay equal at measure.

Status: nonmatching, 5 attempts (limit 6).

| attempt | size | bytes that differ, relocations excluded | change |
|---|---|---|---|
| 1 | 1708 | not recorded | first form |
| 2 | 1688 | not recorded | positive test around the second half, operand orders of the front |
| 3 | 1692 | 1319 (shifted) | `int` loop counters over the vectors |
| 4 | 1708 | 1253 (shifted) | nested tests in the first texture loop |
| 5 | 1716 | 708 (partly shifted) | STLport's `operator+`, boost's `operator unspecified_bool_type` |

## Remaining differences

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

The sixth attempt is unused. Change 1 alone cannot make the function exact, so use it only
together with an explanation of 2.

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
