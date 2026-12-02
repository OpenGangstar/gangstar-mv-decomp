/* _ZN14ScriptCommands9ActorSailD1Ev
 * ScriptCommands::ActorSail::~ActorSail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57772
 * Address: 0x002ecaf9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57772
 * Status: analysis listing
 */

002ecaf8 <_ZN14ScriptCommands9ActorSailD1Ev>:
  2ecaf8:	b510      	push	{r4, lr}
  2ecafa:	4b09      	ldr	r3, [pc, #36]	(2ecb20 <_ZN14ScriptCommands9ActorSailD1Ev+0x28>)
  2ecafc:	4a09      	ldr	r2, [pc, #36]	(2ecb24 <_ZN14ScriptCommands9ActorSailD1Ev+0x2c>)
  2ecafe:	1c04      	adds	r4, r0, #0
  2ecb00:	447b      	add	r3, pc
  2ecb02:	589a      	ldr	r2, [r3, r2]
  2ecb04:	3208      	adds	r2, #8
  2ecb06:	6002      	str	r2, [r0, #0]
  2ecb08:	4a07      	ldr	r2, [pc, #28]	(2ecb28 <_ZN14ScriptCommands9ActorSailD1Ev+0x30>)
  2ecb0a:	589a      	ldr	r2, [r3, r2]
  2ecb0c:	3208      	adds	r2, #8
  2ecb0e:	6082      	str	r2, [r0, #8]
  2ecb10:	6940      	ldr	r0, [r0, #20]
  2ecb12:	2800      	cmp	r0, #0
  2ecb14:	d001      	beq.n	2ecb1a <_ZN14ScriptCommands9ActorSailD1Ev+0x22>
  2ecb16:	f794 fc7f 	bl	281418 <_ZdaPv>
  2ecb1a:	1c20      	adds	r0, r4, #0
  2ecb1c:	bd10      	pop	{r4, pc}
  2ecb1e:	46c0      	nop			(mov r8, r8)
  2ecb20:	00387084 	.word	0x00387084
  2ecb24:	000019f0 	.word	0x000019f0
  2ecb28:	00001fdc 	.word	0x00001fdc
