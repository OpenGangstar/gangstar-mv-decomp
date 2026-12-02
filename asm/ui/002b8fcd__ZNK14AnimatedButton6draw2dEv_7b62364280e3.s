/* _ZNK14AnimatedButton6draw2dEv
 * AnimatedButton::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65084
 * Address: 0x002b8fcd  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65084
 * Status: analysis listing
 */

002b8fcc <_ZNK14AnimatedButton6draw2dEv>:
  2b8fcc:	b510      	push	{r4, lr}
  2b8fce:	6803      	ldr	r3, [r0, #0]
  2b8fd0:	1c04      	adds	r4, r0, #0
  2b8fd2:	695b      	ldr	r3, [r3, #20]
  2b8fd4:	4798      	blx	r3
  2b8fd6:	2800      	cmp	r0, #0
  2b8fd8:	d008      	beq.n	2b8fec <_ZNK14AnimatedButton6draw2dEv+0x20>
  2b8fda:	1c20      	adds	r0, r4, #0
  2b8fdc:	f001 fcd6 	bl	2ba98c <_ZNK10HudElement8setAlphaEv>
  2b8fe0:	6de0      	ldr	r0, [r4, #92]
  2b8fe2:	f0aa f90d 	bl	363200 <_ZN10AnimObject4DrawEv>
  2b8fe6:	1c20      	adds	r0, r4, #0
  2b8fe8:	f001 fc8e 	bl	2ba908 <_ZNK10HudElement10resetAlphaEv>
  2b8fec:	bd10      	pop	{r4, pc}
