/* _ZN15GSCarRentalMenu4dtorEPK12StateMachine
 * GSCarRentalMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58224
 * Address: 0x002992b5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: GSCarRentalMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58224
 * Status: analysis listing
 */

002992b4 <_ZN15GSCarRentalMenu4dtorEPK12StateMachine>:
  2992b4:	b510      	push	{r4, lr}
  2992b6:	f0bc fe11 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2992ba:	4c09      	ldr	r4, [pc, #36]	(2992e0 <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0x2c>)
  2992bc:	f0bb fd64 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  2992c0:	4b08      	ldr	r3, [pc, #32]	(2992e4 <_ZN15GSCarRentalMenu4dtorEPK12StateMachine+0x30>)
  2992c2:	447c      	add	r4, pc
  2992c4:	58e3      	ldr	r3, [r4, r3]
  2992c6:	681c      	ldr	r4, [r3, #0]
  2992c8:	1c20      	adds	r0, r4, #0
  2992ca:	f01c f9ff 	bl	2b56cc <_ZN11CHudManager4showEv>
  2992ce:	f06f fd5b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2992d2:	f06d fd0d 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  2992d6:	1c20      	adds	r0, r4, #0
  2992d8:	f01c faac 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  2992dc:	bd10      	pop	{r4, pc}
  2992de:	46c0      	nop			(mov r8, r8)
  2992e0:	003da8c2 	.word	0x003da8c2
  2992e4:	000034a4 	.word	0x000034a4
