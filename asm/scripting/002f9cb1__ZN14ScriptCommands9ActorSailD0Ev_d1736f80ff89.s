/* _ZN14ScriptCommands9ActorSailD0Ev
 * ScriptCommands::ActorSail::~ActorSail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62553
 * Address: 0x002f9cb1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62553
 * Status: analysis listing
 */

002f9cb0 <_ZN14ScriptCommands9ActorSailD0Ev>:
  2f9cb0:	b510      	push	{r4, lr}
  2f9cb2:	4b0a      	ldr	r3, [pc, #40]	(2f9cdc <_ZN14ScriptCommands9ActorSailD0Ev+0x2c>)
  2f9cb4:	4a0a      	ldr	r2, [pc, #40]	(2f9ce0 <_ZN14ScriptCommands9ActorSailD0Ev+0x30>)
  2f9cb6:	1c04      	adds	r4, r0, #0
  2f9cb8:	447b      	add	r3, pc
  2f9cba:	589a      	ldr	r2, [r3, r2]
  2f9cbc:	3208      	adds	r2, #8
  2f9cbe:	6002      	str	r2, [r0, #0]
  2f9cc0:	4a08      	ldr	r2, [pc, #32]	(2f9ce4 <_ZN14ScriptCommands9ActorSailD0Ev+0x34>)
  2f9cc2:	589a      	ldr	r2, [r3, r2]
  2f9cc4:	3208      	adds	r2, #8
  2f9cc6:	6082      	str	r2, [r0, #8]
  2f9cc8:	6940      	ldr	r0, [r0, #20]
  2f9cca:	2800      	cmp	r0, #0
  2f9ccc:	d001      	beq.n	2f9cd2 <_ZN14ScriptCommands9ActorSailD0Ev+0x22>
  2f9cce:	f787 fba3 	bl	281418 <_ZdaPv>
  2f9cd2:	1c20      	adds	r0, r4, #0
  2f9cd4:	f787 fba6 	bl	281424 <_ZdlPv>
  2f9cd8:	1c20      	adds	r0, r4, #0
  2f9cda:	bd10      	pop	{r4, pc}
  2f9cdc:	00379ecc 	.word	0x00379ecc
  2f9ce0:	000019f0 	.word	0x000019f0
  2f9ce4:	00001fdc 	.word	0x00001fdc
