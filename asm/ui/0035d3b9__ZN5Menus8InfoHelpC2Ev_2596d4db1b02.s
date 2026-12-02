/* _ZN5Menus8InfoHelpC2Ev
 * Menus::InfoHelp::InfoHelp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68805
 * Address: 0x0035d3b9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68805
 * Status: analysis listing
 */

0035d3b8 <_ZN5Menus8InfoHelpC2Ev>:
  35d3b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  35d3ba:	4c17      	ldr	r4, [pc, #92]	(35d418 <_ZN5Menus8InfoHelpC2Ev+0x60>)
  35d3bc:	4917      	ldr	r1, [pc, #92]	(35d41c <_ZN5Menus8InfoHelpC2Ev+0x64>)
  35d3be:	b085      	sub	sp, #20
  35d3c0:	447c      	add	r4, pc
  35d3c2:	1861      	adds	r1, r4, r1
  35d3c4:	1c05      	adds	r5, r0, #0
  35d3c6:	f7ff fec9 	bl	35d15c <_ZN5Menus5InfosC2EPKc>
  35d3ca:	4b15      	ldr	r3, [pc, #84]	(35d420 <_ZN5Menus8InfoHelpC2Ev+0x68>)
  35d3cc:	a901      	add	r1, sp, #4
  35d3ce:	4f15      	ldr	r7, [pc, #84]	(35d424 <_ZN5Menus8InfoHelpC2Ev+0x6c>)
  35d3d0:	58e3      	ldr	r3, [r4, r3]
  35d3d2:	1c28      	adds	r0, r5, #0
  35d3d4:	305c      	adds	r0, #92
  35d3d6:	3308      	adds	r3, #8
  35d3d8:	602b      	str	r3, [r5, #0]
  35d3da:	2312      	movs	r3, #18
  35d3dc:	9301      	str	r3, [sp, #4]
  35d3de:	230f      	movs	r3, #15
  35d3e0:	604b      	str	r3, [r1, #4]
  35d3e2:	230d      	movs	r3, #13
  35d3e4:	608b      	str	r3, [r1, #8]
  35d3e6:	2203      	movs	r2, #3
  35d3e8:	f7ff fc90 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d3ec:	19e3      	adds	r3, r4, r7
  35d3ee:	6a5b      	ldr	r3, [r3, #36]
  35d3f0:	2b00      	cmp	r3, #0
  35d3f2:	d10d      	bne.n	35d410 <_ZN5Menus8InfoHelpC2Ev+0x58>
  35d3f4:	4b0c      	ldr	r3, [pc, #48]	(35d428 <_ZN5Menus8InfoHelpC2Ev+0x70>)
  35d3f6:	2200      	movs	r2, #0
  35d3f8:	18e3      	adds	r3, r4, r3
  35d3fa:	1c1e      	adds	r6, r3, #0
  35d3fc:	3660      	adds	r6, #96
  35d3fe:	6898      	ldr	r0, [r3, #8]
  35d400:	6859      	ldr	r1, [r3, #4]
  35d402:	330c      	adds	r3, #12
  35d404:	1a41      	subs	r1, r0, r1
  35d406:	1852      	adds	r2, r2, r1
  35d408:	42b3      	cmp	r3, r6
  35d40a:	d1f8      	bne.n	35d3fe <_ZN5Menus8InfoHelpC2Ev+0x46>
  35d40c:	19e4      	adds	r4, r4, r7
  35d40e:	6262      	str	r2, [r4, #36]
  35d410:	b005      	add	sp, #20
  35d412:	1c28      	adds	r0, r5, #0
  35d414:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35d416:	46c0      	nop			(mov r8, r8)
  35d418:	003167c4 	.word	0x003167c4
  35d41c:	fff4fecc 	.word	0xfff4fecc
  35d420:	00001380 	.word	0x00001380
  35d424:	00434e84 	.word	0x00434e84
  35d428:	fff4fcf4 	.word	0xfff4fcf4
