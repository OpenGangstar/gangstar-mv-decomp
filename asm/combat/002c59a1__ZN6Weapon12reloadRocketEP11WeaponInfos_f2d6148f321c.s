/* _ZN6Weapon12reloadRocketEP11WeaponInfos
 * Weapon::reloadRocket(WeaponInfos*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55584
 * Address: 0x002c59a1  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55584
 * Status: analysis listing
 */

002c59a0 <_ZN6Weapon12reloadRocketEP11WeaponInfos>:
  2c59a0:	b570      	push	{r4, r5, r6, lr}
  2c59a2:	4c23      	ldr	r4, [pc, #140]	(2c5a30 <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x90>)
  2c59a4:	6fc3      	ldr	r3, [r0, #124]
  2c59a6:	1c05      	adds	r5, r0, #0
  2c59a8:	447c      	add	r4, pc
  2c59aa:	1c0e      	adds	r6, r1, #0
  2c59ac:	2b00      	cmp	r3, #0
  2c59ae:	d000      	beq.n	2c59b2 <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x12>
  2c59b0:	bd70      	pop	{r4, r5, r6, pc}
  2c59b2:	f7ff fdbf 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c59b6:	2800      	cmp	r0, #0
  2c59b8:	dd2e      	ble.n	2c5a18 <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x78>
  2c59ba:	4e1e      	ldr	r6, [pc, #120]	(2c5a34 <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x94>)
  2c59bc:	21b9      	movs	r1, #185
  2c59be:	59a3      	ldr	r3, [r4, r6]
  2c59c0:	6818      	ldr	r0, [r3, #0]
  2c59c2:	f7d9 f9f5 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  2c59c6:	491c      	ldr	r1, [pc, #112]	(2c5a38 <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x98>)
  2c59c8:	67e8      	str	r0, [r5, #124]
  2c59ca:	6928      	ldr	r0, [r5, #16]
  2c59cc:	1861      	adds	r1, r4, r1
  2c59ce:	f124 fe91 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c59d2:	2800      	cmp	r0, #0
  2c59d4:	d013      	beq.n	2c59fe <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x5e>
  2c59d6:	6803      	ldr	r3, [r0, #0]
  2c59d8:	6fea      	ldr	r2, [r5, #124]
  2c59da:	6ddb      	ldr	r3, [r3, #92]
  2c59dc:	6911      	ldr	r1, [r2, #16]
  2c59de:	4798      	blx	r3
  2c59e0:	6feb      	ldr	r3, [r5, #124]
  2c59e2:	2101      	movs	r1, #1
  2c59e4:	691b      	ldr	r3, [r3, #16]
  2c59e6:	681a      	ldr	r2, [r3, #0]
  2c59e8:	3a0c      	subs	r2, #12
  2c59ea:	6812      	ldr	r2, [r2, #0]
  2c59ec:	189b      	adds	r3, r3, r2
  2c59ee:	685a      	ldr	r2, [r3, #4]
  2c59f0:	3201      	adds	r2, #1
  2c59f2:	605a      	str	r2, [r3, #4]
  2c59f4:	6feb      	ldr	r3, [r5, #124]
  2c59f6:	6918      	ldr	r0, [r3, #16]
  2c59f8:	6803      	ldr	r3, [r0, #0]
  2c59fa:	6c9b      	ldr	r3, [r3, #72]
  2c59fc:	4798      	blx	r3
  2c59fe:	6feb      	ldr	r3, [r5, #124]
  2c5a00:	631d      	str	r5, [r3, #48]
  2c5a02:	59a3      	ldr	r3, [r4, r6]
  2c5a04:	6fe9      	ldr	r1, [r5, #124]
  2c5a06:	6818      	ldr	r0, [r3, #0]
  2c5a08:	4b0c      	ldr	r3, [pc, #48]	(2c5a3c <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x9c>)
  2c5a0a:	58e2      	ldr	r2, [r4, r3]
  2c5a0c:	2324      	movs	r3, #36
  2c5a0e:	5ccb      	ldrb	r3, [r1, r3]
  2c5a10:	56d1      	ldrsb	r1, [r2, r3]
  2c5a12:	f7d7 ff49 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  2c5a16:	e7cb      	b.n	2c59b0 <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x10>
  2c5a18:	2e00      	cmp	r6, #0
  2c5a1a:	d0ce      	beq.n	2c59ba <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x1a>
  2c5a1c:	4b08      	ldr	r3, [pc, #32]	(2c5a40 <_ZN6Weapon12reloadRocketEP11WeaponInfos+0xa0>)
  2c5a1e:	1c31      	adds	r1, r6, #0
  2c5a20:	58e3      	ldr	r3, [r4, r3]
  2c5a22:	6818      	ldr	r0, [r3, #0]
  2c5a24:	f001 ff72 	bl	2c790c <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  2c5a28:	2800      	cmp	r0, #0
  2c5a2a:	d0c1      	beq.n	2c59b0 <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x10>
  2c5a2c:	e7c5      	b.n	2c59ba <_ZN6Weapon12reloadRocketEP11WeaponInfos+0x1a>
  2c5a2e:	46c0      	nop			(mov r8, r8)
  2c5a30:	003ae1dc 	.word	0x003ae1dc
  2c5a34:	000021ac 	.word	0x000021ac
  2c5a38:	fff46a24 	.word	0xfff46a24
  2c5a3c:	000005a4 	.word	0x000005a4
  2c5a40:	00001224 	.word	0x00001224
