/* _ZN6Player14onObjectKilledEP11LevelObject
 * Player::onObjectKilled(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67134
 * Address: 0x0032a70d  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67134
 * Status: analysis listing
 */

0032a70c <_ZN6Player14onObjectKilledEP11LevelObject>:
  32a70c:	b570      	push	{r4, r5, r6, lr}
  32a70e:	4b22      	ldr	r3, [pc, #136]	(32a798 <_ZN6Player14onObjectKilledEP11LevelObject+0x8c>)
  32a710:	4a22      	ldr	r2, [pc, #136]	(32a79c <_ZN6Player14onObjectKilledEP11LevelObject+0x90>)
  32a712:	1c05      	adds	r5, r0, #0
  32a714:	447b      	add	r3, pc
  32a716:	589a      	ldr	r2, [r3, r2]
  32a718:	2324      	movs	r3, #36
  32a71a:	5ccb      	ldrb	r3, [r1, r3]
  32a71c:	1c0c      	adds	r4, r1, #0
  32a71e:	56d3      	ldrsb	r3, [r2, r3]
  32a720:	2b08      	cmp	r3, #8
  32a722:	d008      	beq.n	32a736 <_ZN6Player14onObjectKilledEP11LevelObject+0x2a>
  32a724:	1c08      	adds	r0, r1, #0
  32a726:	f773 f825 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  32a72a:	2800      	cmp	r0, #0
  32a72c:	d002      	beq.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a72e:	88a3      	ldrh	r3, [r4, #4]
  32a730:	061a      	lsls	r2, r3, #24
  32a732:	d416      	bmi.n	32a762 <_ZN6Player14onObjectKilledEP11LevelObject+0x56>
  32a734:	bd70      	pop	{r4, r5, r6, pc}
  32a736:	888b      	ldrh	r3, [r1, #4]
  32a738:	061a      	lsls	r2, r3, #24
  32a73a:	d5fb      	bpl.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a73c:	6a03      	ldr	r3, [r0, #32]
  32a73e:	2b00      	cmp	r3, #0
  32a740:	d1f8      	bne.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a742:	1c08      	adds	r0, r1, #0
  32a744:	f773 ff28 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  32a748:	2800      	cmp	r0, #0
  32a74a:	d118      	bne.n	32a77e <_ZN6Player14onObjectKilledEP11LevelObject+0x72>
  32a74c:	1c20      	adds	r0, r4, #0
  32a74e:	f773 ff0b 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  32a752:	2800      	cmp	r0, #0
  32a754:	d1ee      	bne.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a756:	f75d ff61 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32a75a:	2108      	movs	r1, #8
  32a75c:	f79f fc20 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  32a760:	e7e8      	b.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a762:	6a2b      	ldr	r3, [r5, #32]
  32a764:	2b00      	cmp	r3, #0
  32a766:	d1e5      	bne.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a768:	1c20      	adds	r0, r4, #0
  32a76a:	f773 ff09 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  32a76e:	2800      	cmp	r0, #0
  32a770:	d10b      	bne.n	32a78a <_ZN6Player14onObjectKilledEP11LevelObject+0x7e>
  32a772:	f75d ff53 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32a776:	2101      	movs	r1, #1
  32a778:	f79f fc12 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  32a77c:	e7da      	b.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a77e:	f75d ff4d 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32a782:	2109      	movs	r1, #9
  32a784:	f79f fc0c 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  32a788:	e7d4      	b.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a78a:	f75d ff47 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32a78e:	2102      	movs	r1, #2
  32a790:	f79f fc06 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  32a794:	e7ce      	b.n	32a734 <_ZN6Player14onObjectKilledEP11LevelObject+0x28>
  32a796:	46c0      	nop			(mov r8, r8)
  32a798:	00349470 	.word	0x00349470
  32a79c:	000005a4 	.word	0x000005a4
