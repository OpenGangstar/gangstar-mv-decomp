/* _ZN14ScriptCommands13ActorKnockOutD0Ev
 * ScriptCommands::ActorKnockOut::~ActorKnockOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52225
 * Address: 0x002f8f09  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52225
 * Status: analysis listing
 */

002f8f08 <_ZN14ScriptCommands13ActorKnockOutD0Ev>:
  2f8f08:	b510      	push	{r4, lr}
  2f8f0a:	4b0a      	ldr	r3, [pc, #40]	(2f8f34 <_ZN14ScriptCommands13ActorKnockOutD0Ev+0x2c>)
  2f8f0c:	4a0a      	ldr	r2, [pc, #40]	(2f8f38 <_ZN14ScriptCommands13ActorKnockOutD0Ev+0x30>)
  2f8f0e:	1c04      	adds	r4, r0, #0
  2f8f10:	447b      	add	r3, pc
  2f8f12:	589a      	ldr	r2, [r3, r2]
  2f8f14:	3208      	adds	r2, #8
  2f8f16:	6002      	str	r2, [r0, #0]
  2f8f18:	4a08      	ldr	r2, [pc, #32]	(2f8f3c <_ZN14ScriptCommands13ActorKnockOutD0Ev+0x34>)
  2f8f1a:	589a      	ldr	r2, [r3, r2]
  2f8f1c:	3208      	adds	r2, #8
  2f8f1e:	6082      	str	r2, [r0, #8]
  2f8f20:	6940      	ldr	r0, [r0, #20]
  2f8f22:	2800      	cmp	r0, #0
  2f8f24:	d001      	beq.n	2f8f2a <_ZN14ScriptCommands13ActorKnockOutD0Ev+0x22>
  2f8f26:	f788 fa77 	bl	281418 <_ZdaPv>
  2f8f2a:	1c20      	adds	r0, r4, #0
  2f8f2c:	f788 fa7a 	bl	281424 <_ZdlPv>
  2f8f30:	1c20      	adds	r0, r4, #0
  2f8f32:	bd10      	pop	{r4, pc}
  2f8f34:	0037ac74 	.word	0x0037ac74
  2f8f38:	00001d14 	.word	0x00001d14
  2f8f3c:	00001ce0 	.word	0x00001ce0
