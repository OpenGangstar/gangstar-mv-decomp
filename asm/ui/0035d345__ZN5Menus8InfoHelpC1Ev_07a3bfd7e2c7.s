/* _ZN5Menus8InfoHelpC1Ev
 * Menus::InfoHelp::InfoHelp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60157
 * Address: 0x0035d345  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60157
 * Status: analysis listing
 */

0035d344 <_ZN5Menus8InfoHelpC1Ev>:
  35d344:	b5f0      	push	{r4, r5, r6, r7, lr}
  35d346:	4c17      	ldr	r4, [pc, #92]	(35d3a4 <_ZN5Menus8InfoHelpC1Ev+0x60>)
  35d348:	4917      	ldr	r1, [pc, #92]	(35d3a8 <_ZN5Menus8InfoHelpC1Ev+0x64>)
  35d34a:	b085      	sub	sp, #20
  35d34c:	447c      	add	r4, pc
  35d34e:	1861      	adds	r1, r4, r1
  35d350:	1c05      	adds	r5, r0, #0
  35d352:	f7ff ff03 	bl	35d15c <_ZN5Menus5InfosC2EPKc>
  35d356:	4b15      	ldr	r3, [pc, #84]	(35d3ac <_ZN5Menus8InfoHelpC1Ev+0x68>)
  35d358:	a901      	add	r1, sp, #4
  35d35a:	4f15      	ldr	r7, [pc, #84]	(35d3b0 <_ZN5Menus8InfoHelpC1Ev+0x6c>)
  35d35c:	58e3      	ldr	r3, [r4, r3]
  35d35e:	1c28      	adds	r0, r5, #0
  35d360:	305c      	adds	r0, #92
  35d362:	3308      	adds	r3, #8
  35d364:	602b      	str	r3, [r5, #0]
  35d366:	2312      	movs	r3, #18
  35d368:	9301      	str	r3, [sp, #4]
  35d36a:	230f      	movs	r3, #15
  35d36c:	604b      	str	r3, [r1, #4]
  35d36e:	230d      	movs	r3, #13
  35d370:	608b      	str	r3, [r1, #8]
  35d372:	2203      	movs	r2, #3
  35d374:	f7ff fcca 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d378:	19e3      	adds	r3, r4, r7
  35d37a:	6a5b      	ldr	r3, [r3, #36]
  35d37c:	2b00      	cmp	r3, #0
  35d37e:	d10d      	bne.n	35d39c <_ZN5Menus8InfoHelpC1Ev+0x58>
  35d380:	4b0c      	ldr	r3, [pc, #48]	(35d3b4 <_ZN5Menus8InfoHelpC1Ev+0x70>)
  35d382:	2200      	movs	r2, #0
  35d384:	18e3      	adds	r3, r4, r3
  35d386:	1c1e      	adds	r6, r3, #0
  35d388:	3660      	adds	r6, #96
  35d38a:	6898      	ldr	r0, [r3, #8]
  35d38c:	6859      	ldr	r1, [r3, #4]
  35d38e:	330c      	adds	r3, #12
  35d390:	1a41      	subs	r1, r0, r1
  35d392:	1852      	adds	r2, r2, r1
  35d394:	42b3      	cmp	r3, r6
  35d396:	d1f8      	bne.n	35d38a <_ZN5Menus8InfoHelpC1Ev+0x46>
  35d398:	19e4      	adds	r4, r4, r7
  35d39a:	6262      	str	r2, [r4, #36]
  35d39c:	b005      	add	sp, #20
  35d39e:	1c28      	adds	r0, r5, #0
  35d3a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35d3a2:	46c0      	nop			(mov r8, r8)
  35d3a4:	00316838 	.word	0x00316838
  35d3a8:	fff4fecc 	.word	0xfff4fecc
  35d3ac:	00001380 	.word	0x00001380
  35d3b0:	00434e84 	.word	0x00434e84
  35d3b4:	fff4fcf4 	.word	0xfff4fcf4
