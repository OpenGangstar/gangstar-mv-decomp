/* _ZNK14WeaponSelector8drawAmmoEv
 * WeaponSelector::drawAmmo() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46365
 * Address: 0x002c05dd  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46365
 * Status: analysis listing
 */

002c05dc <_ZNK14WeaponSelector8drawAmmoEv>:
  2c05dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c05de:	4657      	mov	r7, sl
  2c05e0:	4646      	mov	r6, r8
  2c05e2:	b4c0      	push	{r6, r7}
  2c05e4:	4d34      	ldr	r5, [pc, #208]	(2c06b8 <_ZNK14WeaponSelector8drawAmmoEv+0xdc>)
  2c05e6:	1c04      	adds	r4, r0, #0
  2c05e8:	6e00      	ldr	r0, [r0, #96]
  2c05ea:	447d      	add	r5, pc
  2c05ec:	b085      	sub	sp, #20
  2c05ee:	2800      	cmp	r0, #0
  2c05f0:	d053      	beq.n	2c069a <_ZNK14WeaponSelector8drawAmmoEv+0xbe>
  2c05f2:	f004 ff99 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2c05f6:	1c06      	adds	r6, r0, #0
  2c05f8:	2809      	cmp	r0, #9
  2c05fa:	d04e      	beq.n	2c069a <_ZNK14WeaponSelector8drawAmmoEv+0xbe>
  2c05fc:	2800      	cmp	r0, #0
  2c05fe:	db4c      	blt.n	2c069a <_ZNK14WeaponSelector8drawAmmoEv+0xbe>
  2c0600:	6e20      	ldr	r0, [r4, #96]
  2c0602:	f004 ff8f 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c0606:	2804      	cmp	r0, #4
  2c0608:	d047      	beq.n	2c069a <_ZNK14WeaponSelector8drawAmmoEv+0xbe>
  2c060a:	4b2c      	ldr	r3, [pc, #176]	(2c06bc <_ZNK14WeaponSelector8drawAmmoEv+0xe0>)
  2c060c:	58eb      	ldr	r3, [r5, r3]
  2c060e:	681f      	ldr	r7, [r3, #0]
  2c0610:	4b2b      	ldr	r3, [pc, #172]	(2c06c0 <_ZNK14WeaponSelector8drawAmmoEv+0xe4>)
  2c0612:	58eb      	ldr	r3, [r5, r3]
  2c0614:	2502      	movs	r5, #2
  2c0616:	426d      	negs	r5, r5
  2c0618:	6818      	ldr	r0, [r3, #0]
  2c061a:	2390      	movs	r3, #144
  2c061c:	6802      	ldr	r2, [r0, #0]
  2c061e:	58d3      	ldr	r3, [r2, r3]
  2c0620:	4798      	blx	r3
  2c0622:	1c31      	adds	r1, r6, #0
  2c0624:	1c02      	adds	r2, r0, #0
  2c0626:	1c38      	adds	r0, r7, #0
  2c0628:	f007 f974 	bl	2c7914 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  2c062c:	4b25      	ldr	r3, [pc, #148]	(2c06c4 <_ZNK14WeaponSelector8drawAmmoEv+0xe8>)
  2c062e:	4680      	mov	r8, r0
  2c0630:	6e20      	ldr	r0, [r4, #96]
  2c0632:	9303      	str	r3, [sp, #12]
  2c0634:	f004 ff7e 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c0638:	ae03      	add	r6, sp, #12
  2c063a:	1c32      	adds	r2, r6, #0
  2c063c:	2341      	movs	r3, #65
  2c063e:	4641      	mov	r1, r8
  2c0640:	1c07      	adds	r7, r0, #0
  2c0642:	1c20      	adds	r0, r4, #0
  2c0644:	9500      	str	r5, [sp, #0]
  2c0646:	f7ff ff75 	bl	2c0534 <_ZNK14WeaponSelector10drawNumberEiRiii>
  2c064a:	6ae1      	ldr	r1, [r4, #44]
  2c064c:	4688      	mov	r8, r1
  2c064e:	1c08      	adds	r0, r1, #0
  2c0650:	2129      	movs	r1, #41
  2c0652:	f0a3 f807 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2c0656:	6840      	ldr	r0, [r0, #4]
  2c0658:	2129      	movs	r1, #41
  2c065a:	4682      	mov	sl, r0
  2c065c:	4640      	mov	r0, r8
  2c065e:	f0a3 f801 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2c0662:	9a03      	ldr	r2, [sp, #12]
  2c0664:	6803      	ldr	r3, [r0, #0]
  2c0666:	4651      	mov	r1, sl
  2c0668:	3202      	adds	r2, #2
  2c066a:	1acb      	subs	r3, r1, r3
  2c066c:	1ad2      	subs	r2, r2, r3
  2c066e:	2300      	movs	r3, #0
  2c0670:	6ae0      	ldr	r0, [r4, #44]
  2c0672:	9300      	str	r3, [sp, #0]
  2c0674:	2129      	movs	r1, #41
  2c0676:	2341      	movs	r3, #65
  2c0678:	9203      	str	r2, [sp, #12]
  2c067a:	f0a4 f8a3 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2c067e:	6e20      	ldr	r0, [r4, #96]
  2c0680:	f004 ff50 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c0684:	280a      	cmp	r0, #10
  2c0686:	d00d      	beq.n	2c06a4 <_ZNK14WeaponSelector8drawAmmoEv+0xc8>
  2c0688:	2302      	movs	r3, #2
  2c068a:	425b      	negs	r3, r3
  2c068c:	9300      	str	r3, [sp, #0]
  2c068e:	1c20      	adds	r0, r4, #0
  2c0690:	1c39      	adds	r1, r7, #0
  2c0692:	1c32      	adds	r2, r6, #0
  2c0694:	2341      	movs	r3, #65
  2c0696:	f7ff ff4d 	bl	2c0534 <_ZNK14WeaponSelector10drawNumberEiRiii>
  2c069a:	b005      	add	sp, #20
  2c069c:	bc0c      	pop	{r2, r3}
  2c069e:	4690      	mov	r8, r2
  2c06a0:	469a      	mov	sl, r3
  2c06a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c06a4:	2f00      	cmp	r7, #0
  2c06a6:	ddef      	ble.n	2c0688 <_ZNK14WeaponSelector8drawAmmoEv+0xac>
  2c06a8:	1e79      	subs	r1, r7, #1
  2c06aa:	1c20      	adds	r0, r4, #0
  2c06ac:	1c32      	adds	r2, r6, #0
  2c06ae:	2341      	movs	r3, #65
  2c06b0:	9500      	str	r5, [sp, #0]
  2c06b2:	f7ff ff3f 	bl	2c0534 <_ZNK14WeaponSelector10drawNumberEiRiii>
  2c06b6:	e7f0      	b.n	2c069a <_ZNK14WeaponSelector8drawAmmoEv+0xbe>
  2c06b8:	003b359a 	.word	0x003b359a
  2c06bc:	00001224 	.word	0x00001224
  2c06c0:	00002844 	.word	0x00002844
  2c06c4:	000001c9 	.word	0x000001c9
