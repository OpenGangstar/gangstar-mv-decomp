/* _ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63895
 * Address: 0x002c19c1  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63895
 * Status: analysis listing
 */

002c19c0 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  2c19c0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c19c2:	4c24      	ldr	r4, [pc, #144]	(2c1a54 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x94>)
  2c19c4:	688b      	ldr	r3, [r1, #8]
  2c19c6:	447c      	add	r4, pc
  2c19c8:	2b01      	cmp	r3, #1
  2c19ca:	d01c      	beq.n	2c1a06 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x46>
  2c19cc:	2b00      	cmp	r3, #0
  2c19ce:	dd01      	ble.n	2c19d4 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x14>
  2c19d0:	2b03      	cmp	r3, #3
  2c19d2:	dd17      	ble.n	2c1a04 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x44>
  2c19d4:	4d20      	ldr	r5, [pc, #128]	(2c1a58 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x98>)
  2c19d6:	5966      	ldr	r6, [r4, r5]
  2c19d8:	6830      	ldr	r0, [r6, #0]
  2c19da:	6803      	ldr	r3, [r0, #0]
  2c19dc:	6c9b      	ldr	r3, [r3, #72]
  2c19de:	4798      	blx	r3
  2c19e0:	f003 fe06 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  2c19e4:	2800      	cmp	r0, #0
  2c19e6:	d010      	beq.n	2c1a0a <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x4a>
  2c19e8:	5963      	ldr	r3, [r4, r5]
  2c19ea:	6818      	ldr	r0, [r3, #0]
  2c19ec:	6803      	ldr	r3, [r0, #0]
  2c19ee:	6c9b      	ldr	r3, [r3, #72]
  2c19f0:	4798      	blx	r3
  2c19f2:	2201      	movs	r2, #1
  2c19f4:	23a3      	movs	r3, #163
  2c19f6:	54c2      	strb	r2, [r0, r3]
  2c19f8:	5963      	ldr	r3, [r4, r5]
  2c19fa:	2100      	movs	r1, #0
  2c19fc:	6818      	ldr	r0, [r3, #0]
  2c19fe:	3004      	adds	r0, #4
  2c1a00:	f056 faee 	bl	317fe0 <_ZN9Character9useWeaponEb>
  2c1a04:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c1a06:	4d14      	ldr	r5, [pc, #80]	(2c1a58 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x98>)
  2c1a08:	e7f6      	b.n	2c19f8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x38>
  2c1a0a:	6830      	ldr	r0, [r6, #0]
  2c1a0c:	6803      	ldr	r3, [r0, #0]
  2c1a0e:	6c9b      	ldr	r3, [r3, #72]
  2c1a10:	4798      	blx	r3
  2c1a12:	f003 fd8f 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c1a16:	2800      	cmp	r0, #0
  2c1a18:	dce6      	bgt.n	2c19e8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x28>
  2c1a1a:	6830      	ldr	r0, [r6, #0]
  2c1a1c:	6803      	ldr	r3, [r0, #0]
  2c1a1e:	6c9b      	ldr	r3, [r3, #72]
  2c1a20:	4798      	blx	r3
  2c1a22:	1c07      	adds	r7, r0, #0
  2c1a24:	6830      	ldr	r0, [r6, #0]
  2c1a26:	2390      	movs	r3, #144
  2c1a28:	6802      	ldr	r2, [r0, #0]
  2c1a2a:	58d3      	ldr	r3, [r2, r3]
  2c1a2c:	4798      	blx	r3
  2c1a2e:	1c01      	adds	r1, r0, #0
  2c1a30:	1c38      	adds	r0, r7, #0
  2c1a32:	f004 f807 	bl	2c5a44 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  2c1a36:	2800      	cmp	r0, #0
  2c1a38:	d1d6      	bne.n	2c19e8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x28>
  2c1a3a:	6830      	ldr	r0, [r6, #0]
  2c1a3c:	6803      	ldr	r3, [r0, #0]
  2c1a3e:	6c9b      	ldr	r3, [r3, #72]
  2c1a40:	4798      	blx	r3
  2c1a42:	6833      	ldr	r3, [r6, #0]
  2c1a44:	1d19      	adds	r1, r3, #4
  2c1a46:	1e5a      	subs	r2, r3, #1
  2c1a48:	4193      	sbcs	r3, r2
  2c1a4a:	425b      	negs	r3, r3
  2c1a4c:	4019      	ands	r1, r3
  2c1a4e:	f005 f997 	bl	2c6d80 <_ZN6Weapon12playDrySoundEP9Character>
  2c1a52:	e7d1      	b.n	2c19f8 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton+0x38>
  2c1a54:	003b21be 	.word	0x003b21be
  2c1a58:	00002844 	.word	0x00002844
