/* _ZNK14WeaponSelector6draw2dEv
 * WeaponSelector::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71834
 * Address: 0x002c06dd  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71834
 * Status: analysis listing
 */

002c06dc <_ZNK14WeaponSelector6draw2dEv>:
  2c06dc:	b570      	push	{r4, r5, r6, lr}
  2c06de:	6803      	ldr	r3, [r0, #0]
  2c06e0:	4c12      	ldr	r4, [pc, #72]	(2c072c <_ZNK14WeaponSelector6draw2dEv+0x50>)
  2c06e2:	1c05      	adds	r5, r0, #0
  2c06e4:	695b      	ldr	r3, [r3, #20]
  2c06e6:	447c      	add	r4, pc
  2c06e8:	4798      	blx	r3
  2c06ea:	2800      	cmp	r0, #0
  2c06ec:	d100      	bne.n	2c06f0 <_ZNK14WeaponSelector6draw2dEv+0x14>
  2c06ee:	bd70      	pop	{r4, r5, r6, pc}
  2c06f0:	4b0f      	ldr	r3, [pc, #60]	(2c0730 <_ZNK14WeaponSelector6draw2dEv+0x54>)
  2c06f2:	58e3      	ldr	r3, [r4, r3]
  2c06f4:	6818      	ldr	r0, [r3, #0]
  2c06f6:	f067 f9bd 	bl	327a74 <_ZN6Player18showWeaponSelectorEv>
  2c06fa:	2800      	cmp	r0, #0
  2c06fc:	d0f7      	beq.n	2c06ee <_ZNK14WeaponSelector6draw2dEv+0x12>
  2c06fe:	f048 fb43 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c0702:	f046 fb29 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2c0706:	2800      	cmp	r0, #0
  2c0708:	d1f1      	bne.n	2c06ee <_ZNK14WeaponSelector6draw2dEv+0x12>
  2c070a:	1c28      	adds	r0, r5, #0
  2c070c:	f7fa f93e 	bl	2ba98c <_ZNK10HudElement8setAlphaEv>
  2c0710:	6de8      	ldr	r0, [r5, #92]
  2c0712:	f0a2 fd75 	bl	363200 <_ZN10AnimObject4DrawEv>
  2c0716:	6e68      	ldr	r0, [r5, #100]
  2c0718:	f0a2 fd72 	bl	363200 <_ZN10AnimObject4DrawEv>
  2c071c:	1c28      	adds	r0, r5, #0
  2c071e:	f7ff ff5d 	bl	2c05dc <_ZNK14WeaponSelector8drawAmmoEv>
  2c0722:	1c28      	adds	r0, r5, #0
  2c0724:	f7fa f8f0 	bl	2ba908 <_ZNK10HudElement10resetAlphaEv>
  2c0728:	e7e1      	b.n	2c06ee <_ZNK14WeaponSelector6draw2dEv+0x12>
  2c072a:	46c0      	nop			(mov r8, r8)
  2c072c:	003b349e 	.word	0x003b349e
  2c0730:	00002844 	.word	0x00002844
