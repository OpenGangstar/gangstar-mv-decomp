/* _ZN13ScriptCommandIN4Data15ActorLeaveCoverEED1Ev
 * ScriptCommand<Data::ActorLeaveCover>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48804
 * Address: 0x002ef591  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48804
 * Status: analysis listing
 */

002ef590 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED1Ev>:
  2ef590:	b510      	push	{r4, lr}
  2ef592:	4b09      	ldr	r3, [pc, #36]	(2ef5b8 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED1Ev+0x28>)
  2ef594:	4a09      	ldr	r2, [pc, #36]	(2ef5bc <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED1Ev+0x2c>)
  2ef596:	1c04      	adds	r4, r0, #0
  2ef598:	447b      	add	r3, pc
  2ef59a:	589a      	ldr	r2, [r3, r2]
  2ef59c:	3208      	adds	r2, #8
  2ef59e:	6002      	str	r2, [r0, #0]
  2ef5a0:	4a07      	ldr	r2, [pc, #28]	(2ef5c0 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED1Ev+0x30>)
  2ef5a2:	589a      	ldr	r2, [r3, r2]
  2ef5a4:	3208      	adds	r2, #8
  2ef5a6:	6082      	str	r2, [r0, #8]
  2ef5a8:	6940      	ldr	r0, [r0, #20]
  2ef5aa:	2800      	cmp	r0, #0
  2ef5ac:	d001      	beq.n	2ef5b2 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED1Ev+0x22>
  2ef5ae:	f791 ff33 	bl	281418 <_ZdaPv>
  2ef5b2:	1c20      	adds	r0, r4, #0
  2ef5b4:	bd10      	pop	{r4, pc}
  2ef5b6:	46c0      	nop			(mov r8, r8)
  2ef5b8:	003845ec 	.word	0x003845ec
  2ef5bc:	000030c0 	.word	0x000030c0
  2ef5c0:	00001908 	.word	0x00001908
