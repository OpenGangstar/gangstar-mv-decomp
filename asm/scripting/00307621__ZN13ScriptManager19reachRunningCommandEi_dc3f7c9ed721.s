/* _ZN13ScriptManager19reachRunningCommandEi
 * ScriptManager::reachRunningCommand(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63011
 * Address: 0x00307621  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63011
 * Status: analysis listing
 */

00307620 <_ZN13ScriptManager19reachRunningCommandEi>:
  307620:	b5f0      	push	{r4, r5, r6, r7, lr}
  307622:	4657      	mov	r7, sl
  307624:	464e      	mov	r6, r9
  307626:	4645      	mov	r5, r8
  307628:	b4e0      	push	{r5, r6, r7}
  30762a:	27be      	movs	r7, #190
  30762c:	00bf      	lsls	r7, r7, #2
  30762e:	4b1f      	ldr	r3, [pc, #124]	(3076ac <_ZN13ScriptManager19reachRunningCommandEi+0x8c>)
  307630:	1c05      	adds	r5, r0, #0
  307632:	491f      	ldr	r1, [pc, #124]	(3076b0 <_ZN13ScriptManager19reachRunningCommandEi+0x90>)
  307634:	59c0      	ldr	r0, [r0, r7]
  307636:	447b      	add	r3, pc
  307638:	1859      	adds	r1, r3, r1
  30763a:	0080      	lsls	r0, r0, #2
  30763c:	2302      	movs	r3, #2
  30763e:	4a1d      	ldr	r2, [pc, #116]	(3076b4 <_ZN13ScriptManager19reachRunningCommandEi+0x94>)
  307640:	f779 ff6e 	bl	281520 <_Z11CustomAllocjPKcii>
  307644:	59eb      	ldr	r3, [r5, r7]
  307646:	4681      	mov	r9, r0
  307648:	2b00      	cmp	r3, #0
  30764a:	dd24      	ble.n	307696 <_ZN13ScriptManager19reachRunningCommandEi+0x76>
  30764c:	2400      	movs	r4, #0
  30764e:	26ba      	movs	r6, #186
  307650:	46a0      	mov	r8, r4
  307652:	00b6      	lsls	r6, r6, #2
  307654:	46ba      	mov	sl, r7
  307656:	59ab      	ldr	r3, [r5, r6]
  307658:	00a7      	lsls	r7, r4, #2
  30765a:	59d8      	ldr	r0, [r3, r7]
  30765c:	f7e0 fa80 	bl	2e7b60 <_ZNK6Script8getStateEv>
  307660:	2802      	cmp	r0, #2
  307662:	d107      	bne.n	307674 <_ZN13ScriptManager19reachRunningCommandEi+0x54>
  307664:	59aa      	ldr	r2, [r5, r6]
  307666:	4641      	mov	r1, r8
  307668:	008b      	lsls	r3, r1, #2
  30766a:	59d2      	ldr	r2, [r2, r7]
  30766c:	4649      	mov	r1, r9
  30766e:	50ca      	str	r2, [r1, r3]
  307670:	2201      	movs	r2, #1
  307672:	4490      	add	r8, r2
  307674:	4651      	mov	r1, sl
  307676:	586b      	ldr	r3, [r5, r1]
  307678:	3401      	adds	r4, #1
  30767a:	42a3      	cmp	r3, r4
  30767c:	dceb      	bgt.n	307656 <_ZN13ScriptManager19reachRunningCommandEi+0x36>
  30767e:	4642      	mov	r2, r8
  307680:	2a00      	cmp	r2, #0
  307682:	d008      	beq.n	307696 <_ZN13ScriptManager19reachRunningCommandEi+0x76>
  307684:	2400      	movs	r4, #0
  307686:	00a3      	lsls	r3, r4, #2
  307688:	4649      	mov	r1, r9
  30768a:	58c8      	ldr	r0, [r1, r3]
  30768c:	3401      	adds	r4, #1
  30768e:	f7e0 f9f9 	bl	2e7a84 <_ZN6Script11nextCommandEv>
  307692:	45a0      	cmp	r8, r4
  307694:	dcf7      	bgt.n	307686 <_ZN13ScriptManager19reachRunningCommandEi+0x66>
  307696:	464a      	mov	r2, r9
  307698:	2a00      	cmp	r2, #0
  30769a:	d002      	beq.n	3076a2 <_ZN13ScriptManager19reachRunningCommandEi+0x82>
  30769c:	4648      	mov	r0, r9
  30769e:	f779 febb 	bl	281418 <_ZdaPv>
  3076a2:	bc1c      	pop	{r2, r3, r4}
  3076a4:	4690      	mov	r8, r2
  3076a6:	4699      	mov	r9, r3
  3076a8:	46a2      	mov	sl, r4
  3076aa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3076ac:	0036c54e 	.word	0x0036c54e
  3076b0:	fff48de8 	.word	0xfff48de8
  3076b4:	000005f1 	.word	0x000005f1
