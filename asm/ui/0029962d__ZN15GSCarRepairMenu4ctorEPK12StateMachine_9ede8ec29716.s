/* _ZN15GSCarRepairMenu4ctorEPK12StateMachine
 * GSCarRepairMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53078
 * Address: 0x0029962d  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRepairMenu
 * Source file candidate: GSCarRepairMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53078
 * Status: analysis listing
 */

0029962c <_ZN15GSCarRepairMenu4ctorEPK12StateMachine>:
  29962c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29962e:	4c20      	ldr	r4, [pc, #128]	(2996b0 <_ZN15GSCarRepairMenu4ctorEPK12StateMachine+0x84>)
  299630:	4b20      	ldr	r3, [pc, #128]	(2996b4 <_ZN15GSCarRepairMenu4ctorEPK12StateMachine+0x88>)
  299632:	1c05      	adds	r5, r0, #0
  299634:	447c      	add	r4, pc
  299636:	58e3      	ldr	r3, [r4, r3]
  299638:	4f1f      	ldr	r7, [pc, #124]	(2996b8 <_ZN15GSCarRepairMenu4ctorEPK12StateMachine+0x8c>)
  29963a:	6818      	ldr	r0, [r3, #0]
  29963c:	f0cd fdfe 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  299640:	f06f fba2 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299644:	f06d fef8 	bl	307438 <_ZN13ScriptManager5pauseEv>
  299648:	4b1c      	ldr	r3, [pc, #112]	(2996bc <_ZN15GSCarRepairMenu4ctorEPK12StateMachine+0x90>)
  29964a:	19e7      	adds	r7, r4, r7
  29964c:	58e3      	ldr	r3, [r4, r3]
  29964e:	6818      	ldr	r0, [r3, #0]
  299650:	f01c f850 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  299654:	f0bc fc42 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299658:	f0bb f98e 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29965c:	6128      	str	r0, [r5, #16]
  29965e:	f0bc fc3d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299662:	f0bb fba1 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  299666:	f0bc fc39 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29966a:	1c39      	adds	r1, r7, #0
  29966c:	f0bb fe5a 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  299670:	4913      	ldr	r1, [pc, #76]	(2996c0 <_ZN15GSCarRepairMenu4ctorEPK12StateMachine+0x94>)
  299672:	1c06      	adds	r6, r0, #0
  299674:	f0bf fc42 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  299678:	f0bc fc30 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29967c:	f0bb f93e 	bl	3548fc <_ZNK11MenuManager13getRepairCostEv>
  299680:	1c01      	adds	r1, r0, #0
  299682:	1c30      	adds	r0, r6, #0
  299684:	f0bf fbd2 	bl	358e2c <_ZN5Menus14ConfirmPayment8SetPriceEi>
  299688:	f0bc fc28 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29968c:	1c39      	adds	r1, r7, #0
  29968e:	2200      	movs	r2, #0
  299690:	f0bb fee8 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  299694:	4b0b      	ldr	r3, [pc, #44]	(2996c4 <_ZN15GSCarRepairMenu4ctorEPK12StateMachine+0x98>)
  299696:	58e3      	ldr	r3, [r4, r3]
  299698:	6818      	ldr	r0, [r3, #0]
  29969a:	6803      	ldr	r3, [r0, #0]
  29969c:	6c5b      	ldr	r3, [r3, #68]
  29969e:	4798      	blx	r3
  2996a0:	6168      	str	r0, [r5, #20]
  2996a2:	2800      	cmp	r0, #0
  2996a4:	d003      	beq.n	2996ae <_ZN15GSCarRepairMenu4ctorEPK12StateMachine+0x82>
  2996a6:	6802      	ldr	r2, [r0, #0]
  2996a8:	23a4      	movs	r3, #164
  2996aa:	58d3      	ldr	r3, [r2, r3]
  2996ac:	4798      	blx	r3
  2996ae:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2996b0:	003da550 	.word	0x003da550
  2996b4:	00000554 	.word	0x00000554
  2996b8:	fff44cec 	.word	0xfff44cec
  2996bc:	000034a4 	.word	0x000034a4
  2996c0:	00003023 	.word	0x00003023
  2996c4:	00002844 	.word	0x00002844
