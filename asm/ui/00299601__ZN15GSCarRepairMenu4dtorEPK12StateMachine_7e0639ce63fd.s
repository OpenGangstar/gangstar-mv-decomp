/* _ZN15GSCarRepairMenu4dtorEPK12StateMachine
 * GSCarRepairMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46060
 * Address: 0x00299601  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRepairMenu
 * Source file candidate: GSCarRepairMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46060
 * Status: analysis listing
 */

00299600 <_ZN15GSCarRepairMenu4dtorEPK12StateMachine>:
  299600:	b510      	push	{r4, lr}
  299602:	f0bc fc6b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299606:	4c07      	ldr	r4, [pc, #28]	(299624 <_ZN15GSCarRepairMenu4dtorEPK12StateMachine+0x24>)
  299608:	f0bb fbbe 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29960c:	4b06      	ldr	r3, [pc, #24]	(299628 <_ZN15GSCarRepairMenu4dtorEPK12StateMachine+0x28>)
  29960e:	447c      	add	r4, pc
  299610:	58e3      	ldr	r3, [r4, r3]
  299612:	6818      	ldr	r0, [r3, #0]
  299614:	f01c f85a 	bl	2b56cc <_ZN11CHudManager4showEv>
  299618:	f06f fbb6 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  29961c:	f06d fb68 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  299620:	bd10      	pop	{r4, pc}
  299622:	46c0      	nop			(mov r8, r8)
  299624:	003da576 	.word	0x003da576
  299628:	000034a4 	.word	0x000034a4
