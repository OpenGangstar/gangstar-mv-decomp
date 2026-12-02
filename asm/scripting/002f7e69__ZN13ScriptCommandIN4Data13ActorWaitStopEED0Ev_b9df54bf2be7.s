/* _ZN13ScriptCommandIN4Data13ActorWaitStopEED0Ev
 * ScriptCommand<Data::ActorWaitStop>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66301
 * Address: 0x002f7e69  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66301
 * Status: analysis listing
 */

002f7e68 <_ZN13ScriptCommandIN4Data13ActorWaitStopEED0Ev>:
  2f7e68:	b510      	push	{r4, lr}
  2f7e6a:	4b0a      	ldr	r3, [pc, #40]	(2f7e94 <_ZN13ScriptCommandIN4Data13ActorWaitStopEED0Ev+0x2c>)
  2f7e6c:	4a0a      	ldr	r2, [pc, #40]	(2f7e98 <_ZN13ScriptCommandIN4Data13ActorWaitStopEED0Ev+0x30>)
  2f7e6e:	1c04      	adds	r4, r0, #0
  2f7e70:	447b      	add	r3, pc
  2f7e72:	589a      	ldr	r2, [r3, r2]
  2f7e74:	3208      	adds	r2, #8
  2f7e76:	6002      	str	r2, [r0, #0]
  2f7e78:	4a08      	ldr	r2, [pc, #32]	(2f7e9c <_ZN13ScriptCommandIN4Data13ActorWaitStopEED0Ev+0x34>)
  2f7e7a:	589a      	ldr	r2, [r3, r2]
  2f7e7c:	3208      	adds	r2, #8
  2f7e7e:	6082      	str	r2, [r0, #8]
  2f7e80:	6940      	ldr	r0, [r0, #20]
  2f7e82:	2800      	cmp	r0, #0
  2f7e84:	d001      	beq.n	2f7e8a <_ZN13ScriptCommandIN4Data13ActorWaitStopEED0Ev+0x22>
  2f7e86:	f789 fac7 	bl	281418 <_ZdaPv>
  2f7e8a:	1c20      	adds	r0, r4, #0
  2f7e8c:	f789 faca 	bl	281424 <_ZdlPv>
  2f7e90:	1c20      	adds	r0, r4, #0
  2f7e92:	bd10      	pop	{r4, pc}
  2f7e94:	0037bd14 	.word	0x0037bd14
  2f7e98:	000027d0 	.word	0x000027d0
  2f7e9c:	00003058 	.word	0x00003058
