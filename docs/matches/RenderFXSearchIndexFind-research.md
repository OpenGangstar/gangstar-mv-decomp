# RenderFX::SearchIndex::Find research

Update 2026-12-25 (round 29, r29-w3): matched, 304 of 304 bytes, in `src/game/rendering/menufx.cpp` (unit `tu-menufx`).
Six attempts in total, one in this round.

The step `part += length + 1` stands before the test of the remaining path. When the branches are estimated, that test then
leads straight to the loop header, so GCC does not treat it as a loop exit with 4.5%. The early return heuristic gives 14%,
the inner loop falls from 10000 against 4712 outside to 7036 against 10000 outside, and the values used outside the loops are
coloured first, as in retail. The sink pass moves the step behind the test again, so the code is in retail's order.

Inactive source for `_ZN8RenderFX11SearchIndex4FindEPKc` (0x3b314d, 304
bytes). GOT mode `miami_got_generic_v1`, using the RECIPE.md flags plus
`-fstack-protector` and `-fsigned-char`. No credit. Adapted from WCH menufx.cpp.

## Retail facts
- Frame: 180 bytes. `component[128]` is at sp+24, the key tu_string at
  sp+152, and the guard at sp+172.
- `name + strlen(name)` is kept at sp+4 and used as the component end when
  strchr fails. WCH uses `part + nameLength` here.
- The hash table entry stride is 32 and `second` is at table+36+32*index.
  Entry is 260 bytes: the character, then `path[256]`.
- `*remainingPath` is loaded with `ldrsb`, so char is signed (`-fsigned-char`).
- Retail keeps the GOT offset in fp, the name in r6/r9, the tu_string address
  in r5/r8 and the GOT base in r4/sl.

- The bytes at sp+0 to sp+3 are not used, here and in retail.

## Attempts (5 of 6)
1. WCH form: 296 bytes, non_reloc_diff 234.
2. `__builtin_expect` on index<0 and on suffix: 292.
3. `-fsigned-char` plus the `m_table + 1` entry form: 292, non_reloc_diff 223.
4. Expect hints on index and suffix removed, the one on match kept: 296.
5. An inlined `hash::get(key, &value)` and no hint at all (this file): 296.
   The block layout, frame size, calls and loop shapes are those of retail,
   including the copy of the first `strchr` before the inner loop.

## Why form 5 fixes the layout
- The hint on match gave the outer loop step a frequency of 4 in 10000, so
  GCC moved it out of line. Retail keeps it in line.
- With `if (index < 0) return 0;` the null return heuristic (90%) works
  against the edge into the loop, so `index < 0` gets 77% and the return
  block follows the test. In the inlined `get` the test on the index only has
  the sign heuristic (73% for `index >= 0`), as the null return heuristic
  applies to the test of its result. Jump threading then joins the two.

## What remains
Only register allocation. Outside the loops retail has the GOT base in r4,
the key address in r5, the name in r6, `this` and then the array in r7, and
the guard offset in fp. At the loop entry it copies them to sl, r8 and r9 and
spills the array at sp+20. GCC here gives r4, r5 and r8 to the values of the
inner loop first (IRA pops their allocnos first), so the name goes to fp, the
key to sl, the array to r9, and the guard offset is spilled at sp+4.
Retail's order suggests that the code outside the loops has a higher
frequency relative to the inner loop than the 4712 to 10000 here. No source
form for that was found; one attempt is left.

Worker r13-regs read the dumps of form 5 again (nothing new compiled, still 5 of 6). GCC colours the whole
function first and then each loop. In the first step our order is part (r4), length (r5), component (r6),
key address (r7), remaining path (r8), so the three inner-loop values take the registers that retail gives
to the GOT base, the key and the name. Retail's copies at the loop entry (`mov sl, r4`, `mov r8, r5`,
`mov r9, r6`) show that there the values used outside the loops were coloured first. The function runs at 4712 and
the inner loop at 10000 because each of its two exits is predicted at 4.5%. The outer loop's test is
predicted at 95.5%. All of these come from the loop exit heuristic, which overrides the pointer and null return
heuristics, so changing the conditions inside the loop does not change them. No form was found that lowers
the loop's weight and keeps retail's blocks, so the last attempt is unused.

Worker r19-less read the listing, the saved form and the West Coast Hustle counterpart (0x3eed69, the base of form 1)
again, recompiled form 5 unchanged and compiled nothing new. An inner loop in an inline helper that only the late
inliner takes keeps its own branch estimates. The code outside would then run at about 8800 to 9550 against 10000,
which could give retail's colouring. But the block after the name's end (`end = nameEnd`) would then be capped at
10000 and block reordering would place it in line. Retail has it out of line, which needs less than 4250. So this
form is ruled out by calculation. Still 5 of 6.

Free recheck 2026-12-25 (not counted): RenderFXSearchIndexFind.cpp in today's tu-menufx: 292/304, 197 differing bytes. The unit is built without `-fsigned-char`, which this form uses.
