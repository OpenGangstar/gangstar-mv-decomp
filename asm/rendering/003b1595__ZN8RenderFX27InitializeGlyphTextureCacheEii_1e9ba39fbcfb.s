/* _ZN8RenderFX27InitializeGlyphTextureCacheEii
 * RenderFX::InitializeGlyphTextureCache(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66053
 * Address: 0x003b1595  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66053
 * Status: analysis listing
 */

003b1594 <_ZN8RenderFX27InitializeGlyphTextureCacheEii>:
  3b1594:	b510      	push	{r4, lr}
  3b1596:	4b03      	ldr	r3, [pc, #12]	(3b15a4 <_ZN8RenderFX27InitializeGlyphTextureCacheEii+0x10>)
  3b1598:	4803      	ldr	r0, [pc, #12]	(3b15a8 <_ZN8RenderFX27InitializeGlyphTextureCacheEii+0x14>)
  3b159a:	447b      	add	r3, pc
  3b159c:	1818      	adds	r0, r3, r0
  3b159e:	f7ce fa41 	bl	37fa24 <_ZN7gameswf7log_msgEPKcz>
  3b15a2:	bd10      	pop	{r4, pc}
  3b15a4:	002c25ea 	.word	0x002c25ea
  3b15a8:	fff54408 	.word	0xfff54408
