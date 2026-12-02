/* _ZN4Data14ActorSpyTargetD0Ev
 * Data::ActorSpyTarget::~ActorSpyTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62941
 * Address: 0x002f5b7d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSpyTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62941
 * Status: analysis listing
 */

002f5b7c <_ZN4Data14ActorSpyTargetD0Ev>:
  2f5b7c:	b510      	push	{r4, lr}
  2f5b7e:	4b08      	ldr	r3, [pc, #32]	(2f5ba0 <_ZN4Data14ActorSpyTargetD0Ev+0x24>)
  2f5b80:	4a08      	ldr	r2, [pc, #32]	(2f5ba4 <_ZN4Data14ActorSpyTargetD0Ev+0x28>)
  2f5b82:	1c04      	adds	r4, r0, #0
  2f5b84:	447b      	add	r3, pc
  2f5b86:	589a      	ldr	r2, [r3, r2]
  2f5b88:	3208      	adds	r2, #8
  2f5b8a:	6002      	str	r2, [r0, #0]
  2f5b8c:	6940      	ldr	r0, [r0, #20]
  2f5b8e:	2800      	cmp	r0, #0
  2f5b90:	d001      	beq.n	2f5b96 <_ZN4Data14ActorSpyTargetD0Ev+0x1a>
  2f5b92:	f78b fc41 	bl	281418 <_ZdaPv>
  2f5b96:	1c20      	adds	r0, r4, #0
  2f5b98:	f78b fc44 	bl	281424 <_ZdlPv>
  2f5b9c:	1c20      	adds	r0, r4, #0
  2f5b9e:	bd10      	pop	{r4, pc}
  2f5ba0:	0037e000 	.word	0x0037e000
  2f5ba4:	00001f00 	.word	0x00001f00
