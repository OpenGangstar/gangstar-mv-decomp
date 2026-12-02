/* _ZN14ScriptCommands14ActorSpyTargetD0Ev
 * ScriptCommands::ActorSpyTarget::~ActorSpyTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48686
 * Address: 0x002f8c5d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48686
 * Status: analysis listing
 */

002f8c5c <_ZN14ScriptCommands14ActorSpyTargetD0Ev>:
  2f8c5c:	b510      	push	{r4, lr}
  2f8c5e:	4b0a      	ldr	r3, [pc, #40]	(2f8c88 <_ZN14ScriptCommands14ActorSpyTargetD0Ev+0x2c>)
  2f8c60:	4a0a      	ldr	r2, [pc, #40]	(2f8c8c <_ZN14ScriptCommands14ActorSpyTargetD0Ev+0x30>)
  2f8c62:	1c04      	adds	r4, r0, #0
  2f8c64:	447b      	add	r3, pc
  2f8c66:	589a      	ldr	r2, [r3, r2]
  2f8c68:	3208      	adds	r2, #8
  2f8c6a:	6002      	str	r2, [r0, #0]
  2f8c6c:	4a08      	ldr	r2, [pc, #32]	(2f8c90 <_ZN14ScriptCommands14ActorSpyTargetD0Ev+0x34>)
  2f8c6e:	589a      	ldr	r2, [r3, r2]
  2f8c70:	3208      	adds	r2, #8
  2f8c72:	6082      	str	r2, [r0, #8]
  2f8c74:	69c0      	ldr	r0, [r0, #28]
  2f8c76:	2800      	cmp	r0, #0
  2f8c78:	d001      	beq.n	2f8c7e <_ZN14ScriptCommands14ActorSpyTargetD0Ev+0x22>
  2f8c7a:	f788 fbcd 	bl	281418 <_ZdaPv>
  2f8c7e:	1c20      	adds	r0, r4, #0
  2f8c80:	f788 fbd0 	bl	281424 <_ZdlPv>
  2f8c84:	1c20      	adds	r0, r4, #0
  2f8c86:	bd10      	pop	{r4, pc}
  2f8c88:	0037af20 	.word	0x0037af20
  2f8c8c:	00002f2c 	.word	0x00002f2c
  2f8c90:	00001f00 	.word	0x00001f00
