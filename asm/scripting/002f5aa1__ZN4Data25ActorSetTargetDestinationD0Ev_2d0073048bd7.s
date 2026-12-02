/* _ZN4Data25ActorSetTargetDestinationD0Ev
 * Data::ActorSetTargetDestination::~ActorSetTargetDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52115
 * Address: 0x002f5aa1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetTargetDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52115
 * Status: analysis listing
 */

002f5aa0 <_ZN4Data25ActorSetTargetDestinationD0Ev>:
  2f5aa0:	b510      	push	{r4, lr}
  2f5aa2:	4b08      	ldr	r3, [pc, #32]	(2f5ac4 <_ZN4Data25ActorSetTargetDestinationD0Ev+0x24>)
  2f5aa4:	4a08      	ldr	r2, [pc, #32]	(2f5ac8 <_ZN4Data25ActorSetTargetDestinationD0Ev+0x28>)
  2f5aa6:	1c04      	adds	r4, r0, #0
  2f5aa8:	447b      	add	r3, pc
  2f5aaa:	589a      	ldr	r2, [r3, r2]
  2f5aac:	3208      	adds	r2, #8
  2f5aae:	6002      	str	r2, [r0, #0]
  2f5ab0:	68c0      	ldr	r0, [r0, #12]
  2f5ab2:	2800      	cmp	r0, #0
  2f5ab4:	d001      	beq.n	2f5aba <_ZN4Data25ActorSetTargetDestinationD0Ev+0x1a>
  2f5ab6:	f78b fcaf 	bl	281418 <_ZdaPv>
  2f5aba:	1c20      	adds	r0, r4, #0
  2f5abc:	f78b fcb2 	bl	281424 <_ZdlPv>
  2f5ac0:	1c20      	adds	r0, r4, #0
  2f5ac2:	bd10      	pop	{r4, pc}
  2f5ac4:	0037e0dc 	.word	0x0037e0dc
  2f5ac8:	00001bd0 	.word	0x00001bd0
