# SCustomBatchCompileCallback::CreateStaticBodies (0x295130, 1472 B), nonmatching

Source and class view: `GS3DStuffCreateStaticBodies.cpp`. Measured inside
`tu-gs3dstuff`, never linked. 6 attempts,
which is the limit.

| Attempt | Size | non_reloc_diff | Change |
|---|---|---|---|
| 1 | 1512 | 995 | constant bounds (`i < 4`, `i & 3`), `rotateVect(T*)`, temporary vector for the circle |
| 2 | 1456 | 750 | loops bounded by the vertex count, `rotateVect(vector3d&)`, stream pointer, member-wise `operator=`, named `rim` |
| 3 | 1456 | 750 | if chain in place of the switch: same bytes as attempt 2 |
| 4 | 1456 | 673 | `IMeshBuffer::getVertexCount()` and a named `swapped` flag |
| 5 | 1472 | 687 | unsigned count with signed loop indices: loop exits turn into `cmp #4; bne` |
| 6 | 1440 | 704 | attempt 4 with the circle test as a named pointer (kept) |

What attempts 4 and 6 settle:
- the block order agrees, including the swapped loop out of line at the end;
- the loop exits are `cmp i, #3; bls`, which needs the bound to be the signed
  count compared as unsigned. A constant bound gives `cmp #4; bne`, because the
  canonical induction variable then replaces the exit test;
- the source order and the stack slots of the named objects agree.

The remaining difference is register allocation, and it follows from the block
frequency GCC gives the polygon arm. In attempt 4 the `||` holds calls, so the
front end stores it in a temporary flag and the arm gets half of the frequency.
The address of `turn` then takes r11 for the whole function, `data` is spilled
and the frame is 0x10c. Attempt 6 predicts the pointer as nonnull, so the arm
is colder: `data` gets r11, the address of `turn` is spilled to sp + 0x18 and
the frame is 0x104, all as in retail, and the first difference moves from 0xc
to 0x5a. That is slightly too cold, since the address of `corner` (r10 in
retail) is spilled as well. A form whose polygon arm has a frequency between
the two should settle most of the rest. The frequencies are in the
`-fdump-tree-optimized-blocks` dump, the priorities in `-fdump-rtl-ira-details`.
Other differences: retail has `body` in r7 and 0.0f in r5; ours swaps them.

Selecting the function also needs a local clone at 0x2914c4 (28 B, the
`std::vector<b2Body*>` constructor, written here as `constructEmptyBodyVector`)
and a string pool that extends past 0x5b8508 ("Circle", "circle").

Free recheck 2026-12-25 (not counted), `SCustomBatchCompileCallback::CreateStaticBodies` (0x295130): `GS3DStuffCreateStaticBodies.cpp` in today's `tu-gs3dstuff`: 1408/1472, 868 differing bytes.
