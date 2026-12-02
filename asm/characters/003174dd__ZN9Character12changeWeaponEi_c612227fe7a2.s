/* _ZN9Character12changeWeaponEi
 * Character::changeWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62640
 * Address: 0x003174dd  Size: 0x168
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62640
 * Status: analysis listing
 */

003174dc <_ZN9Character12changeWeaponEi>:
  3174dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3174de:	4647      	mov	r7, r8
  3174e0:	b480      	push	{r7}
  3174e2:	4d53      	ldr	r5, [pc, #332]	(317630 <_ZN9Character12changeWeaponEi+0x154>)
  3174e4:	b084      	sub	sp, #16
  3174e6:	1c04      	adds	r4, r0, #0
  3174e8:	447d      	add	r5, pc
  3174ea:	1c0e      	adds	r6, r1, #0
  3174ec:	f787 f83c 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  3174f0:	2800      	cmp	r0, #0
  3174f2:	d003      	beq.n	3174fc <_ZN9Character12changeWeaponEi+0x20>
  3174f4:	b004      	add	sp, #16
  3174f6:	bc04      	pop	{r2}
  3174f8:	4690      	mov	r8, r2
  3174fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3174fc:	1c20      	adds	r0, r4, #0
  3174fe:	f7f4 ffa7 	bl	30c450 <_ZNK9Character8isPlayerEv>
  317502:	2800      	cmp	r0, #0
  317504:	d14c      	bne.n	3175a0 <_ZN9Character12changeWeaponEi+0xc4>
  317506:	23d6      	movs	r3, #214
  317508:	00db      	lsls	r3, r3, #3
  31750a:	58e3      	ldr	r3, [r4, r3]
  31750c:	2b00      	cmp	r3, #0
  31750e:	d00e      	beq.n	31752e <_ZN9Character12changeWeaponEi+0x52>
  317510:	4b48      	ldr	r3, [pc, #288]	(317634 <_ZN9Character12changeWeaponEi+0x158>)
  317512:	6822      	ldr	r2, [r4, #0]
  317514:	1c20      	adds	r0, r4, #0
  317516:	58eb      	ldr	r3, [r5, r3]
  317518:	681f      	ldr	r7, [r3, #0]
  31751a:	683b      	ldr	r3, [r7, #0]
  31751c:	68db      	ldr	r3, [r3, #12]
  31751e:	4698      	mov	r8, r3
  317520:	239e      	movs	r3, #158
  317522:	005b      	lsls	r3, r3, #1
  317524:	58d3      	ldr	r3, [r2, r3]
  317526:	4798      	blx	r3
  317528:	1c01      	adds	r1, r0, #0
  31752a:	1c38      	adds	r0, r7, #0
  31752c:	47c0      	blx	r8
  31752e:	1c30      	adds	r0, r6, #0
  317530:	f7b0 fb9c 	bl	2c7c6c <_ZN13WeaponManager12createWeaponEi>
  317534:	4940      	ldr	r1, [pc, #256]	(317638 <_ZN9Character12changeWeaponEi+0x15c>)
  317536:	27d6      	movs	r7, #214
  317538:	00ff      	lsls	r7, r7, #3
  31753a:	1869      	adds	r1, r5, r1
  31753c:	51e0      	str	r0, [r4, r7]
  31753e:	6920      	ldr	r0, [r4, #16]
  317540:	f0d3 f8d8 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  317544:	6803      	ldr	r3, [r0, #0]
  317546:	1c06      	adds	r6, r0, #0
  317548:	6e5b      	ldr	r3, [r3, #100]
  31754a:	4798      	blx	r3
  31754c:	59e2      	ldr	r2, [r4, r7]
  31754e:	6833      	ldr	r3, [r6, #0]
  317550:	1c30      	adds	r0, r6, #0
  317552:	6911      	ldr	r1, [r2, #16]
  317554:	6ddb      	ldr	r3, [r3, #92]
  317556:	4798      	blx	r3
  317558:	6833      	ldr	r3, [r6, #0]
  31755a:	1c30      	adds	r0, r6, #0
  31755c:	2101      	movs	r1, #1
  31755e:	6c9b      	ldr	r3, [r3, #72]
  317560:	4798      	blx	r3
  317562:	59e0      	ldr	r0, [r4, r7]
  317564:	f7ae f80c 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  317568:	2800      	cmp	r0, #0
  31756a:	d014      	beq.n	317596 <_ZN9Character12changeWeaponEi+0xba>
  31756c:	4933      	ldr	r1, [pc, #204]	(31763c <_ZN9Character12changeWeaponEi+0x160>)
  31756e:	6920      	ldr	r0, [r4, #16]
  317570:	1869      	adds	r1, r5, r1
  317572:	f0d3 f8bf 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  317576:	6803      	ldr	r3, [r0, #0]
  317578:	1c05      	adds	r5, r0, #0
  31757a:	6e5b      	ldr	r3, [r3, #100]
  31757c:	4798      	blx	r3
  31757e:	682b      	ldr	r3, [r5, #0]
  317580:	59e1      	ldr	r1, [r4, r7]
  317582:	2294      	movs	r2, #148
  317584:	6ddb      	ldr	r3, [r3, #92]
  317586:	5889      	ldr	r1, [r1, r2]
  317588:	1c28      	adds	r0, r5, #0
  31758a:	4798      	blx	r3
  31758c:	682b      	ldr	r3, [r5, #0]
  31758e:	1c28      	adds	r0, r5, #0
  317590:	2101      	movs	r1, #1
  317592:	6c9b      	ldr	r3, [r3, #72]
  317594:	4798      	blx	r3
  317596:	23d6      	movs	r3, #214
  317598:	00db      	lsls	r3, r3, #3
  31759a:	58e0      	ldr	r0, [r4, r3]
  31759c:	f7ae f838 	bl	2c5610 <_ZN6Weapon4showEv>
  3175a0:	f787 fe54 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3175a4:	6822      	ldr	r2, [r4, #0]
  3175a6:	239e      	movs	r3, #158
  3175a8:	005b      	lsls	r3, r3, #1
  3175aa:	58d3      	ldr	r3, [r2, r3]
  3175ac:	1c05      	adds	r5, r0, #0
  3175ae:	1c20      	adds	r0, r4, #0
  3175b0:	4798      	blx	r3
  3175b2:	1c21      	adds	r1, r4, #0
  3175b4:	1c02      	adds	r2, r0, #0
  3175b6:	1c28      	adds	r0, r5, #0
  3175b8:	f018 fc90 	bl	32fedc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  3175bc:	6822      	ldr	r2, [r4, #0]
  3175be:	2388      	movs	r3, #136
  3175c0:	005b      	lsls	r3, r3, #1
  3175c2:	58d3      	ldr	r3, [r2, r3]
  3175c4:	1c20      	adds	r0, r4, #0
  3175c6:	4798      	blx	r3
  3175c8:	2800      	cmp	r0, #0
  3175ca:	d024      	beq.n	317616 <_ZN9Character12changeWeaponEi+0x13a>
  3175cc:	4b1c      	ldr	r3, [pc, #112]	(317640 <_ZN9Character12changeWeaponEi+0x164>)
  3175ce:	58e3      	ldr	r3, [r4, r3]
  3175d0:	2b00      	cmp	r3, #0
  3175d2:	d01a      	beq.n	31760a <_ZN9Character12changeWeaponEi+0x12e>
  3175d4:	f787 fe3a 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3175d8:	1c21      	adds	r1, r4, #0
  3175da:	312c      	adds	r1, #44
  3175dc:	2201      	movs	r2, #1
  3175de:	f018 fc0f 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3175e2:	2800      	cmp	r0, #0
  3175e4:	dc00      	bgt.n	3175e8 <_ZN9Character12changeWeaponEi+0x10c>
  3175e6:	e785      	b.n	3174f4 <_ZN9Character12changeWeaponEi+0x18>
  3175e8:	2106      	movs	r1, #6
  3175ea:	6822      	ldr	r2, [r4, #0]
  3175ec:	9100      	str	r1, [sp, #0]
  3175ee:	217d      	movs	r1, #125
  3175f0:	9101      	str	r1, [sp, #4]
  3175f2:	23c4      	movs	r3, #196
  3175f4:	2100      	movs	r1, #0
  3175f6:	9102      	str	r1, [sp, #8]
  3175f8:	005b      	lsls	r3, r3, #1
  3175fa:	58d5      	ldr	r5, [r2, r3]
  3175fc:	22fe      	movs	r2, #254
  3175fe:	1c20      	adds	r0, r4, #0
  317600:	2101      	movs	r1, #1
  317602:	0592      	lsls	r2, r2, #22
  317604:	2300      	movs	r3, #0
  317606:	47a8      	blx	r5
  317608:	e774      	b.n	3174f4 <_ZN9Character12changeWeaponEi+0x18>
  31760a:	2100      	movs	r1, #0
  31760c:	1c20      	adds	r0, r4, #0
  31760e:	1c0a      	adds	r2, r1, #0
  317610:	f7f7 f870 	bl	30e6f4 <_ZN9Character11moveCoveredEff>
  317614:	e76e      	b.n	3174f4 <_ZN9Character12changeWeaponEi+0x18>
  317616:	1c20      	adds	r0, r4, #0
  317618:	f7f7 fbd4 	bl	30edc4 <_ZN9Character18updateSubAnimationEv>
  31761c:	4b08      	ldr	r3, [pc, #32]	(317640 <_ZN9Character12changeWeaponEi+0x164>)
  31761e:	58e3      	ldr	r3, [r4, r3]
  317620:	2b00      	cmp	r3, #0
  317622:	d100      	bne.n	317626 <_ZN9Character12changeWeaponEi+0x14a>
  317624:	e766      	b.n	3174f4 <_ZN9Character12changeWeaponEi+0x18>
  317626:	1c20      	adds	r0, r4, #0
  317628:	2101      	movs	r1, #1
  31762a:	f7ff feb3 	bl	317394 <_ZN9Character11lowerWeaponEb>
  31762e:	e761      	b.n	3174f4 <_ZN9Character12changeWeaponEi+0x18>
  317630:	0035c69c 	.word	0x0035c69c
  317634:	000021ac 	.word	0x000021ac
  317638:	fff46bec 	.word	0xfff46bec
  31763c:	fff46bdc 	.word	0xfff46bdc
  317640:	00000684 	.word	0x00000684
