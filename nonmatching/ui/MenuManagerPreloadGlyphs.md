# MenuManager::preloadGlyphs (nonmatching, scheduling only)

- Symbol: `_ZN11MenuManager13preloadGlyphsEb`, 0x35615c (Thumb 0x35615d), 448 bytes. The function has a stack protector, so it needs the `widgets-dialog-on-event` flags.
- Source: `MenuManagerPreloadGlyphs.cpp`. Size matches (448). Only 14 non-relocation bytes differ, from a 5-instruction scheduling difference before the second `setMenuFXText(const char*, const char*, bool, bool)` call.
  - Retail order: `mov r1,fp; mov r3,r8; mov r2,fp; strb r1,[r7,r3]; mov r0,sl; str r2,[sp]; ldr r1,[r4,#8]; adds r2,r7; movs r3,#0`.
  - Ours: `mov r1,fp; mov r3,r8; strb r1,[r7,r3]; mov r2,fp; ldr r1,[r4,#8]; mov r0,sl; str r2,[sp]; movs r3,#0; adds r2,r7`.
- Needed for the near match:
  - enums `eText` and `glf::ios::openflag` with a large enumerator, so 0x801 and the loop index are not truncated
  - an inline `size()` accessor for the character-array loop bound (BRIEF compare-order recipe)
  - an int-index loop over `s_GlypOptimizerData` (a pointer loop gives a different register allocation)
- Variants tried (10): found declared inside, outside or first; path/contents order swapped; arrays at the top; found set before sprintf; index loop; direct `s_GlypOptimizerData[index].field`; `'\0'`; pointer arithmetic for the terminator.
- Next hypothesis: the file-read block was an inline helper returning the buffer, which would change insn order before sched2. Alternatively setMenuFXText's 4th parameter has another type, or the 4th argument is a named local.

Copied from worker legacy-b on 2026-12-25; the source file is unchanged. See `MenuManagerPreloadGlyphsAnalysis.md` for
the cause of the difference. The hypotheses above are superseded.
