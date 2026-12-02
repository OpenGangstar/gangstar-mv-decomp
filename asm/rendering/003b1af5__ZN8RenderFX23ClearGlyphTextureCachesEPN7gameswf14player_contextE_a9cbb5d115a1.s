/* _ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE
 * RenderFX::ClearGlyphTextureCaches(gameswf::player_context*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54298
 * Address: 0x003b1af5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54298
 * Status: analysis listing
 */

003b1af4 <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE>:
  3b1af4:	b510      	push	{r4, lr}
  3b1af6:	4b0c      	ldr	r3, [pc, #48]	(3b1b28 <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE+0x34>)
  3b1af8:	447b      	add	r3, pc
  3b1afa:	1e04      	subs	r4, r0, #0
  3b1afc:	d010      	beq.n	3b1b20 <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE+0x2c>
  3b1afe:	68e3      	ldr	r3, [r4, #12]
  3b1b00:	2b00      	cmp	r3, #0
  3b1b02:	d004      	beq.n	3b1b0e <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE+0x1a>
  3b1b04:	6958      	ldr	r0, [r3, #20]
  3b1b06:	2800      	cmp	r0, #0
  3b1b08:	d001      	beq.n	3b1b0e <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE+0x1a>
  3b1b0a:	f7f1 fd21 	bl	3a3550 <_ZN7gameswf13texture_cache5resetEv>
  3b1b0e:	6923      	ldr	r3, [r4, #16]
  3b1b10:	2b00      	cmp	r3, #0
  3b1b12:	d004      	beq.n	3b1b1e <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE+0x2a>
  3b1b14:	68d8      	ldr	r0, [r3, #12]
  3b1b16:	2800      	cmp	r0, #0
  3b1b18:	d001      	beq.n	3b1b1e <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE+0x2a>
  3b1b1a:	f7f1 fd19 	bl	3a3550 <_ZN7gameswf13texture_cache5resetEv>
  3b1b1e:	bd10      	pop	{r4, pc}
  3b1b20:	4a02      	ldr	r2, [pc, #8]	(3b1b2c <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE+0x38>)
  3b1b22:	589b      	ldr	r3, [r3, r2]
  3b1b24:	681c      	ldr	r4, [r3, #0]
  3b1b26:	e7ea      	b.n	3b1afe <_ZN8RenderFX23ClearGlyphTextureCachesEPN7gameswf14player_contextE+0xa>
  3b1b28:	002c208c 	.word	0x002c208c
  3b1b2c:	000034b0 	.word	0x000034b0
