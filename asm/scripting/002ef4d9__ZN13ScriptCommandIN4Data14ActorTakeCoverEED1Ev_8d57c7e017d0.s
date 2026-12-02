/* _ZN13ScriptCommandIN4Data14ActorTakeCoverEED1Ev
 * ScriptCommand<Data::ActorTakeCover>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52986
 * Address: 0x002ef4d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52986
 * Status: analysis listing
 */

002ef4d8 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED1Ev>:
  2ef4d8:	b510      	push	{r4, lr}
  2ef4da:	4b09      	ldr	r3, [pc, #36]	(2ef500 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED1Ev+0x28>)
  2ef4dc:	4a09      	ldr	r2, [pc, #36]	(2ef504 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED1Ev+0x2c>)
  2ef4de:	1c04      	adds	r4, r0, #0
  2ef4e0:	447b      	add	r3, pc
  2ef4e2:	589a      	ldr	r2, [r3, r2]
  2ef4e4:	3208      	adds	r2, #8
  2ef4e6:	6002      	str	r2, [r0, #0]
  2ef4e8:	4a07      	ldr	r2, [pc, #28]	(2ef508 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED1Ev+0x30>)
  2ef4ea:	589a      	ldr	r2, [r3, r2]
  2ef4ec:	3208      	adds	r2, #8
  2ef4ee:	6082      	str	r2, [r0, #8]
  2ef4f0:	6940      	ldr	r0, [r0, #20]
  2ef4f2:	2800      	cmp	r0, #0
  2ef4f4:	d001      	beq.n	2ef4fa <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED1Ev+0x22>
  2ef4f6:	f791 ff8f 	bl	281418 <_ZdaPv>
  2ef4fa:	1c20      	adds	r0, r4, #0
  2ef4fc:	bd10      	pop	{r4, pc}
  2ef4fe:	46c0      	nop			(mov r8, r8)
  2ef500:	003846a4 	.word	0x003846a4
  2ef504:	0000274c 	.word	0x0000274c
  2ef508:	00002194 	.word	0x00002194
