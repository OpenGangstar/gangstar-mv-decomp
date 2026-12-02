/* _ZNK14WeaponSelector9isVisibleEv
 * WeaponSelector::isVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70402
 * Address: 0x002c01bd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70402
 * Status: analysis listing
 */

002c01bc <_ZNK14WeaponSelector9isVisibleEv>:
  2c01bc:	b510      	push	{r4, lr}
  2c01be:	4b0b      	ldr	r3, [pc, #44]	(2c01ec <_ZNK14WeaponSelector9isVisibleEv+0x30>)
  2c01c0:	68c2      	ldr	r2, [r0, #12]
  2c01c2:	447b      	add	r3, pc
  2c01c4:	07d1      	lsls	r1, r2, #31
  2c01c6:	d401      	bmi.n	2c01cc <_ZNK14WeaponSelector9isVisibleEv+0x10>
  2c01c8:	2000      	movs	r0, #0
  2c01ca:	bd10      	pop	{r4, pc}
  2c01cc:	4a08      	ldr	r2, [pc, #32]	(2c01f0 <_ZNK14WeaponSelector9isVisibleEv+0x34>)
  2c01ce:	589b      	ldr	r3, [r3, r2]
  2c01d0:	6818      	ldr	r0, [r3, #0]
  2c01d2:	f067 fc4f 	bl	327a74 <_ZN6Player18showWeaponSelectorEv>
  2c01d6:	2800      	cmp	r0, #0
  2c01d8:	d0f6      	beq.n	2c01c8 <_ZNK14WeaponSelector9isVisibleEv+0xc>
  2c01da:	f048 fdd5 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2c01de:	f046 fdbb 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2c01e2:	2301      	movs	r3, #1
  2c01e4:	4058      	eors	r0, r3
  2c01e6:	0600      	lsls	r0, r0, #24
  2c01e8:	0e00      	lsrs	r0, r0, #24
  2c01ea:	e7ee      	b.n	2c01ca <_ZNK14WeaponSelector9isVisibleEv+0xe>
  2c01ec:	003b39c2 	.word	0x003b39c2
  2c01f0:	00002844 	.word	0x00002844
