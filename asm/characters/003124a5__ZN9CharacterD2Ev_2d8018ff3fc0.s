/* _ZN9CharacterD2Ev
 * Character::~Character()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63015
 * Address: 0x003124a5  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63015
 * Status: analysis listing
 */

003124a4 <_ZN9CharacterD2Ev>:
  3124a4:	b570      	push	{r4, r5, r6, lr}
  3124a6:	4d2d      	ldr	r5, [pc, #180]	(31255c <_ZN9CharacterD2Ev+0xb8>)
  3124a8:	4b2d      	ldr	r3, [pc, #180]	(312560 <_ZN9CharacterD2Ev+0xbc>)
  3124aa:	1c04      	adds	r4, r0, #0
  3124ac:	447d      	add	r5, pc
  3124ae:	58eb      	ldr	r3, [r5, r3]
  3124b0:	1c1a      	adds	r2, r3, #0
  3124b2:	3208      	adds	r2, #8
  3124b4:	6002      	str	r2, [r0, #0]
  3124b6:	33a9      	adds	r3, #169
  3124b8:	22f4      	movs	r2, #244
  3124ba:	0092      	lsls	r2, r2, #2
  3124bc:	33ff      	adds	r3, #255
  3124be:	5083      	str	r3, [r0, r2]
  3124c0:	4b28      	ldr	r3, [pc, #160]	(312564 <_ZN9CharacterD2Ev+0xc0>)
  3124c2:	58ea      	ldr	r2, [r5, r3]
  3124c4:	2324      	movs	r3, #36
  3124c6:	5cc3      	ldrb	r3, [r0, r3]
  3124c8:	5cd3      	ldrb	r3, [r2, r3]
  3124ca:	2bff      	cmp	r3, #255
  3124cc:	d036      	beq.n	31253c <_ZN9CharacterD2Ev+0x98>
  3124ce:	23cd      	movs	r3, #205
  3124d0:	00db      	lsls	r3, r3, #3
  3124d2:	58e2      	ldr	r2, [r4, r3]
  3124d4:	2a00      	cmp	r2, #0
  3124d6:	d006      	beq.n	3124e6 <_ZN9CharacterD2Ev+0x42>
  3124d8:	4a23      	ldr	r2, [pc, #140]	(312568 <_ZN9CharacterD2Ev+0xc4>)
  3124da:	58a9      	ldr	r1, [r5, r2]
  3124dc:	2201      	movs	r2, #1
  3124de:	4252      	negs	r2, r2
  3124e0:	600a      	str	r2, [r1, #0]
  3124e2:	2200      	movs	r2, #0
  3124e4:	50e2      	str	r2, [r4, r3]
  3124e6:	239d      	movs	r3, #157
  3124e8:	00db      	lsls	r3, r3, #3
  3124ea:	58e6      	ldr	r6, [r4, r3]
  3124ec:	2e00      	cmp	r6, #0
  3124ee:	d005      	beq.n	3124fc <_ZN9CharacterD2Ev+0x58>
  3124f0:	1c30      	adds	r0, r6, #0
  3124f2:	f7b6 f8ef 	bl	2c86d4 <_ZN12AIControllerD1Ev>
  3124f6:	1c30      	adds	r0, r6, #0
  3124f8:	f76e ff94 	bl	281424 <_ZdlPv>
  3124fc:	239d      	movs	r3, #157
  3124fe:	00db      	lsls	r3, r3, #3
  312500:	2200      	movs	r2, #0
  312502:	50e2      	str	r2, [r4, r3]
  312504:	4b19      	ldr	r3, [pc, #100]	(31256c <_ZN9CharacterD2Ev+0xc8>)
  312506:	58e0      	ldr	r0, [r4, r3]
  312508:	2800      	cmp	r0, #0
  31250a:	d001      	beq.n	312510 <_ZN9CharacterD2Ev+0x6c>
  31250c:	f76e ff84 	bl	281418 <_ZdaPv>
  312510:	4b16      	ldr	r3, [pc, #88]	(31256c <_ZN9CharacterD2Ev+0xc8>)
  312512:	2200      	movs	r2, #0
  312514:	50e2      	str	r2, [r4, r3]
  312516:	3314      	adds	r3, #20
  312518:	18e0      	adds	r0, r4, r3
  31251a:	f01d fb9b 	bl	32fc54 <_ZN14TransformationD1Ev>
  31251e:	4a14      	ldr	r2, [pc, #80]	(312570 <_ZN9CharacterD2Ev+0xcc>)
  312520:	23f4      	movs	r3, #244
  312522:	009b      	lsls	r3, r3, #2
  312524:	58aa      	ldr	r2, [r5, r2]
  312526:	1c20      	adds	r0, r4, #0
  312528:	302c      	adds	r0, #44
  31252a:	3208      	adds	r2, #8
  31252c:	50e2      	str	r2, [r4, r3]
  31252e:	f022 fb47 	bl	334bc0 <_ZN17CharacterAnimatorD2Ev>
  312532:	1c20      	adds	r0, r4, #0
  312534:	f78f fef6 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  312538:	1c20      	adds	r0, r4, #0
  31253a:	bd70      	pop	{r4, r5, r6, pc}
  31253c:	26bc      	movs	r6, #188
  31253e:	00b6      	lsls	r6, r6, #2
  312540:	5983      	ldr	r3, [r0, r6]
  312542:	2b00      	cmp	r3, #0
  312544:	d0c3      	beq.n	3124ce <_ZN9CharacterD2Ev+0x2a>
  312546:	f76f ff5f 	bl	282408 <_ZN11Application11GetInstanceEv>
  31254a:	4b0a      	ldr	r3, [pc, #40]	(312574 <_ZN9CharacterD2Ev+0xd0>)
  31254c:	59a1      	ldr	r1, [r4, r6]
  31254e:	58c3      	ldr	r3, [r0, r3]
  312550:	69db      	ldr	r3, [r3, #28]
  312552:	6858      	ldr	r0, [r3, #4]
  312554:	6803      	ldr	r3, [r0, #0]
  312556:	6e1b      	ldr	r3, [r3, #96]
  312558:	4798      	blx	r3
  31255a:	e7b8      	b.n	3124ce <_ZN9CharacterD2Ev+0x2a>
  31255c:	003616d8 	.word	0x003616d8
  312560:	00002168 	.word	0x00002168
  312564:	00001e74 	.word	0x00001e74
  312568:	00002a9c 	.word	0x00002a9c
  31256c:	000005dc 	.word	0x000005dc
  312570:	000008ec 	.word	0x000008ec
  312574:	000179bc 	.word	0x000179bc
