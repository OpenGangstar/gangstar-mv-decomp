/* _ZN14ScriptCommands13ActorWaitStopD0Ev
 * ScriptCommands::ActorWaitStop::~ActorWaitStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57263
 * Address: 0x002f8ae1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57263
 * Status: analysis listing
 */

002f8ae0 <_ZN14ScriptCommands13ActorWaitStopD0Ev>:
  2f8ae0:	b510      	push	{r4, lr}
  2f8ae2:	4b0a      	ldr	r3, [pc, #40]	(2f8b0c <_ZN14ScriptCommands13ActorWaitStopD0Ev+0x2c>)
  2f8ae4:	4a0a      	ldr	r2, [pc, #40]	(2f8b10 <_ZN14ScriptCommands13ActorWaitStopD0Ev+0x30>)
  2f8ae6:	1c04      	adds	r4, r0, #0
  2f8ae8:	447b      	add	r3, pc
  2f8aea:	589a      	ldr	r2, [r3, r2]
  2f8aec:	3208      	adds	r2, #8
  2f8aee:	6002      	str	r2, [r0, #0]
  2f8af0:	4a08      	ldr	r2, [pc, #32]	(2f8b14 <_ZN14ScriptCommands13ActorWaitStopD0Ev+0x34>)
  2f8af2:	589a      	ldr	r2, [r3, r2]
  2f8af4:	3208      	adds	r2, #8
  2f8af6:	6082      	str	r2, [r0, #8]
  2f8af8:	6940      	ldr	r0, [r0, #20]
  2f8afa:	2800      	cmp	r0, #0
  2f8afc:	d001      	beq.n	2f8b02 <_ZN14ScriptCommands13ActorWaitStopD0Ev+0x22>
  2f8afe:	f788 fc8b 	bl	281418 <_ZdaPv>
  2f8b02:	1c20      	adds	r0, r4, #0
  2f8b04:	f788 fc8e 	bl	281424 <_ZdlPv>
  2f8b08:	1c20      	adds	r0, r4, #0
  2f8b0a:	bd10      	pop	{r4, pc}
  2f8b0c:	0037b09c 	.word	0x0037b09c
  2f8b10:	000027d0 	.word	0x000027d0
  2f8b14:	00003058 	.word	0x00003058
