/* _ZN13ScriptCommandIN4Data8ActorDieEED1Ev
 * ScriptCommand<Data::ActorDie>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65264
 * Address: 0x002ec319  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65264
 * Status: analysis listing
 */

002ec318 <_ZN13ScriptCommandIN4Data8ActorDieEED1Ev>:
  2ec318:	b510      	push	{r4, lr}
  2ec31a:	4b09      	ldr	r3, [pc, #36]	(2ec340 <_ZN13ScriptCommandIN4Data8ActorDieEED1Ev+0x28>)
  2ec31c:	4a09      	ldr	r2, [pc, #36]	(2ec344 <_ZN13ScriptCommandIN4Data8ActorDieEED1Ev+0x2c>)
  2ec31e:	1c04      	adds	r4, r0, #0
  2ec320:	447b      	add	r3, pc
  2ec322:	589a      	ldr	r2, [r3, r2]
  2ec324:	3208      	adds	r2, #8
  2ec326:	6002      	str	r2, [r0, #0]
  2ec328:	4a07      	ldr	r2, [pc, #28]	(2ec348 <_ZN13ScriptCommandIN4Data8ActorDieEED1Ev+0x30>)
  2ec32a:	589a      	ldr	r2, [r3, r2]
  2ec32c:	3208      	adds	r2, #8
  2ec32e:	6082      	str	r2, [r0, #8]
  2ec330:	6980      	ldr	r0, [r0, #24]
  2ec332:	2800      	cmp	r0, #0
  2ec334:	d001      	beq.n	2ec33a <_ZN13ScriptCommandIN4Data8ActorDieEED1Ev+0x22>
  2ec336:	f795 f86f 	bl	281418 <_ZdaPv>
  2ec33a:	1c20      	adds	r0, r4, #0
  2ec33c:	bd10      	pop	{r4, pc}
  2ec33e:	46c0      	nop			(mov r8, r8)
  2ec340:	00387864 	.word	0x00387864
  2ec344:	00000d14 	.word	0x00000d14
  2ec348:	00000648 	.word	0x00000648
