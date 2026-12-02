/* _ZN13ScriptCommandIN4Data13ActorKnockOutEED0Ev
 * ScriptCommand<Data::ActorKnockOut>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67113
 * Address: 0x002f6e61  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67113
 * Status: analysis listing
 */

002f6e60 <_ZN13ScriptCommandIN4Data13ActorKnockOutEED0Ev>:
  2f6e60:	b510      	push	{r4, lr}
  2f6e62:	4b0a      	ldr	r3, [pc, #40]	(2f6e8c <_ZN13ScriptCommandIN4Data13ActorKnockOutEED0Ev+0x2c>)
  2f6e64:	4a0a      	ldr	r2, [pc, #40]	(2f6e90 <_ZN13ScriptCommandIN4Data13ActorKnockOutEED0Ev+0x30>)
  2f6e66:	1c04      	adds	r4, r0, #0
  2f6e68:	447b      	add	r3, pc
  2f6e6a:	589a      	ldr	r2, [r3, r2]
  2f6e6c:	3208      	adds	r2, #8
  2f6e6e:	6002      	str	r2, [r0, #0]
  2f6e70:	4a08      	ldr	r2, [pc, #32]	(2f6e94 <_ZN13ScriptCommandIN4Data13ActorKnockOutEED0Ev+0x34>)
  2f6e72:	589a      	ldr	r2, [r3, r2]
  2f6e74:	3208      	adds	r2, #8
  2f6e76:	6082      	str	r2, [r0, #8]
  2f6e78:	6940      	ldr	r0, [r0, #20]
  2f6e7a:	2800      	cmp	r0, #0
  2f6e7c:	d001      	beq.n	2f6e82 <_ZN13ScriptCommandIN4Data13ActorKnockOutEED0Ev+0x22>
  2f6e7e:	f78a facb 	bl	281418 <_ZdaPv>
  2f6e82:	1c20      	adds	r0, r4, #0
  2f6e84:	f78a face 	bl	281424 <_ZdlPv>
  2f6e88:	1c20      	adds	r0, r4, #0
  2f6e8a:	bd10      	pop	{r4, pc}
  2f6e8c:	0037cd1c 	.word	0x0037cd1c
  2f6e90:	00001d14 	.word	0x00001d14
  2f6e94:	00001ce0 	.word	0x00001ce0
