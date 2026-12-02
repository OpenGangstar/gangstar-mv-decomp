/* _ZN9CharacterD1Ev
 * Character::~Character()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64832
 * Address: 0x003123a9  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64832
 * Status: analysis listing
 */

003123a8 <_ZN9CharacterD1Ev>:
  3123a8:	b570      	push	{r4, r5, r6, lr}
  3123aa:	4d2d      	ldr	r5, [pc, #180]	(312460 <_ZN9CharacterD1Ev+0xb8>)
  3123ac:	4b2d      	ldr	r3, [pc, #180]	(312464 <_ZN9CharacterD1Ev+0xbc>)
  3123ae:	1c04      	adds	r4, r0, #0
  3123b0:	447d      	add	r5, pc
  3123b2:	58eb      	ldr	r3, [r5, r3]
  3123b4:	1c1a      	adds	r2, r3, #0
  3123b6:	3208      	adds	r2, #8
  3123b8:	6002      	str	r2, [r0, #0]
  3123ba:	33a9      	adds	r3, #169
  3123bc:	22f4      	movs	r2, #244
  3123be:	0092      	lsls	r2, r2, #2
  3123c0:	33ff      	adds	r3, #255
  3123c2:	5083      	str	r3, [r0, r2]
  3123c4:	4b28      	ldr	r3, [pc, #160]	(312468 <_ZN9CharacterD1Ev+0xc0>)
  3123c6:	58ea      	ldr	r2, [r5, r3]
  3123c8:	2324      	movs	r3, #36
  3123ca:	5cc3      	ldrb	r3, [r0, r3]
  3123cc:	5cd3      	ldrb	r3, [r2, r3]
  3123ce:	2bff      	cmp	r3, #255
  3123d0:	d036      	beq.n	312440 <_ZN9CharacterD1Ev+0x98>
  3123d2:	23cd      	movs	r3, #205
  3123d4:	00db      	lsls	r3, r3, #3
  3123d6:	58e2      	ldr	r2, [r4, r3]
  3123d8:	2a00      	cmp	r2, #0
  3123da:	d006      	beq.n	3123ea <_ZN9CharacterD1Ev+0x42>
  3123dc:	4a23      	ldr	r2, [pc, #140]	(31246c <_ZN9CharacterD1Ev+0xc4>)
  3123de:	58a9      	ldr	r1, [r5, r2]
  3123e0:	2201      	movs	r2, #1
  3123e2:	4252      	negs	r2, r2
  3123e4:	600a      	str	r2, [r1, #0]
  3123e6:	2200      	movs	r2, #0
  3123e8:	50e2      	str	r2, [r4, r3]
  3123ea:	239d      	movs	r3, #157
  3123ec:	00db      	lsls	r3, r3, #3
  3123ee:	58e6      	ldr	r6, [r4, r3]
  3123f0:	2e00      	cmp	r6, #0
  3123f2:	d005      	beq.n	312400 <_ZN9CharacterD1Ev+0x58>
  3123f4:	1c30      	adds	r0, r6, #0
  3123f6:	f7b6 f96d 	bl	2c86d4 <_ZN12AIControllerD1Ev>
  3123fa:	1c30      	adds	r0, r6, #0
  3123fc:	f76f f812 	bl	281424 <_ZdlPv>
  312400:	239d      	movs	r3, #157
  312402:	00db      	lsls	r3, r3, #3
  312404:	2200      	movs	r2, #0
  312406:	50e2      	str	r2, [r4, r3]
  312408:	4b19      	ldr	r3, [pc, #100]	(312470 <_ZN9CharacterD1Ev+0xc8>)
  31240a:	58e0      	ldr	r0, [r4, r3]
  31240c:	2800      	cmp	r0, #0
  31240e:	d001      	beq.n	312414 <_ZN9CharacterD1Ev+0x6c>
  312410:	f76f f802 	bl	281418 <_ZdaPv>
  312414:	4b16      	ldr	r3, [pc, #88]	(312470 <_ZN9CharacterD1Ev+0xc8>)
  312416:	2200      	movs	r2, #0
  312418:	50e2      	str	r2, [r4, r3]
  31241a:	3314      	adds	r3, #20
  31241c:	18e0      	adds	r0, r4, r3
  31241e:	f01d fc19 	bl	32fc54 <_ZN14TransformationD1Ev>
  312422:	4a14      	ldr	r2, [pc, #80]	(312474 <_ZN9CharacterD1Ev+0xcc>)
  312424:	23f4      	movs	r3, #244
  312426:	009b      	lsls	r3, r3, #2
  312428:	58aa      	ldr	r2, [r5, r2]
  31242a:	1c20      	adds	r0, r4, #0
  31242c:	302c      	adds	r0, #44
  31242e:	3208      	adds	r2, #8
  312430:	50e2      	str	r2, [r4, r3]
  312432:	f022 fbc5 	bl	334bc0 <_ZN17CharacterAnimatorD2Ev>
  312436:	1c20      	adds	r0, r4, #0
  312438:	f78f ff74 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  31243c:	1c20      	adds	r0, r4, #0
  31243e:	bd70      	pop	{r4, r5, r6, pc}
  312440:	26bc      	movs	r6, #188
  312442:	00b6      	lsls	r6, r6, #2
  312444:	5983      	ldr	r3, [r0, r6]
  312446:	2b00      	cmp	r3, #0
  312448:	d0c3      	beq.n	3123d2 <_ZN9CharacterD1Ev+0x2a>
  31244a:	f76f ffdd 	bl	282408 <_ZN11Application11GetInstanceEv>
  31244e:	4b0a      	ldr	r3, [pc, #40]	(312478 <_ZN9CharacterD1Ev+0xd0>)
  312450:	59a1      	ldr	r1, [r4, r6]
  312452:	58c3      	ldr	r3, [r0, r3]
  312454:	69db      	ldr	r3, [r3, #28]
  312456:	6858      	ldr	r0, [r3, #4]
  312458:	6803      	ldr	r3, [r0, #0]
  31245a:	6e1b      	ldr	r3, [r3, #96]
  31245c:	4798      	blx	r3
  31245e:	e7b8      	b.n	3123d2 <_ZN9CharacterD1Ev+0x2a>
  312460:	003617d4 	.word	0x003617d4
  312464:	00002168 	.word	0x00002168
  312468:	00001e74 	.word	0x00001e74
  31246c:	00002a9c 	.word	0x00002a9c
  312470:	000005dc 	.word	0x000005dc
  312474:	000008ec 	.word	0x000008ec
  312478:	000179bc 	.word	0x000179bc
