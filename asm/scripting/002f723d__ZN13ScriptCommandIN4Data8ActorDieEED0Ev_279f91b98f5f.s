/* _ZN13ScriptCommandIN4Data8ActorDieEED0Ev
 * ScriptCommand<Data::ActorDie>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47225
 * Address: 0x002f723d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47225
 * Status: analysis listing
 */

002f723c <_ZN13ScriptCommandIN4Data8ActorDieEED0Ev>:
  2f723c:	b510      	push	{r4, lr}
  2f723e:	4b0a      	ldr	r3, [pc, #40]	(2f7268 <_ZN13ScriptCommandIN4Data8ActorDieEED0Ev+0x2c>)
  2f7240:	4a0a      	ldr	r2, [pc, #40]	(2f726c <_ZN13ScriptCommandIN4Data8ActorDieEED0Ev+0x30>)
  2f7242:	1c04      	adds	r4, r0, #0
  2f7244:	447b      	add	r3, pc
  2f7246:	589a      	ldr	r2, [r3, r2]
  2f7248:	3208      	adds	r2, #8
  2f724a:	6002      	str	r2, [r0, #0]
  2f724c:	4a08      	ldr	r2, [pc, #32]	(2f7270 <_ZN13ScriptCommandIN4Data8ActorDieEED0Ev+0x34>)
  2f724e:	589a      	ldr	r2, [r3, r2]
  2f7250:	3208      	adds	r2, #8
  2f7252:	6082      	str	r2, [r0, #8]
  2f7254:	6980      	ldr	r0, [r0, #24]
  2f7256:	2800      	cmp	r0, #0
  2f7258:	d001      	beq.n	2f725e <_ZN13ScriptCommandIN4Data8ActorDieEED0Ev+0x22>
  2f725a:	f78a f8dd 	bl	281418 <_ZdaPv>
  2f725e:	1c20      	adds	r0, r4, #0
  2f7260:	f78a f8e0 	bl	281424 <_ZdlPv>
  2f7264:	1c20      	adds	r0, r4, #0
  2f7266:	bd10      	pop	{r4, pc}
  2f7268:	0037c940 	.word	0x0037c940
  2f726c:	00000d14 	.word	0x00000d14
  2f7270:	00000648 	.word	0x00000648
