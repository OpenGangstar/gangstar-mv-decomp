/* _ZN14ScriptCommands25ActorSetTargetDestinationD1Ev
 * ScriptCommands::ActorSetTargetDestination::~ActorSetTargetDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60151
 * Address: 0x002ee051  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60151
 * Status: analysis listing
 */

002ee050 <_ZN14ScriptCommands25ActorSetTargetDestinationD1Ev>:
  2ee050:	b510      	push	{r4, lr}
  2ee052:	4b09      	ldr	r3, [pc, #36]	(2ee078 <_ZN14ScriptCommands25ActorSetTargetDestinationD1Ev+0x28>)
  2ee054:	4a09      	ldr	r2, [pc, #36]	(2ee07c <_ZN14ScriptCommands25ActorSetTargetDestinationD1Ev+0x2c>)
  2ee056:	1c04      	adds	r4, r0, #0
  2ee058:	447b      	add	r3, pc
  2ee05a:	589a      	ldr	r2, [r3, r2]
  2ee05c:	3208      	adds	r2, #8
  2ee05e:	6002      	str	r2, [r0, #0]
  2ee060:	4a07      	ldr	r2, [pc, #28]	(2ee080 <_ZN14ScriptCommands25ActorSetTargetDestinationD1Ev+0x30>)
  2ee062:	589a      	ldr	r2, [r3, r2]
  2ee064:	3208      	adds	r2, #8
  2ee066:	6082      	str	r2, [r0, #8]
  2ee068:	6940      	ldr	r0, [r0, #20]
  2ee06a:	2800      	cmp	r0, #0
  2ee06c:	d001      	beq.n	2ee072 <_ZN14ScriptCommands25ActorSetTargetDestinationD1Ev+0x22>
  2ee06e:	f793 f9d3 	bl	281418 <_ZdaPv>
  2ee072:	1c20      	adds	r0, r4, #0
  2ee074:	bd10      	pop	{r4, pc}
  2ee076:	46c0      	nop			(mov r8, r8)
  2ee078:	00385b2c 	.word	0x00385b2c
  2ee07c:	000006bc 	.word	0x000006bc
  2ee080:	00001bd0 	.word	0x00001bd0
