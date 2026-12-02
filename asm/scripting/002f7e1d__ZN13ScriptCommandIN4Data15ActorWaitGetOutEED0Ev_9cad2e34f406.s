/* _ZN13ScriptCommandIN4Data15ActorWaitGetOutEED0Ev
 * ScriptCommand<Data::ActorWaitGetOut>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70287
 * Address: 0x002f7e1d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70287
 * Status: analysis listing
 */

002f7e1c <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED0Ev>:
  2f7e1c:	b510      	push	{r4, lr}
  2f7e1e:	4b0a      	ldr	r3, [pc, #40]	(2f7e48 <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED0Ev+0x2c>)
  2f7e20:	4a0a      	ldr	r2, [pc, #40]	(2f7e4c <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED0Ev+0x30>)
  2f7e22:	1c04      	adds	r4, r0, #0
  2f7e24:	447b      	add	r3, pc
  2f7e26:	589a      	ldr	r2, [r3, r2]
  2f7e28:	3208      	adds	r2, #8
  2f7e2a:	6002      	str	r2, [r0, #0]
  2f7e2c:	4a08      	ldr	r2, [pc, #32]	(2f7e50 <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED0Ev+0x34>)
  2f7e2e:	589a      	ldr	r2, [r3, r2]
  2f7e30:	3208      	adds	r2, #8
  2f7e32:	6082      	str	r2, [r0, #8]
  2f7e34:	6940      	ldr	r0, [r0, #20]
  2f7e36:	2800      	cmp	r0, #0
  2f7e38:	d001      	beq.n	2f7e3e <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED0Ev+0x22>
  2f7e3a:	f789 faed 	bl	281418 <_ZdaPv>
  2f7e3e:	1c20      	adds	r0, r4, #0
  2f7e40:	f789 faf0 	bl	281424 <_ZdlPv>
  2f7e44:	1c20      	adds	r0, r4, #0
  2f7e46:	bd10      	pop	{r4, pc}
  2f7e48:	0037bd60 	.word	0x0037bd60
  2f7e4c:	00000b94 	.word	0x00000b94
  2f7e50:	00001ba4 	.word	0x00001ba4
