/* _ZN13ScriptCommandIN4Data12ActorSetAnimEED1Ev
 * ScriptCommand<Data::ActorSetAnim>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71869
 * Address: 0x002ed591  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71869
 * Status: analysis listing
 */

002ed590 <_ZN13ScriptCommandIN4Data12ActorSetAnimEED1Ev>:
  2ed590:	b510      	push	{r4, lr}
  2ed592:	4b09      	ldr	r3, [pc, #36]	(2ed5b8 <_ZN13ScriptCommandIN4Data12ActorSetAnimEED1Ev+0x28>)
  2ed594:	4a09      	ldr	r2, [pc, #36]	(2ed5bc <_ZN13ScriptCommandIN4Data12ActorSetAnimEED1Ev+0x2c>)
  2ed596:	1c04      	adds	r4, r0, #0
  2ed598:	447b      	add	r3, pc
  2ed59a:	589a      	ldr	r2, [r3, r2]
  2ed59c:	3208      	adds	r2, #8
  2ed59e:	6002      	str	r2, [r0, #0]
  2ed5a0:	4a07      	ldr	r2, [pc, #28]	(2ed5c0 <_ZN13ScriptCommandIN4Data12ActorSetAnimEED1Ev+0x30>)
  2ed5a2:	589a      	ldr	r2, [r3, r2]
  2ed5a4:	3208      	adds	r2, #8
  2ed5a6:	6082      	str	r2, [r0, #8]
  2ed5a8:	6a00      	ldr	r0, [r0, #32]
  2ed5aa:	2800      	cmp	r0, #0
  2ed5ac:	d001      	beq.n	2ed5b2 <_ZN13ScriptCommandIN4Data12ActorSetAnimEED1Ev+0x22>
  2ed5ae:	f793 ff33 	bl	281418 <_ZdaPv>
  2ed5b2:	1c20      	adds	r0, r4, #0
  2ed5b4:	bd10      	pop	{r4, pc}
  2ed5b6:	46c0      	nop			(mov r8, r8)
  2ed5b8:	003865ec 	.word	0x003865ec
  2ed5bc:	00002b40 	.word	0x00002b40
  2ed5c0:	00001734 	.word	0x00001734
