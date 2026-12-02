/* _ZN3Map5cleanEv
 * Map::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58604
 * Address: 0x002bad0d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58604
 * Status: analysis listing
 */

002bad0c <_ZN3Map5cleanEv>:
  2bad0c:	b510      	push	{r4, lr}
  2bad0e:	6803      	ldr	r3, [r0, #0]
  2bad10:	1c04      	adds	r4, r0, #0
  2bad12:	2b00      	cmp	r3, #0
  2bad14:	d019      	beq.n	2bad4a <_ZN3Map5cleanEv+0x3e>
  2bad16:	f7c7 fb77 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bad1a:	2800      	cmp	r0, #0
  2bad1c:	d00e      	beq.n	2bad3c <_ZN3Map5cleanEv+0x30>
  2bad1e:	4b0b      	ldr	r3, [pc, #44]	(2bad4c <_ZN3Map5cleanEv+0x40>)
  2bad20:	4a0b      	ldr	r2, [pc, #44]	(2bad50 <_ZN3Map5cleanEv+0x44>)
  2bad22:	58c3      	ldr	r3, [r0, r3]
  2bad24:	4293      	cmp	r3, r2
  2bad26:	d009      	beq.n	2bad3c <_ZN3Map5cleanEv+0x30>
  2bad28:	2b00      	cmp	r3, #0
  2bad2a:	d007      	beq.n	2bad3c <_ZN3Map5cleanEv+0x30>
  2bad2c:	691b      	ldr	r3, [r3, #16]
  2bad2e:	2b00      	cmp	r3, #0
  2bad30:	d004      	beq.n	2bad3c <_ZN3Map5cleanEv+0x30>
  2bad32:	22e0      	movs	r2, #224
  2bad34:	5898      	ldr	r0, [r3, r2]
  2bad36:	1c21      	adds	r1, r4, #0
  2bad38:	f7ff ffd8 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  2bad3c:	6820      	ldr	r0, [r4, #0]
  2bad3e:	2300      	movs	r3, #0
  2bad40:	6023      	str	r3, [r4, #0]
  2bad42:	2800      	cmp	r0, #0
  2bad44:	d001      	beq.n	2bad4a <_ZN3Map5cleanEv+0x3e>
  2bad46:	f7c7 f9d1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2bad4a:	bd10      	pop	{r4, pc}
  2bad4c:	000179bc 	.word	0x000179bc
  2bad50:	feeefeee 	.word	0xfeeefeee
