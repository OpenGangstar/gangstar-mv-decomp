/* _ZN14ScriptCommands14StoryWaitPhoto3endEv
 * ScriptCommands::StoryWaitPhoto::end()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71665
 * Address: 0x002f2419  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71665
 * Status: analysis listing
 */

002f2418 <_ZN14ScriptCommands14StoryWaitPhoto3endEv>:
  2f2418:	b530      	push	{r4, r5, lr}
  2f241a:	1c03      	adds	r3, r0, #0
  2f241c:	6959      	ldr	r1, [r3, #20]
  2f241e:	b083      	sub	sp, #12
  2f2420:	6840      	ldr	r0, [r0, #4]
  2f2422:	f7f5 fd29 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2426:	2101      	movs	r1, #1
  2f2428:	1c05      	adds	r5, r0, #0
  2f242a:	4249      	negs	r1, r1
  2f242c:	f7af fc50 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f2430:	2100      	movs	r1, #0
  2f2432:	2201      	movs	r2, #1
  2f2434:	1c28      	adds	r0, r5, #0
  2f2436:	f7c4 fa81 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f243a:	f063 fd4f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f243e:	2201      	movs	r2, #1
  2f2440:	2300      	movs	r3, #0
  2f2442:	4c13      	ldr	r4, [pc, #76]	(2f2490 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x78>)
  2f2444:	2111      	movs	r1, #17
  2f2446:	4252      	negs	r2, r2
  2f2448:	f062 ff14 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2f244c:	4b11      	ldr	r3, [pc, #68]	(2f2494 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x7c>)
  2f244e:	447c      	add	r4, pc
  2f2450:	58e4      	ldr	r4, [r4, r3]
  2f2452:	6820      	ldr	r0, [r4, #0]
  2f2454:	6803      	ldr	r3, [r0, #0]
  2f2456:	695b      	ldr	r3, [r3, #20]
  2f2458:	4798      	blx	r3
  2f245a:	2800      	cmp	r0, #0
  2f245c:	d015      	beq.n	2f248a <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x72>
  2f245e:	f78f ffd3 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f2462:	4b0d      	ldr	r3, [pc, #52]	(2f2498 <_ZN14ScriptCommands14StoryWaitPhoto3endEv+0x80>)
  2f2464:	2101      	movs	r1, #1
  2f2466:	2200      	movs	r2, #0
  2f2468:	58c0      	ldr	r0, [r0, r3]
  2f246a:	f7ce ff03 	bl	2c1274 <_ZN15CControlManager11exitSnipingEbb>
  2f246e:	f05e fcfd 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2f2472:	6823      	ldr	r3, [r4, #0]
  2f2474:	1d1a      	adds	r2, r3, #4
  2f2476:	1e59      	subs	r1, r3, #1
  2f2478:	418b      	sbcs	r3, r1
  2f247a:	425b      	negs	r3, r3
  2f247c:	401a      	ands	r2, r3
  2f247e:	2300      	movs	r3, #0
  2f2480:	9300      	str	r3, [sp, #0]
  2f2482:	2100      	movs	r1, #0
  2f2484:	2300      	movs	r3, #0
  2f2486:	f05e fa8f 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2f248a:	b003      	add	sp, #12
  2f248c:	bd30      	pop	{r4, r5, pc}
  2f248e:	46c0      	nop			(mov r8, r8)
  2f2490:	00381736 	.word	0x00381736
  2f2494:	00002844 	.word	0x00002844
  2f2498:	000179e4 	.word	0x000179e4
