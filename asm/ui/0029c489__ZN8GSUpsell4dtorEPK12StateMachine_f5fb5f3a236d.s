/* _ZN8GSUpsell4dtorEPK12StateMachine
 * GSUpsell::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71819
 * Address: 0x0029c489  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSUpsell
 * Source file candidate: GSUpsell.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71819
 * Status: analysis listing
 */

0029c488 <_ZN8GSUpsell4dtorEPK12StateMachine>:
  29c488:	b510      	push	{r4, lr}
  29c48a:	4b04      	ldr	r3, [pc, #16]	(29c49c <_ZN8GSUpsell4dtorEPK12StateMachine+0x14>)
  29c48c:	4a04      	ldr	r2, [pc, #16]	(29c4a0 <_ZN8GSUpsell4dtorEPK12StateMachine+0x18>)
  29c48e:	447b      	add	r3, pc
  29c490:	589b      	ldr	r3, [r3, r2]
  29c492:	6818      	ldr	r0, [r3, #0]
  29c494:	f0ca fed2 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29c498:	bd10      	pop	{r4, pc}
  29c49a:	46c0      	nop			(mov r8, r8)
  29c49c:	003d76f6 	.word	0x003d76f6
  29c4a0:	00000554 	.word	0x00000554
