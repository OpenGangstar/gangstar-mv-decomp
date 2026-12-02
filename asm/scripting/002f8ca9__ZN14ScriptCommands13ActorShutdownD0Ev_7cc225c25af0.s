/* _ZN14ScriptCommands13ActorShutdownD0Ev
 * ScriptCommands::ActorShutdown::~ActorShutdown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57010
 * Address: 0x002f8ca9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57010
 * Status: analysis listing
 */

002f8ca8 <_ZN14ScriptCommands13ActorShutdownD0Ev>:
  2f8ca8:	b510      	push	{r4, lr}
  2f8caa:	4b0a      	ldr	r3, [pc, #40]	(2f8cd4 <_ZN14ScriptCommands13ActorShutdownD0Ev+0x2c>)
  2f8cac:	4a0a      	ldr	r2, [pc, #40]	(2f8cd8 <_ZN14ScriptCommands13ActorShutdownD0Ev+0x30>)
  2f8cae:	1c04      	adds	r4, r0, #0
  2f8cb0:	447b      	add	r3, pc
  2f8cb2:	589a      	ldr	r2, [r3, r2]
  2f8cb4:	3208      	adds	r2, #8
  2f8cb6:	6002      	str	r2, [r0, #0]
  2f8cb8:	4a08      	ldr	r2, [pc, #32]	(2f8cdc <_ZN14ScriptCommands13ActorShutdownD0Ev+0x34>)
  2f8cba:	589a      	ldr	r2, [r3, r2]
  2f8cbc:	3208      	adds	r2, #8
  2f8cbe:	6082      	str	r2, [r0, #8]
  2f8cc0:	6940      	ldr	r0, [r0, #20]
  2f8cc2:	2800      	cmp	r0, #0
  2f8cc4:	d001      	beq.n	2f8cca <_ZN14ScriptCommands13ActorShutdownD0Ev+0x22>
  2f8cc6:	f788 fba7 	bl	281418 <_ZdaPv>
  2f8cca:	1c20      	adds	r0, r4, #0
  2f8ccc:	f788 fbaa 	bl	281424 <_ZdlPv>
  2f8cd0:	1c20      	adds	r0, r4, #0
  2f8cd2:	bd10      	pop	{r4, pc}
  2f8cd4:	0037aed4 	.word	0x0037aed4
  2f8cd8:	000034d0 	.word	0x000034d0
  2f8cdc:	000029ac 	.word	0x000029ac
