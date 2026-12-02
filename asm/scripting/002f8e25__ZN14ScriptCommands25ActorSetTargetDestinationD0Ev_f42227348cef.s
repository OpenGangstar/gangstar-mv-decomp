/* _ZN14ScriptCommands25ActorSetTargetDestinationD0Ev
 * ScriptCommands::ActorSetTargetDestination::~ActorSetTargetDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68539
 * Address: 0x002f8e25  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68539
 * Status: analysis listing
 */

002f8e24 <_ZN14ScriptCommands25ActorSetTargetDestinationD0Ev>:
  2f8e24:	b510      	push	{r4, lr}
  2f8e26:	4b0a      	ldr	r3, [pc, #40]	(2f8e50 <_ZN14ScriptCommands25ActorSetTargetDestinationD0Ev+0x2c>)
  2f8e28:	4a0a      	ldr	r2, [pc, #40]	(2f8e54 <_ZN14ScriptCommands25ActorSetTargetDestinationD0Ev+0x30>)
  2f8e2a:	1c04      	adds	r4, r0, #0
  2f8e2c:	447b      	add	r3, pc
  2f8e2e:	589a      	ldr	r2, [r3, r2]
  2f8e30:	3208      	adds	r2, #8
  2f8e32:	6002      	str	r2, [r0, #0]
  2f8e34:	4a08      	ldr	r2, [pc, #32]	(2f8e58 <_ZN14ScriptCommands25ActorSetTargetDestinationD0Ev+0x34>)
  2f8e36:	589a      	ldr	r2, [r3, r2]
  2f8e38:	3208      	adds	r2, #8
  2f8e3a:	6082      	str	r2, [r0, #8]
  2f8e3c:	6940      	ldr	r0, [r0, #20]
  2f8e3e:	2800      	cmp	r0, #0
  2f8e40:	d001      	beq.n	2f8e46 <_ZN14ScriptCommands25ActorSetTargetDestinationD0Ev+0x22>
  2f8e42:	f788 fae9 	bl	281418 <_ZdaPv>
  2f8e46:	1c20      	adds	r0, r4, #0
  2f8e48:	f788 faec 	bl	281424 <_ZdlPv>
  2f8e4c:	1c20      	adds	r0, r4, #0
  2f8e4e:	bd10      	pop	{r4, pc}
  2f8e50:	0037ad58 	.word	0x0037ad58
  2f8e54:	000006bc 	.word	0x000006bc
  2f8e58:	00001bd0 	.word	0x00001bd0
