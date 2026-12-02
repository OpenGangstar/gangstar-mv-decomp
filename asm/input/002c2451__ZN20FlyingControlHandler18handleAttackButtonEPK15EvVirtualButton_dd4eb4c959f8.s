/* _ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49432
 * Address: 0x002c2451  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49432
 * Status: analysis listing
 */

002c2450 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  2c2450:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c2452:	4c24      	ldr	r4, [pc, #144]	(2c24e4 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x94>)
  2c2454:	688b      	ldr	r3, [r1, #8]
  2c2456:	447c      	add	r4, pc
  2c2458:	2b01      	cmp	r3, #1
  2c245a:	d01c      	beq.n	2c2496 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x46>
  2c245c:	2b00      	cmp	r3, #0
  2c245e:	dd01      	ble.n	2c2464 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x14>
  2c2460:	2b03      	cmp	r3, #3
  2c2462:	dd17      	ble.n	2c2494 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x44>
  2c2464:	4d20      	ldr	r5, [pc, #128]	(2c24e8 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x98>)
  2c2466:	5966      	ldr	r6, [r4, r5]
  2c2468:	6830      	ldr	r0, [r6, #0]
  2c246a:	6803      	ldr	r3, [r0, #0]
  2c246c:	6c9b      	ldr	r3, [r3, #72]
  2c246e:	4798      	blx	r3
  2c2470:	f003 f8be 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  2c2474:	2800      	cmp	r0, #0
  2c2476:	d010      	beq.n	2c249a <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x4a>
  2c2478:	5963      	ldr	r3, [r4, r5]
  2c247a:	6818      	ldr	r0, [r3, #0]
  2c247c:	6803      	ldr	r3, [r0, #0]
  2c247e:	6c9b      	ldr	r3, [r3, #72]
  2c2480:	4798      	blx	r3
  2c2482:	2201      	movs	r2, #1
  2c2484:	23a3      	movs	r3, #163
  2c2486:	54c2      	strb	r2, [r0, r3]
  2c2488:	5963      	ldr	r3, [r4, r5]
  2c248a:	2100      	movs	r1, #0
  2c248c:	6818      	ldr	r0, [r3, #0]
  2c248e:	3004      	adds	r0, #4
  2c2490:	f055 fda6 	bl	317fe0 <_ZN9Character9useWeaponEb>
  2c2494:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c2496:	4d14      	ldr	r5, [pc, #80]	(2c24e8 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x98>)
  2c2498:	e7f6      	b.n	2c2488 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x38>
  2c249a:	6830      	ldr	r0, [r6, #0]
  2c249c:	6803      	ldr	r3, [r0, #0]
  2c249e:	6c9b      	ldr	r3, [r3, #72]
  2c24a0:	4798      	blx	r3
  2c24a2:	f003 f847 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c24a6:	2800      	cmp	r0, #0
  2c24a8:	dce6      	bgt.n	2c2478 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x28>
  2c24aa:	6830      	ldr	r0, [r6, #0]
  2c24ac:	6803      	ldr	r3, [r0, #0]
  2c24ae:	6c9b      	ldr	r3, [r3, #72]
  2c24b0:	4798      	blx	r3
  2c24b2:	1c07      	adds	r7, r0, #0
  2c24b4:	6830      	ldr	r0, [r6, #0]
  2c24b6:	2390      	movs	r3, #144
  2c24b8:	6802      	ldr	r2, [r0, #0]
  2c24ba:	58d3      	ldr	r3, [r2, r3]
  2c24bc:	4798      	blx	r3
  2c24be:	1c01      	adds	r1, r0, #0
  2c24c0:	1c38      	adds	r0, r7, #0
  2c24c2:	f003 fabf 	bl	2c5a44 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  2c24c6:	2800      	cmp	r0, #0
  2c24c8:	d1d6      	bne.n	2c2478 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x28>
  2c24ca:	6830      	ldr	r0, [r6, #0]
  2c24cc:	6803      	ldr	r3, [r0, #0]
  2c24ce:	6c9b      	ldr	r3, [r3, #72]
  2c24d0:	4798      	blx	r3
  2c24d2:	6833      	ldr	r3, [r6, #0]
  2c24d4:	1d19      	adds	r1, r3, #4
  2c24d6:	1e5a      	subs	r2, r3, #1
  2c24d8:	4193      	sbcs	r3, r2
  2c24da:	425b      	negs	r3, r3
  2c24dc:	4019      	ands	r1, r3
  2c24de:	f004 fc4f 	bl	2c6d80 <_ZN6Weapon12playDrySoundEP9Character>
  2c24e2:	e7d1      	b.n	2c2488 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x38>
  2c24e4:	003b172e 	.word	0x003b172e
  2c24e8:	00002844 	.word	0x00002844
