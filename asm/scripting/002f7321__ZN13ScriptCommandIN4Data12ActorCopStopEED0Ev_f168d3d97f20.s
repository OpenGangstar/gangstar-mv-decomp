/* _ZN13ScriptCommandIN4Data12ActorCopStopEED0Ev
 * ScriptCommand<Data::ActorCopStop>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69312
 * Address: 0x002f7321  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69312
 * Status: analysis listing
 */

002f7320 <_ZN13ScriptCommandIN4Data12ActorCopStopEED0Ev>:
  2f7320:	b510      	push	{r4, lr}
  2f7322:	4b0a      	ldr	r3, [pc, #40]	(2f734c <_ZN13ScriptCommandIN4Data12ActorCopStopEED0Ev+0x2c>)
  2f7324:	4a0a      	ldr	r2, [pc, #40]	(2f7350 <_ZN13ScriptCommandIN4Data12ActorCopStopEED0Ev+0x30>)
  2f7326:	1c04      	adds	r4, r0, #0
  2f7328:	447b      	add	r3, pc
  2f732a:	589a      	ldr	r2, [r3, r2]
  2f732c:	3208      	adds	r2, #8
  2f732e:	6002      	str	r2, [r0, #0]
  2f7330:	4a08      	ldr	r2, [pc, #32]	(2f7354 <_ZN13ScriptCommandIN4Data12ActorCopStopEED0Ev+0x34>)
  2f7332:	589a      	ldr	r2, [r3, r2]
  2f7334:	3208      	adds	r2, #8
  2f7336:	6082      	str	r2, [r0, #8]
  2f7338:	6940      	ldr	r0, [r0, #20]
  2f733a:	2800      	cmp	r0, #0
  2f733c:	d001      	beq.n	2f7342 <_ZN13ScriptCommandIN4Data12ActorCopStopEED0Ev+0x22>
  2f733e:	f78a f86b 	bl	281418 <_ZdaPv>
  2f7342:	1c20      	adds	r0, r4, #0
  2f7344:	f78a f86e 	bl	281424 <_ZdlPv>
  2f7348:	1c20      	adds	r0, r4, #0
  2f734a:	bd10      	pop	{r4, pc}
  2f734c:	0037c85c 	.word	0x0037c85c
  2f7350:	00001b50 	.word	0x00001b50
  2f7354:	00002ce0 	.word	0x00002ce0
