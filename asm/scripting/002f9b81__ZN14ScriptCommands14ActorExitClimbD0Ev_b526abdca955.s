/* _ZN14ScriptCommands14ActorExitClimbD0Ev
 * ScriptCommands::ActorExitClimb::~ActorExitClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61051
 * Address: 0x002f9b81  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61051
 * Status: analysis listing
 */

002f9b80 <_ZN14ScriptCommands14ActorExitClimbD0Ev>:
  2f9b80:	b510      	push	{r4, lr}
  2f9b82:	4b0a      	ldr	r3, [pc, #40]	(2f9bac <_ZN14ScriptCommands14ActorExitClimbD0Ev+0x2c>)
  2f9b84:	4a0a      	ldr	r2, [pc, #40]	(2f9bb0 <_ZN14ScriptCommands14ActorExitClimbD0Ev+0x30>)
  2f9b86:	1c04      	adds	r4, r0, #0
  2f9b88:	447b      	add	r3, pc
  2f9b8a:	589a      	ldr	r2, [r3, r2]
  2f9b8c:	3208      	adds	r2, #8
  2f9b8e:	6002      	str	r2, [r0, #0]
  2f9b90:	4a08      	ldr	r2, [pc, #32]	(2f9bb4 <_ZN14ScriptCommands14ActorExitClimbD0Ev+0x34>)
  2f9b92:	589a      	ldr	r2, [r3, r2]
  2f9b94:	3208      	adds	r2, #8
  2f9b96:	6082      	str	r2, [r0, #8]
  2f9b98:	6940      	ldr	r0, [r0, #20]
  2f9b9a:	2800      	cmp	r0, #0
  2f9b9c:	d001      	beq.n	2f9ba2 <_ZN14ScriptCommands14ActorExitClimbD0Ev+0x22>
  2f9b9e:	f787 fc3b 	bl	281418 <_ZdaPv>
  2f9ba2:	1c20      	adds	r0, r4, #0
  2f9ba4:	f787 fc3e 	bl	281424 <_ZdlPv>
  2f9ba8:	1c20      	adds	r0, r4, #0
  2f9baa:	bd10      	pop	{r4, pc}
  2f9bac:	00379ffc 	.word	0x00379ffc
  2f9bb0:	0000130c 	.word	0x0000130c
  2f9bb4:	00000530 	.word	0x00000530
