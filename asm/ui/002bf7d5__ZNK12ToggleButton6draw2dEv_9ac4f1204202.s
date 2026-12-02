/* _ZNK12ToggleButton6draw2dEv
 * ToggleButton::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62996
 * Address: 0x002bf7d5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: ToggleButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62996
 * Status: analysis listing
 */

002bf7d4 <_ZNK12ToggleButton6draw2dEv>:
  2bf7d4:	b500      	push	{lr}
  2bf7d6:	68c3      	ldr	r3, [r0, #12]
  2bf7d8:	b083      	sub	sp, #12
  2bf7da:	07da      	lsls	r2, r3, #31
  2bf7dc:	d50b      	bpl.n	2bf7f6 <_ZNK12ToggleButton6draw2dEv+0x22>
  2bf7de:	2360      	movs	r3, #96
  2bf7e0:	5cc3      	ldrb	r3, [r0, r3]
  2bf7e2:	2b00      	cmp	r3, #0
  2bf7e4:	d109      	bne.n	2bf7fa <_ZNK12ToggleButton6draw2dEv+0x26>
  2bf7e6:	6ac2      	ldr	r2, [r0, #44]
  2bf7e8:	6dc1      	ldr	r1, [r0, #92]
  2bf7ea:	9300      	str	r3, [sp, #0]
  2bf7ec:	1c10      	adds	r0, r2, #0
  2bf7ee:	2300      	movs	r3, #0
  2bf7f0:	2200      	movs	r2, #0
  2bf7f2:	f0a4 ffe7 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2bf7f6:	b003      	add	sp, #12
  2bf7f8:	bd00      	pop	{pc}
  2bf7fa:	f7fb f9b5 	bl	2bab68 <_ZNK10HudElement6draw2dEv>
  2bf7fe:	e7fa      	b.n	2bf7f6 <_ZNK12ToggleButton6draw2dEv+0x22>
