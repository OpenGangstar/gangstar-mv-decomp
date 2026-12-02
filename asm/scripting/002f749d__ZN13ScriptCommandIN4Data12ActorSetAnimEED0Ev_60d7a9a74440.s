/* _ZN13ScriptCommandIN4Data12ActorSetAnimEED0Ev
 * ScriptCommand<Data::ActorSetAnim>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46742
 * Address: 0x002f749d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46742
 * Status: analysis listing
 */

002f749c <_ZN13ScriptCommandIN4Data12ActorSetAnimEED0Ev>:
  2f749c:	b510      	push	{r4, lr}
  2f749e:	4b0a      	ldr	r3, [pc, #40]	(2f74c8 <_ZN13ScriptCommandIN4Data12ActorSetAnimEED0Ev+0x2c>)
  2f74a0:	4a0a      	ldr	r2, [pc, #40]	(2f74cc <_ZN13ScriptCommandIN4Data12ActorSetAnimEED0Ev+0x30>)
  2f74a2:	1c04      	adds	r4, r0, #0
  2f74a4:	447b      	add	r3, pc
  2f74a6:	589a      	ldr	r2, [r3, r2]
  2f74a8:	3208      	adds	r2, #8
  2f74aa:	6002      	str	r2, [r0, #0]
  2f74ac:	4a08      	ldr	r2, [pc, #32]	(2f74d0 <_ZN13ScriptCommandIN4Data12ActorSetAnimEED0Ev+0x34>)
  2f74ae:	589a      	ldr	r2, [r3, r2]
  2f74b0:	3208      	adds	r2, #8
  2f74b2:	6082      	str	r2, [r0, #8]
  2f74b4:	6a00      	ldr	r0, [r0, #32]
  2f74b6:	2800      	cmp	r0, #0
  2f74b8:	d001      	beq.n	2f74be <_ZN13ScriptCommandIN4Data12ActorSetAnimEED0Ev+0x22>
  2f74ba:	f789 ffad 	bl	281418 <_ZdaPv>
  2f74be:	1c20      	adds	r0, r4, #0
  2f74c0:	f789 ffb0 	bl	281424 <_ZdlPv>
  2f74c4:	1c20      	adds	r0, r4, #0
  2f74c6:	bd10      	pop	{r4, pc}
  2f74c8:	0037c6e0 	.word	0x0037c6e0
  2f74cc:	00002b40 	.word	0x00002b40
  2f74d0:	00001734 	.word	0x00001734
