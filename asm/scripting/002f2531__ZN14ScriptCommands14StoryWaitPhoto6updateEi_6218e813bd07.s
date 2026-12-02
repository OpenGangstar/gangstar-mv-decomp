/* _ZN14ScriptCommands14StoryWaitPhoto6updateEi
 * ScriptCommands::StoryWaitPhoto::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49464
 * Address: 0x002f2531  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49464
 * Status: analysis listing
 */

002f2530 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi>:
  2f2530:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2f2532:	4b44      	ldr	r3, [pc, #272]	(2f2644 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x114>)
  2f2534:	4a44      	ldr	r2, [pc, #272]	(2f2648 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x118>)
  2f2536:	1c04      	adds	r4, r0, #0
  2f2538:	447b      	add	r3, pc
  2f253a:	589b      	ldr	r3, [r3, r2]
  2f253c:	1c0e      	adds	r6, r1, #0
  2f253e:	6818      	ldr	r0, [r3, #0]
  2f2540:	6803      	ldr	r3, [r0, #0]
  2f2542:	6c9b      	ldr	r3, [r3, #72]
  2f2544:	4798      	blx	r3
  2f2546:	69a3      	ldr	r3, [r4, #24]
  2f2548:	6862      	ldr	r2, [r4, #4]
  2f254a:	1c05      	adds	r5, r0, #0
  2f254c:	1b9b      	subs	r3, r3, r6
  2f254e:	61a3      	str	r3, [r4, #24]
  2f2550:	6956      	ldr	r6, [r2, #20]
  2f2552:	2220      	movs	r2, #32
  2f2554:	5ca2      	ldrb	r2, [r4, r2]
  2f2556:	2a00      	cmp	r2, #0
  2f2558:	d10a      	bne.n	2f2570 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x40>
  2f255a:	2800      	cmp	r0, #0
  2f255c:	d003      	beq.n	2f2566 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x36>
  2f255e:	f7d2 ffe1 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2f2562:	280f      	cmp	r0, #15
  2f2564:	d02b      	beq.n	2f25be <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x8e>
  2f2566:	4b39      	ldr	r3, [pc, #228]	(2f264c <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x11c>)
  2f2568:	58f3      	ldr	r3, [r6, r3]
  2f256a:	03da      	lsls	r2, r3, #15
  2f256c:	d404      	bmi.n	2f2578 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x48>
  2f256e:	69a3      	ldr	r3, [r4, #24]
  2f2570:	2000      	movs	r0, #0
  2f2572:	2b00      	cmp	r3, #0
  2f2574:	dd11      	ble.n	2f259a <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x6a>
  2f2576:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2f2578:	23fa      	movs	r3, #250
  2f257a:	00db      	lsls	r3, r3, #3
  2f257c:	61a3      	str	r3, [r4, #24]
  2f257e:	f063 fcad 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f2582:	2111      	movs	r1, #17
  2f2584:	4a32      	ldr	r2, [pc, #200]	(2f2650 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x120>)
  2f2586:	2300      	movs	r3, #0
  2f2588:	f062 fe74 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2f258c:	2201      	movs	r2, #1
  2f258e:	2320      	movs	r3, #32
  2f2590:	54e2      	strb	r2, [r4, r3]
  2f2592:	1c20      	adds	r0, r4, #0
  2f2594:	f7ff ff40 	bl	2f2418 <_ZN14ScriptCommands14StoryWaitPhoto3endEv>
  2f2598:	e7e9      	b.n	2f256e <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x3e>
  2f259a:	f063 fc9f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f259e:	2201      	movs	r2, #1
  2f25a0:	2300      	movs	r3, #0
  2f25a2:	2111      	movs	r1, #17
  2f25a4:	4252      	negs	r2, r2
  2f25a6:	f062 fe65 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2f25aa:	2320      	movs	r3, #32
  2f25ac:	5ce3      	ldrb	r3, [r4, r3]
  2f25ae:	2001      	movs	r0, #1
  2f25b0:	2b00      	cmp	r3, #0
  2f25b2:	d1e0      	bne.n	2f2576 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x46>
  2f25b4:	23fa      	movs	r3, #250
  2f25b6:	00db      	lsls	r3, r3, #3
  2f25b8:	61a3      	str	r3, [r4, #24]
  2f25ba:	2000      	movs	r0, #0
  2f25bc:	e7db      	b.n	2f2576 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x46>
  2f25be:	1c28      	adds	r0, r5, #0
  2f25c0:	69e7      	ldr	r7, [r4, #28]
  2f25c2:	f7d2 ffb7 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2f25c6:	4287      	cmp	r7, r0
  2f25c8:	d0cd      	beq.n	2f2566 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x36>
  2f25ca:	23fa      	movs	r3, #250
  2f25cc:	00db      	lsls	r3, r3, #3
  2f25ce:	61a3      	str	r3, [r4, #24]
  2f25d0:	4b1e      	ldr	r3, [pc, #120]	(2f264c <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x11c>)
  2f25d2:	58f3      	ldr	r3, [r6, r3]
  2f25d4:	035a      	lsls	r2, r3, #13
  2f25d6:	d41d      	bmi.n	2f2614 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0xe4>
  2f25d8:	039a      	lsls	r2, r3, #14
  2f25da:	d423      	bmi.n	2f2624 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0xf4>
  2f25dc:	031a      	lsls	r2, r3, #12
  2f25de:	d429      	bmi.n	2f2634 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x104>
  2f25e0:	02da      	lsls	r2, r3, #11
  2f25e2:	d40f      	bmi.n	2f2604 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0xd4>
  2f25e4:	f063 fc7a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f25e8:	2111      	movs	r1, #17
  2f25ea:	4a1a      	ldr	r2, [pc, #104]	(2f2654 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x124>)
  2f25ec:	2300      	movs	r3, #0
  2f25ee:	f062 fe41 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2f25f2:	1c28      	adds	r0, r5, #0
  2f25f4:	f7d2 ff9e 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2f25f8:	4b14      	ldr	r3, [pc, #80]	(2f264c <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x11c>)
  2f25fa:	61e0      	str	r0, [r4, #28]
  2f25fc:	58f3      	ldr	r3, [r6, r3]
  2f25fe:	03da      	lsls	r2, r3, #15
  2f2600:	d5b5      	bpl.n	2f256e <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x3e>
  2f2602:	e7b9      	b.n	2f2578 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x48>
  2f2604:	f063 fc6a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f2608:	2111      	movs	r1, #17
  2f260a:	4a13      	ldr	r2, [pc, #76]	(2f2658 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x128>)
  2f260c:	2300      	movs	r3, #0
  2f260e:	f062 fe31 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2f2612:	e7ee      	b.n	2f25f2 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0xc2>
  2f2614:	f063 fc62 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f2618:	2111      	movs	r1, #17
  2f261a:	4a10      	ldr	r2, [pc, #64]	(2f265c <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x12c>)
  2f261c:	2300      	movs	r3, #0
  2f261e:	f062 fe29 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2f2622:	e7e6      	b.n	2f25f2 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0xc2>
  2f2624:	f063 fc5a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f2628:	2111      	movs	r1, #17
  2f262a:	4a0d      	ldr	r2, [pc, #52]	(2f2660 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x130>)
  2f262c:	2300      	movs	r3, #0
  2f262e:	f062 fe21 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2f2632:	e7de      	b.n	2f25f2 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0xc2>
  2f2634:	f063 fc52 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f2638:	2111      	movs	r1, #17
  2f263a:	4a0a      	ldr	r2, [pc, #40]	(2f2664 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0x134>)
  2f263c:	2300      	movs	r3, #0
  2f263e:	f062 fe19 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2f2642:	e7d6      	b.n	2f25f2 <_ZN14ScriptCommands14StoryWaitPhoto6updateEi+0xc2>
  2f2644:	0038164c 	.word	0x0038164c
  2f2648:	00002844 	.word	0x00002844
  2f264c:	000006fc 	.word	0x000006fc
  2f2650:	00003060 	.word	0x00003060
  2f2654:	00003061 	.word	0x00003061
  2f2658:	00003064 	.word	0x00003064
  2f265c:	00003062 	.word	0x00003062
  2f2660:	00003065 	.word	0x00003065
  2f2664:	00003063 	.word	0x00003063
