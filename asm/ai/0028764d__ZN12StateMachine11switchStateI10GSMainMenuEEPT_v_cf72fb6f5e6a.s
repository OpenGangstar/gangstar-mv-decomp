/* _ZN12StateMachine11switchStateI10GSMainMenuEEPT_v
 * GSMainMenu* StateMachine::switchState<GSMainMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65675
 * Address: 0x0028764d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65675
 * Status: analysis listing
 */

0028764c <_ZN12StateMachine11switchStateI10GSMainMenuEEPT_v>:
  28764c:	b570      	push	{r4, r5, r6, lr}
  28764e:	4b09      	ldr	r3, [pc, #36]	(287674 <_ZN12StateMachine11switchStateI10GSMainMenuEEPT_v+0x28>)
  287650:	4909      	ldr	r1, [pc, #36]	(287678 <_ZN12StateMachine11switchStateI10GSMainMenuEEPT_v+0x2c>)
  287652:	1c05      	adds	r5, r0, #0
  287654:	447b      	add	r3, pc
  287656:	1859      	adds	r1, r3, r1
  287658:	2257      	movs	r2, #87
  28765a:	2014      	movs	r0, #20
  28765c:	2301      	movs	r3, #1
  28765e:	f7f9 ff5f 	bl	281520 <_Z11CustomAllocjPKcii>
  287662:	1c04      	adds	r4, r0, #0
  287664:	f013 feb8 	bl	29b3d8 <_ZN10GSMainMenuC1Ev>
  287668:	1c28      	adds	r0, r5, #0
  28766a:	1c21      	adds	r1, r4, #0
  28766c:	f006 ff38 	bl	28e4e0 <_ZN12StateMachine12_switchStateEP9StateBase>
  287670:	1c20      	adds	r0, r4, #0
  287672:	bd70      	pop	{r4, r5, r6, pc}
  287674:	003ec530 	.word	0x003ec530
  287678:	fff43b54 	.word	0xfff43b54
