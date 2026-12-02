/* _ZN13ScriptCommandIN4Data11ActorGetOutEED0Ev
 * ScriptCommand<Data::ActorGetOut>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58164
 * Address: 0x002f7289  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58164
 * Status: analysis listing
 */

002f7288 <_ZN13ScriptCommandIN4Data11ActorGetOutEED0Ev>:
  2f7288:	b510      	push	{r4, lr}
  2f728a:	4b0a      	ldr	r3, [pc, #40]	(2f72b4 <_ZN13ScriptCommandIN4Data11ActorGetOutEED0Ev+0x2c>)
  2f728c:	4a0a      	ldr	r2, [pc, #40]	(2f72b8 <_ZN13ScriptCommandIN4Data11ActorGetOutEED0Ev+0x30>)
  2f728e:	1c04      	adds	r4, r0, #0
  2f7290:	447b      	add	r3, pc
  2f7292:	589a      	ldr	r2, [r3, r2]
  2f7294:	3208      	adds	r2, #8
  2f7296:	6002      	str	r2, [r0, #0]
  2f7298:	4a08      	ldr	r2, [pc, #32]	(2f72bc <_ZN13ScriptCommandIN4Data11ActorGetOutEED0Ev+0x34>)
  2f729a:	589a      	ldr	r2, [r3, r2]
  2f729c:	3208      	adds	r2, #8
  2f729e:	6082      	str	r2, [r0, #8]
  2f72a0:	6980      	ldr	r0, [r0, #24]
  2f72a2:	2800      	cmp	r0, #0
  2f72a4:	d001      	beq.n	2f72aa <_ZN13ScriptCommandIN4Data11ActorGetOutEED0Ev+0x22>
  2f72a6:	f78a f8b7 	bl	281418 <_ZdaPv>
  2f72aa:	1c20      	adds	r0, r4, #0
  2f72ac:	f78a f8ba 	bl	281424 <_ZdlPv>
  2f72b0:	1c20      	adds	r0, r4, #0
  2f72b2:	bd10      	pop	{r4, pc}
  2f72b4:	0037c8f4 	.word	0x0037c8f4
  2f72b8:	00001098 	.word	0x00001098
  2f72bc:	00001ffc 	.word	0x00001ffc
