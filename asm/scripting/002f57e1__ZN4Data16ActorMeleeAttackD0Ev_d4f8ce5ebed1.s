/* _ZN4Data16ActorMeleeAttackD0Ev
 * Data::ActorMeleeAttack::~ActorMeleeAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53260
 * Address: 0x002f57e1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53260
 * Status: analysis listing
 */

002f57e0 <_ZN4Data16ActorMeleeAttackD0Ev>:
  2f57e0:	b510      	push	{r4, lr}
  2f57e2:	4b08      	ldr	r3, [pc, #32]	(2f5804 <_ZN4Data16ActorMeleeAttackD0Ev+0x24>)
  2f57e4:	4a08      	ldr	r2, [pc, #32]	(2f5808 <_ZN4Data16ActorMeleeAttackD0Ev+0x28>)
  2f57e6:	1c04      	adds	r4, r0, #0
  2f57e8:	447b      	add	r3, pc
  2f57ea:	589a      	ldr	r2, [r3, r2]
  2f57ec:	3208      	adds	r2, #8
  2f57ee:	6002      	str	r2, [r0, #0]
  2f57f0:	68c0      	ldr	r0, [r0, #12]
  2f57f2:	2800      	cmp	r0, #0
  2f57f4:	d001      	beq.n	2f57fa <_ZN4Data16ActorMeleeAttackD0Ev+0x1a>
  2f57f6:	f78b fe0f 	bl	281418 <_ZdaPv>
  2f57fa:	1c20      	adds	r0, r4, #0
  2f57fc:	f78b fe12 	bl	281424 <_ZdlPv>
  2f5800:	1c20      	adds	r0, r4, #0
  2f5802:	bd10      	pop	{r4, pc}
  2f5804:	0037e39c 	.word	0x0037e39c
  2f5808:	0000247c 	.word	0x0000247c
