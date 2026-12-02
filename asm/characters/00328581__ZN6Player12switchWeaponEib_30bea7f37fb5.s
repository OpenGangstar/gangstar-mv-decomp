/* _ZN6Player12switchWeaponEib
 * Player::switchWeapon(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62954
 * Address: 0x00328581  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62954
 * Status: analysis listing
 */

00328580 <_ZN6Player12switchWeaponEib>:
  328580:	b5f0      	push	{r4, r5, r6, r7, lr}
  328582:	4657      	mov	r7, sl
  328584:	464e      	mov	r6, r9
  328586:	4645      	mov	r5, r8
  328588:	b4e0      	push	{r5, r6, r7}
  32858a:	23fd      	movs	r3, #253
  32858c:	00db      	lsls	r3, r3, #3
  32858e:	4d2e      	ldr	r5, [pc, #184]	(328648 <_ZN6Player12switchWeaponEib+0xc8>)
  328590:	5cc6      	ldrb	r6, [r0, r3]
  328592:	b084      	sub	sp, #16
  328594:	447d      	add	r5, pc
  328596:	1c04      	adds	r4, r0, #0
  328598:	1c0f      	adds	r7, r1, #0
  32859a:	4690      	mov	r8, r2
  32859c:	2e00      	cmp	r6, #0
  32859e:	d005      	beq.n	3285ac <_ZN6Player12switchWeaponEib+0x2c>
  3285a0:	b004      	add	sp, #16
  3285a2:	bc1c      	pop	{r2, r3, r4}
  3285a4:	4690      	mov	r8, r2
  3285a6:	4699      	mov	r9, r3
  3285a8:	46a2      	mov	sl, r4
  3285aa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3285ac:	6803      	ldr	r3, [r0, #0]
  3285ae:	6c9b      	ldr	r3, [r3, #72]
  3285b0:	4798      	blx	r3
  3285b2:	f79c ffb7 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  3285b6:	4b25      	ldr	r3, [pc, #148]	(32864c <_ZN6Player12switchWeaponEib+0xcc>)
  3285b8:	6822      	ldr	r2, [r4, #0]
  3285ba:	4681      	mov	r9, r0
  3285bc:	58eb      	ldr	r3, [r5, r3]
  3285be:	1c20      	adds	r0, r4, #0
  3285c0:	681b      	ldr	r3, [r3, #0]
  3285c2:	9303      	str	r3, [sp, #12]
  3285c4:	1d23      	adds	r3, r4, #4
  3285c6:	469a      	mov	sl, r3
  3285c8:	2390      	movs	r3, #144
  3285ca:	58d3      	ldr	r3, [r2, r3]
  3285cc:	4798      	blx	r3
  3285ce:	1c3b      	adds	r3, r7, #0
  3285d0:	1c02      	adds	r2, r0, #0
  3285d2:	4651      	mov	r1, sl
  3285d4:	9803      	ldr	r0, [sp, #12]
  3285d6:	f79f fb19 	bl	2c7c0c <_ZN13WeaponManager10nextWeaponER9CharacterR11WeaponInfosi>
  3285da:	4643      	mov	r3, r8
  3285dc:	1c07      	adds	r7, r0, #0
  3285de:	2b00      	cmp	r3, #0
  3285e0:	d126      	bne.n	328630 <_ZN6Player12switchWeaponEib+0xb0>
  3285e2:	6823      	ldr	r3, [r4, #0]
  3285e4:	1c20      	adds	r0, r4, #0
  3285e6:	1c39      	adds	r1, r7, #0
  3285e8:	6f5b      	ldr	r3, [r3, #116]
  3285ea:	4798      	blx	r3
  3285ec:	6823      	ldr	r3, [r4, #0]
  3285ee:	1c20      	adds	r0, r4, #0
  3285f0:	268c      	movs	r6, #140
  3285f2:	6c9b      	ldr	r3, [r3, #72]
  3285f4:	4798      	blx	r3
  3285f6:	5983      	ldr	r3, [r0, r6]
  3285f8:	2b00      	cmp	r3, #0
  3285fa:	d008      	beq.n	32860e <_ZN6Player12switchWeaponEib+0x8e>
  3285fc:	6823      	ldr	r3, [r4, #0]
  3285fe:	1c20      	adds	r0, r4, #0
  328600:	6c9b      	ldr	r3, [r3, #72]
  328602:	4798      	blx	r3
  328604:	5980      	ldr	r0, [r0, r6]
  328606:	2100      	movs	r1, #0
  328608:	6803      	ldr	r3, [r0, #0]
  32860a:	6c9b      	ldr	r3, [r3, #72]
  32860c:	4798      	blx	r3
  32860e:	23ca      	movs	r3, #202
  328610:	00db      	lsls	r3, r3, #3
  328612:	58e0      	ldr	r0, [r4, r3]
  328614:	2800      	cmp	r0, #0
  328616:	d0c3      	beq.n	3285a0 <_ZN6Player12switchWeaponEib+0x20>
  328618:	4b0d      	ldr	r3, [pc, #52]	(328650 <_ZN6Player12switchWeaponEib+0xd0>)
  32861a:	58ea      	ldr	r2, [r5, r3]
  32861c:	2324      	movs	r3, #36
  32861e:	5cc3      	ldrb	r3, [r0, r3]
  328620:	56d3      	ldrsb	r3, [r2, r3]
  328622:	2b08      	cmp	r3, #8
  328624:	d1bc      	bne.n	3285a0 <_ZN6Player12switchWeaponEib+0x20>
  328626:	2101      	movs	r1, #1
  328628:	4652      	mov	r2, sl
  32862a:	f7fd fc6b 	bl	325f04 <_ZN3NPC14notifyTargetedEbP9Character>
  32862e:	e7b7      	b.n	3285a0 <_ZN6Player12switchWeaponEib+0x20>
  328630:	4581      	cmp	r9, r0
  328632:	d0d6      	beq.n	3285e2 <_ZN6Player12switchWeaponEib+0x62>
  328634:	f75c fcb2 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  328638:	215f      	movs	r1, #95
  32863a:	2200      	movs	r2, #0
  32863c:	2300      	movs	r3, #0
  32863e:	9600      	str	r6, [sp, #0]
  328640:	f046 f974 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  328644:	e7cd      	b.n	3285e2 <_ZN6Player12switchWeaponEib+0x62>
  328646:	46c0      	nop			(mov r8, r8)
  328648:	0034b5f0 	.word	0x0034b5f0
  32864c:	00001224 	.word	0x00001224
  328650:	000005a4 	.word	0x000005a4
