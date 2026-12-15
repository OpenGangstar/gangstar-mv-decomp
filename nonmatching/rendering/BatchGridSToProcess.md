# CCustomBatchGridSceneNode::SToProcess::in (0x2d3dad, 152 B)

Source: `BatchGridSToProcess.cpp` (same file also holds the EXACT
SToDelete::in, unit `batch-grid-visit-sets`).

Status: nonmatching. Compiled size 154 vs retail 152.

Everything matches except basic-block placement of the inlined
`_Bit_iterator::_M_advance` negative-offset fixup (`n += 32; --p`):

- retail: `subs r2,r2,r1; bpl skip; adds r2,#32; subs r3,#4; skip:` (fixup
  falls through, p in r3, n in r2)
- ours: `bmi fixup` with the fixup block moved after the function tail
  (`adds r3,#32; subs r2,#4; b back`), p in r2, n in r3.

Tried: if/else in both orders, single-armed `if (n < 0)`, unsigned
`_M_offset`, `operator+` via `_M_advance`. None changed codegen.
`-fno-reorder-blocks` produces the retail fixup layout for that block but
still misses on size alone in its own unit, and breaks SToDelete; not kept.
Likely a branch-probability difference in retail's inline source.
