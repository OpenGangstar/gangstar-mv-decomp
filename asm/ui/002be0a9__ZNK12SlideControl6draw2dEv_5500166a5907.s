/* _ZNK12SlideControl6draw2dEv
 * SlideControl::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51573
 * Address: 0x002be0a9  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51573
 * Status: analysis listing
 */

002be0a8 <_ZNK12SlideControl6draw2dEv>:
  2be0a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2be0aa:	68c3      	ldr	r3, [r0, #12]
  2be0ac:	b083      	sub	sp, #12
  2be0ae:	1c04      	adds	r4, r0, #0
  2be0b0:	07da      	lsls	r2, r3, #31
  2be0b2:	d51c      	bpl.n	2be0ee <_ZNK12SlideControl6draw2dEv+0x46>
  2be0b4:	f7fc fc6a 	bl	2ba98c <_ZNK10HudElement8setAlphaEv>
  2be0b8:	2500      	movs	r5, #0
  2be0ba:	6b21      	ldr	r1, [r4, #48]
  2be0bc:	2200      	movs	r2, #0
  2be0be:	6ae0      	ldr	r0, [r4, #44]
  2be0c0:	2300      	movs	r3, #0
  2be0c2:	9500      	str	r5, [sp, #0]
  2be0c4:	f0a6 fb7e 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2be0c8:	2384      	movs	r3, #132
  2be0ca:	6f20      	ldr	r0, [r4, #112]
  2be0cc:	58e6      	ldr	r6, [r4, r3]
  2be0ce:	f7c0 ec62 	blx	27e994 <_stack+0x1fe994>
  2be0d2:	1c07      	adds	r7, r0, #0
  2be0d4:	6f60      	ldr	r0, [r4, #116]
  2be0d6:	f7c0 ec5e 	blx	27e994 <_stack+0x1fe994>
  2be0da:	1c31      	adds	r1, r6, #0
  2be0dc:	1c03      	adds	r3, r0, #0
  2be0de:	1c3a      	adds	r2, r7, #0
  2be0e0:	6ae0      	ldr	r0, [r4, #44]
  2be0e2:	9500      	str	r5, [sp, #0]
  2be0e4:	f0a6 fb6e 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2be0e8:	1c20      	adds	r0, r4, #0
  2be0ea:	f7fc fc0d 	bl	2ba908 <_ZNK10HudElement10resetAlphaEv>
  2be0ee:	b003      	add	sp, #12
  2be0f0:	bdf0      	pop	{r4, r5, r6, r7, pc}
