/* _ZN14GSGameloftLogo4dtorEPK12StateMachine
 * GSGameloftLogo::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52696
 * Address: 0x0029a0f1  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSGameloftLogo
 * Source file candidate: GSGameloftLogo.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52696
 * Status: analysis listing
 */

0029a0f0 <_ZN14GSGameloftLogo4dtorEPK12StateMachine>:
  29a0f0:	b510      	push	{r4, lr}
  29a0f2:	1c04      	adds	r4, r0, #0
  29a0f4:	6840      	ldr	r0, [r0, #4]
  29a0f6:	2800      	cmp	r0, #0
  29a0f8:	d002      	beq.n	29a100 <_ZN14GSGameloftLogo4dtorEPK12StateMachine+0x10>
  29a0fa:	6803      	ldr	r3, [r0, #0]
  29a0fc:	685b      	ldr	r3, [r3, #4]
  29a0fe:	4798      	blx	r3
  29a100:	2300      	movs	r3, #0
  29a102:	6063      	str	r3, [r4, #4]
  29a104:	bd10      	pop	{r4, pc}
