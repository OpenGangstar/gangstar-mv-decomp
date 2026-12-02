/* _ZN14ScriptCommands10CamDefault4skipEv
 * ScriptCommands::CamDefault::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71684
 * Address: 0x002fa4f5  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71684
 * Status: analysis listing
 */

002fa4f4 <_ZN14ScriptCommands10CamDefault4skipEv>:
  2fa4f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fa4f6:	4647      	mov	r7, r8
  2fa4f8:	b480      	push	{r7}
  2fa4fa:	b082      	sub	sp, #8
  2fa4fc:	f056 fcb6 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2fa500:	4c21      	ldr	r4, [pc, #132]	(2fa588 <_ZN14ScriptCommands10CamDefault4skipEv+0x94>)
  2fa502:	4f22      	ldr	r7, [pc, #136]	(2fa58c <_ZN14ScriptCommands10CamDefault4skipEv+0x98>)
  2fa504:	2300      	movs	r3, #0
  2fa506:	447c      	add	r4, pc
  2fa508:	59e6      	ldr	r6, [r4, r7]
  2fa50a:	6203      	str	r3, [r0, #32]
  2fa50c:	4698      	mov	r8, r3
  2fa50e:	6830      	ldr	r0, [r6, #0]
  2fa510:	6803      	ldr	r3, [r0, #0]
  2fa512:	6c5b      	ldr	r3, [r3, #68]
  2fa514:	4798      	blx	r3
  2fa516:	1e05      	subs	r5, r0, #0
  2fa518:	d004      	beq.n	2fa524 <_ZN14ScriptCommands10CamDefault4skipEv+0x30>
  2fa51a:	1c28      	adds	r0, r5, #0
  2fa51c:	f7a5 f900 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2fa520:	2800      	cmp	r0, #0
  2fa522:	d112      	bne.n	2fa54a <_ZN14ScriptCommands10CamDefault4skipEv+0x56>
  2fa524:	f056 fca2 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2fa528:	59e3      	ldr	r3, [r4, r7]
  2fa52a:	681b      	ldr	r3, [r3, #0]
  2fa52c:	1d1a      	adds	r2, r3, #4
  2fa52e:	1e59      	subs	r1, r3, #1
  2fa530:	418b      	sbcs	r3, r1
  2fa532:	425b      	negs	r3, r3
  2fa534:	401a      	ands	r2, r3
  2fa536:	2300      	movs	r3, #0
  2fa538:	9300      	str	r3, [sp, #0]
  2fa53a:	2100      	movs	r1, #0
  2fa53c:	2300      	movs	r3, #0
  2fa53e:	f056 fa33 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2fa542:	b002      	add	sp, #8
  2fa544:	bc04      	pop	{r2}
  2fa546:	4690      	mov	r8, r2
  2fa548:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fa54a:	6830      	ldr	r0, [r6, #0]
  2fa54c:	3004      	adds	r0, #4
  2fa54e:	f794 f8ff 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fa552:	2800      	cmp	r0, #0
  2fa554:	d0e6      	beq.n	2fa524 <_ZN14ScriptCommands10CamDefault4skipEv+0x30>
  2fa556:	1c28      	adds	r0, r5, #0
  2fa558:	f7a3 ffc8 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2fa55c:	1e04      	subs	r4, r0, #0
  2fa55e:	d009      	beq.n	2fa574 <_ZN14ScriptCommands10CamDefault4skipEv+0x80>
  2fa560:	f056 fc84 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2fa564:	4643      	mov	r3, r8
  2fa566:	9300      	str	r3, [sp, #0]
  2fa568:	2102      	movs	r1, #2
  2fa56a:	1c2a      	adds	r2, r5, #0
  2fa56c:	2300      	movs	r3, #0
  2fa56e:	f056 fa1b 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2fa572:	e7e6      	b.n	2fa542 <_ZN14ScriptCommands10CamDefault4skipEv+0x4e>
  2fa574:	f056 fc7a 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2fa578:	2101      	movs	r1, #1
  2fa57a:	1c2a      	adds	r2, r5, #0
  2fa57c:	2300      	movs	r3, #0
  2fa57e:	9400      	str	r4, [sp, #0]
  2fa580:	f056 fa12 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2fa584:	e7dd      	b.n	2fa542 <_ZN14ScriptCommands10CamDefault4skipEv+0x4e>
  2fa586:	46c0      	nop			(mov r8, r8)
  2fa588:	0037967e 	.word	0x0037967e
  2fa58c:	00002844 	.word	0x00002844
