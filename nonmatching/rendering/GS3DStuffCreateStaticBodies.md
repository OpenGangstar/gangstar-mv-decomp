# SCustomBatchCompileCallback::CreateStaticBodies (0x295130, 1472 B), nonmatching

Source and class view: `GS3DStuffCreateStaticBodies.cpp`. Measured inside
`tu-gs3dstuff`, never linked. 5 attempts, so 1 is left under the limit of 6.

| Attempt | Size | non_reloc_diff | Change |
|---|---|---|---|
| 1 | 1512 | 995 | constant bounds (`i < 4`, `i & 3`), `rotateVect(T*)`, temporary vector for the circle |
| 2 | 1456 | 750 | loops bounded by the vertex count, `rotateVect(vector3d&)`, stream pointer, member-wise `operator=`, named `rim` |
| 3 | 1456 | 750 | if chain in place of the switch: same bytes as attempt 2 |
| 4 | 1456 | 673 | `IMeshBuffer::getVertexCount()` and a named `swapped` flag (kept) |
| 5 | 1472 | 687 | unsigned count with signed loop indices: loop exits turn into `cmp #4; bne` |

What attempt 4 settles:
- the block order agrees, including the swapped loop out of line at the end;
- the loop exits are `cmp i, #3; bls`, which needs the bound to be the signed
  count compared as unsigned. A constant bound gives `cmp #4; bne`, because the
  canonical induction variable then replaces the exit test;
- the stack slots agree up to a constant shift of 8 bytes in the frame.

The remaining difference is register allocation around r11. Ours keeps the
address of `turn` (also the end address of `corners`, and `rim` in the circle
arm) in r11 for the whole function. Retail spills that address to sp + 0x18 and
uses r11 for `data`, then the source-file string offset, then the first loop's
index, then the constant 3 of `i % count` in both later loops. That accounts
for our two extra spill slots (frame 0x10c, retail 0x104), for the constant 3
being reloaded in each iteration, and for most of the other register changes.
In the IRA dump the address is register 503, allocno a22, and gets r11 just
before the first allocnos are spilled. A form that lowers its priority should
settle most of the function.

Selecting the function also needs a local clone at 0x2914c4 (28 B, the
`std::vector<b2Body*>` constructor, written here as `constructEmptyBodyVector`)
and a string pool that extends past 0x5b8508 ("Circle", "circle").
