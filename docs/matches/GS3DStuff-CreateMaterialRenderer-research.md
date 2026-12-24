# GS3DStuff::CreateMaterialRenderer (0x2976ec, 856 B): research record

## Update 2026-12-25: matched (round 29, 5 attempts this visit, 11 in total)

Each step was read from the block frequencies of the form before.

1. The vertex flags are one store of a conditional value: `flags = (17..20 || 25 || 22) ? 4 : 20`. With three stores the later
   `|= 0x1000` had to load the flags again, and the test of type 25 did not move out of line.
2. `type == 25` is written directly in every condition. GCC keeps the value of the first comparison and tests that; a named
   `const bool` gives the later branches 50 percent and changes the block order.
3. `addParameter` is expanded before the branch estimates are made (`always_inline`). Otherwise the release of its string gets the
   early-return estimate (39 percent) and stays in line; retail has it at the end, which needs 29 percent.
4. `id` is a 32-bit variable. The two later assignments then each keep their own move, and the allocator gives r6 to the id and r7 to
   the manager.

Declaration order: the unit now has more declarations, and `GS3DStuff::TestSegment` depends on their number (the order of two
initial moves follows the declaration numbers). With two to ten fewer than now it differs, with up to 40 more it is exact. If TestSegment changes
after an edit elsewhere, this is the cause.

# Earlier notes (the source files and patches they name were removed)

Source: `GS3DStuffCreateMaterialRenderer.cpp`, with the class view in
`GS3DStuffOpenBodiesView.cpp`. Measured inside `tu-gs3dstuff`. 6 attempts, so
the limit is reached.

The kept form is attempt 4: 856 B against 856 B, 384 of 384 instructions,
non_reloc_diff 566 (similarity 0.862). Two differences remain:
- r6 / r7 are swapped throughout: retail holds the renderer id and the state
  addresses in r6 and the manager in r7;
- retail tests types 17 to 20 inline and places the test of the stored
  `type == 25` value, the type 22 store and the 0x14 store out of line at
  0x236. In our form ifcombine merges the first two tests.

| Attempt | Size | non_reloc_diff | Form |
| --- | --- | --- | --- |
| 2 | 848 | 580 | |
| 3 | 828 | 577 | default flag store missing by mistake |
| 4 | 856 | 566 | `type == 25` in every condition; kept |
| 5 | 848 | 579 | `const bool isType25` everywhere: 25 out of line as in retail, types 18 and 20 inline |
| 6 | 832 | 597 | `isType25` in a separate `else if` only: the constant is folded back and the value is no longer stored |

Lead: keep `const bool isType25` in the first condition and in one later
condition (so that it is not folded back), with `type == 25` in the state chain.

Attempts missing from the tables have no recorded size.

Free recheck 2026-12-25 (not counted), `GS3DStuff::CreateMaterialRenderer` (0x2976ec): `GS3DStuffCreateMaterialRenderer.cpp` in today's `tu-gs3dstuff`: 852/856, 462 differing bytes.
