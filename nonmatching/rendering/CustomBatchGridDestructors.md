# CCustomBatchGridSceneNode destructor family, nonmatching

Source: `CustomBatchGridDestructors.cpp`. This would be a GOT unit
(`miami_got_generic_v1`, extra flag `-finline-limit=200`). D2 is not in
retail, so it would go in `discarded_definitions`.

| Symbol | Address | Size | Local opcode diff |
|---|---|---|---|
| `_ZN25CCustomBatchGridSceneNodeD1Ev` | 0x2d50b5 | 312 B | 134 against 134 lines; 4-line diff |
| `_ZN25CCustomBatchGridSceneNodeD0Ev` | 0x2d520d | 18 B | identical, except our trailing nop padding |
| `_ZTv0_n24_N25CCustomBatchGridSceneNodeD1Ev` | 0x2d51ed | 16 B | identical |
| `_ZTv0_n12_N25CCustomBatchGridSceneNodeD1Ev` | 0x2d51fd | 16 B | identical |
| `_ZTv0_n24_N25CCustomBatchGridSceneNodeD0Ev` | 0x2d5221 | 16 B | identical |
| `_ZTv0_n12_N25CCustomBatchGridSceneNodeD0Ev` | 0x2d5231 | 16 B | identical |

The harness was not run. D0 calls D1, so none of the family can be credited
until D1 matches.

The remaining D1 difference is in the `delete[] cells` loop of the inline
grid-base destructor. In both places where the loop compares, retail
emits `cmp r4, r3` (end pointer against the reloaded `cells`), and our
build emits `cmp r3, r4`. Everything else is identical, including
register allocation, GOT slots and the vtable/VTT offsets.

`-finline-limit` changes how the destructors inline:
- with the default limit, D0 inlines D1;
- at 50 to 150, D1 stops inlining the grid-base destructor;
- at 200 and 300, both D0 and D1 have the same shape as retail.

Variants that did not change the operand order:
- an explicit `if (cells)` / `!= 0` before `delete[]`;
- a templated grid base;
- a templated cell type;
- a nested buffer member with its own destructor;
- an `unsigned char*` buffer;
- copying `cells` into a local first (worse: the reload goes away).

## Round 13: compare-order accessor recipe (no change)
The D1 compare order (`cmp r3, r4` against retail's `cmp r4, r3`) is in
the cell-array destroy loop of `delete[] cells`. That loop is
compiler-generated, so I wrote it out by hand: EABI 8-byte cookie, count
at -4, then `operator delete[](cells - 8)`. All of these still give the
same 4-line diff:
- the loop bound read through an inline `getCells()` accessor;
- the comparison operands written in reverse;
- an inline destroy-and-step helper;
- the initial load moved into the accessor.

A do-while with a reloaded bound is worse (34 lines). The hand-written
variants are kept only in build scratch; the committed source keeps
`delete[] cells`.

## D1 as an open extra (got-tools v3.7.17): refused

The saved source was compiled unchanged as a temporary replacement of `tu-batch-grid`. D1 has its
retail size (312 bytes), but GCC puts it in one COMDAT section with its two thunks. The refusals:

- D0 and its two thunks selected, D1 an open extra, the D1 thunks plain extras:
  "_ZN25CCustomBatchGridSceneNodeD1Ev: an open extra must be a function alone in its section,
  compiled at its retail size".
- The same without the `open_extras` entry: "extra-only bindings are allowed only on legacy units,
  not in miami_tu_v1: ..." with eleven names (GlitchFree, operator delete[], the CBatchSceneNode D2, the
  STLport deallocator, the four vector destructors, the vtable, the VTT and the IViewCallback vtable).
- The D1 thunks selected as well: "_ZTv0_n24_N25CCustomBatchGridSceneNodeD1Ev: expected its own
  function section (selected symbols must tile their section from offset 0)".

Needed for D0 and its thunks (50 bytes): `check_open_extras` would have to accept an open extra that is a
member of a shared code section, with the other members plain extras of retail size, as
`check_shared_code_group` already proves. The two D1 thunks (32 bytes) would also need a
selection that shares its section with an unselected function. The later checks were not reached.

The extra flag is no obstacle: the committed `tu-batch-grid` with `-finline-limit=200` still gives 25 of
25 EXACT and exit code 0.
