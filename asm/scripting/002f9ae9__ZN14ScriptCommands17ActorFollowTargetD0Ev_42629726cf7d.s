/* _ZN14ScriptCommands17ActorFollowTargetD0Ev
 * ScriptCommands::ActorFollowTarget::~ActorFollowTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69658
 * Address: 0x002f9ae9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69658
 * Status: analysis listing
 */

002f9ae8 <_ZN14ScriptCommands17ActorFollowTargetD0Ev>:
  2f9ae8:	b510      	push	{r4, lr}
  2f9aea:	4b0a      	ldr	r3, [pc, #40]	(2f9b14 <_ZN14ScriptCommands17ActorFollowTargetD0Ev+0x2c>)
  2f9aec:	4a0a      	ldr	r2, [pc, #40]	(2f9b18 <_ZN14ScriptCommands17ActorFollowTargetD0Ev+0x30>)
  2f9aee:	1c04      	adds	r4, r0, #0
  2f9af0:	447b      	add	r3, pc
  2f9af2:	589a      	ldr	r2, [r3, r2]
  2f9af4:	3208      	adds	r2, #8
  2f9af6:	6002      	str	r2, [r0, #0]
  2f9af8:	4a08      	ldr	r2, [pc, #32]	(2f9b1c <_ZN14ScriptCommands17ActorFollowTargetD0Ev+0x34>)
  2f9afa:	589a      	ldr	r2, [r3, r2]
  2f9afc:	3208      	adds	r2, #8
  2f9afe:	6082      	str	r2, [r0, #8]
  2f9b00:	6940      	ldr	r0, [r0, #20]
  2f9b02:	2800      	cmp	r0, #0
  2f9b04:	d001      	beq.n	2f9b0a <_ZN14ScriptCommands17ActorFollowTargetD0Ev+0x22>
  2f9b06:	f787 fc87 	bl	281418 <_ZdaPv>
  2f9b0a:	1c20      	adds	r0, r4, #0
  2f9b0c:	f787 fc8a 	bl	281424 <_ZdlPv>
  2f9b10:	1c20      	adds	r0, r4, #0
  2f9b12:	bd10      	pop	{r4, pc}
  2f9b14:	0037a094 	.word	0x0037a094
  2f9b18:	000025b4 	.word	0x000025b4
  2f9b1c:	00001708 	.word	0x00001708
