# MenuManager::preloadGlyphs (0x35615c, 448 B): analysis of the saved form

The saved form and its note are `MenuManagerPreloadGlyphs.cpp` and `.md` on the branch of worker legacy-b; they are
not on this branch. The form was recompiled unchanged and no new form was compiled. 14 bytes differ, all in the
order of the instructions at +0x146 to +0x152, before the second `setMenuFXText` call:

```text
retail: mov r2,fp; strb r1,[r7,r3]; mov r0,sl; str r2,[sp]; ldr r1,[r4,#8]; adds r2,r7,#0; movs r3,#0
ours:   strb r1,[r7,r3]; mov r2,fp; ldr r1,[r4,#8]; mov r0,sl; str r2,[sp]; movs r3,#0; adds r2,r7,#0
```

In the sched2 table the terminator store and `mov r2,fp` tie at priority 34, and the store wins with three listed
dependents against two. The field load, the stack argument and the r0 copy tie at 33. Retail needs
`mov r2,fp` before the store, and the stack argument before the field load.

A different return type of `setMenuFXText` does not explain this: it only removes a dependent of the r0 copy. A
dependence of the field load on the stack argument was also considered, but it would raise the stack argument above
the r0 copy, which contradicts retail. No single change was found that covers all five instructions, so there is no
proposal.

Free recheck 2026-12-25 (not counted), `MenuManager::preloadGlyphs` (0x35615c): `MenuManagerPreloadGlyphs.cpp` of worker legacy-b in today's `tu-menu-manager`: 448/448, 14 differing bytes.

## Round 28 (2026-12-25): cause found, proposal written, not compiled

The saved source and note are now in this folder. The saved form was rebuilt unchanged in `tu-menu-manager` with dumps:
448/448, the same 14 bytes. No changed form was compiled. Attempts so far: at least 10 (all by legacy-b).

The analysis above missed that `s_GlypOptimizerData` is const: retail keeps it in `.data.rel.ro` (0x63d358). The saved
form declares it non-const, so GCC makes the field load depend on the terminator store, and the stack argument depend on
the field load. A load from a const array has no dependence on stores. Without these two edges the terminator store
drops from priority 34 to 33, and the scheduler's rules give retail's order for all nine instructions.

Proposed change: `static const GlyphOptimizerEntry s_GlypOptimizerData[14];`, body unchanged. This is a prediction from
the dumps and still has to be compiled.
