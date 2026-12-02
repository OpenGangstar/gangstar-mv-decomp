/* _ZNK11AnalogStick6draw2dEv
 * AnalogStick::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49383
 * Address: 0x002b8585  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49383
 * Status: analysis listing
 */

002b8584 <_ZNK11AnalogStick6draw2dEv>:
  2b8584:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b8586:	68c3      	ldr	r3, [r0, #12]
  2b8588:	b083      	sub	sp, #12
  2b858a:	1c04      	adds	r4, r0, #0
  2b858c:	07da      	lsls	r2, r3, #31
  2b858e:	d51c      	bpl.n	2b85ca <_ZNK11AnalogStick6draw2dEv+0x46>
  2b8590:	f002 f9fc 	bl	2ba98c <_ZNK10HudElement8setAlphaEv>
  2b8594:	2500      	movs	r5, #0
  2b8596:	6b21      	ldr	r1, [r4, #48]
  2b8598:	2200      	movs	r2, #0
  2b859a:	6ae0      	ldr	r0, [r4, #44]
  2b859c:	2300      	movs	r3, #0
  2b859e:	9500      	str	r5, [sp, #0]
  2b85a0:	f0ac f910 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2b85a4:	2388      	movs	r3, #136
  2b85a6:	6ee0      	ldr	r0, [r4, #108]
  2b85a8:	58e6      	ldr	r6, [r4, r3]
  2b85aa:	f7c6 e9f4 	blx	27e994 <_stack+0x1fe994>
  2b85ae:	1c07      	adds	r7, r0, #0
  2b85b0:	6f20      	ldr	r0, [r4, #112]
  2b85b2:	f7c6 e9f0 	blx	27e994 <_stack+0x1fe994>
  2b85b6:	1c31      	adds	r1, r6, #0
  2b85b8:	1c03      	adds	r3, r0, #0
  2b85ba:	1c3a      	adds	r2, r7, #0
  2b85bc:	6ae0      	ldr	r0, [r4, #44]
  2b85be:	9500      	str	r5, [sp, #0]
  2b85c0:	f0ac f900 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2b85c4:	1c20      	adds	r0, r4, #0
  2b85c6:	f002 f99f 	bl	2ba908 <_ZNK10HudElement10resetAlphaEv>
  2b85ca:	b003      	add	sp, #12
  2b85cc:	bdf0      	pop	{r4, r5, r6, r7, pc}
