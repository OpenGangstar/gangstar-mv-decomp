/* _ZN14ScriptCommands6CamSet5setupEv
 * ScriptCommands::CamSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58018
 * Address: 0x002f24d5  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58018
 * Status: analysis listing
 */

002f24d4 <_ZN14ScriptCommands6CamSet5setupEv>:
  2f24d4:	b570      	push	{r4, r5, r6, lr}
  2f24d6:	6845      	ldr	r5, [r0, #4]
  2f24d8:	b082      	sub	sp, #8
  2f24da:	1c04      	adds	r4, r0, #0
  2f24dc:	6941      	ldr	r1, [r0, #20]
  2f24de:	1c28      	adds	r0, r5, #0
  2f24e0:	f7f5 fcca 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f24e4:	6168      	str	r0, [r5, #20]
  2f24e6:	6860      	ldr	r0, [r4, #4]
  2f24e8:	69e1      	ldr	r1, [r4, #28]
  2f24ea:	6943      	ldr	r3, [r0, #20]
  2f24ec:	1c1d      	adds	r5, r3, #0
  2f24ee:	1e5a      	subs	r2, r3, #1
  2f24f0:	4193      	sbcs	r3, r2
  2f24f2:	425b      	negs	r3, r3
  2f24f4:	3d2c      	subs	r5, #44
  2f24f6:	401d      	ands	r5, r3
  2f24f8:	f7f5 fcbe 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f24fc:	1c06      	adds	r6, r0, #0
  2f24fe:	f05e fcb5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2f2502:	6205      	str	r5, [r0, #32]
  2f2504:	f05e fcb2 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2f2508:	1c05      	adds	r5, r0, #0
  2f250a:	6a20      	ldr	r0, [r4, #32]
  2f250c:	f78c ec40 	blx	27ed90 <_stack+0x1fed90>
  2f2510:	4906      	ldr	r1, [pc, #24]	(2f252c <_ZN14ScriptCommands6CamSet5setupEv+0x58>)
  2f2512:	f78c edd0 	blx	27f0b4 <_stack+0x1ff0b4>
  2f2516:	2200      	movs	r2, #0
  2f2518:	1c03      	adds	r3, r0, #0
  2f251a:	9200      	str	r2, [sp, #0]
  2f251c:	1c28      	adds	r0, r5, #0
  2f251e:	1c32      	adds	r2, r6, #0
  2f2520:	2103      	movs	r1, #3
  2f2522:	f05e fa41 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2f2526:	b002      	add	sp, #8
  2f2528:	bd70      	pop	{r4, r5, r6, pc}
  2f252a:	46c0      	nop			(mov r8, r8)
  2f252c:	447a0000 	.word	0x447a0000
