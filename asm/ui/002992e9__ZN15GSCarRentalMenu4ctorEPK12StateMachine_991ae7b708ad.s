/* _ZN15GSCarRentalMenu4ctorEPK12StateMachine
 * GSCarRentalMenu::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56679
 * Address: 0x002992e9  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: GSCarRentalMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56679
 * Status: analysis listing
 */

002992e8 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine>:
  2992e8:	b570      	push	{r4, r5, r6, lr}
  2992ea:	4c13      	ldr	r4, [pc, #76]	(299338 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0x50>)
  2992ec:	4b13      	ldr	r3, [pc, #76]	(29933c <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0x54>)
  2992ee:	447c      	add	r4, pc
  2992f0:	58e3      	ldr	r3, [r4, r3]
  2992f2:	6818      	ldr	r0, [r3, #0]
  2992f4:	6803      	ldr	r3, [r0, #0]
  2992f6:	6a1b      	ldr	r3, [r3, #32]
  2992f8:	4798      	blx	r3
  2992fa:	4b11      	ldr	r3, [pc, #68]	(299340 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0x58>)
  2992fc:	58e3      	ldr	r3, [r4, r3]
  2992fe:	6818      	ldr	r0, [r3, #0]
  299300:	f0cd ff9c 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  299304:	f06f fd40 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299308:	f06e f896 	bl	307438 <_ZN13ScriptManager5pauseEv>
  29930c:	4b0d      	ldr	r3, [pc, #52]	(299344 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0x5c>)
  29930e:	58e3      	ldr	r3, [r4, r3]
  299310:	681d      	ldr	r5, [r3, #0]
  299312:	1c28      	adds	r0, r5, #0
  299314:	f01c f9ee 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  299318:	f0bc fde0 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29931c:	f0bb fd44 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  299320:	f0bc fddc 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299324:	4908      	ldr	r1, [pc, #32]	(299348 <_ZN15GSCarRentalMenu4ctorEPK12StateMachine+0x60>)
  299326:	2200      	movs	r2, #0
  299328:	1861      	adds	r1, r4, r1
  29932a:	f0bc f89b 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  29932e:	1c28      	adds	r0, r5, #0
  299330:	f01c fa86 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  299334:	bd70      	pop	{r4, r5, r6, pc}
  299336:	46c0      	nop			(mov r8, r8)
  299338:	003da896 	.word	0x003da896
  29933c:	00002844 	.word	0x00002844
  299340:	00000554 	.word	0x00000554
  299344:	000034a4 	.word	0x000034a4
  299348:	fff44bec 	.word	0xfff44bec
