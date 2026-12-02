/* _ZN13ScriptCommandIN4Data15ActorRepositionEED0Ev
 * ScriptCommand<Data::ActorReposition>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48726
 * Address: 0x002f6825  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48726
 * Status: analysis listing
 */

002f6824 <_ZN13ScriptCommandIN4Data15ActorRepositionEED0Ev>:
  2f6824:	b510      	push	{r4, lr}
  2f6826:	4b0a      	ldr	r3, [pc, #40]	(2f6850 <_ZN13ScriptCommandIN4Data15ActorRepositionEED0Ev+0x2c>)
  2f6828:	4a0a      	ldr	r2, [pc, #40]	(2f6854 <_ZN13ScriptCommandIN4Data15ActorRepositionEED0Ev+0x30>)
  2f682a:	1c04      	adds	r4, r0, #0
  2f682c:	447b      	add	r3, pc
  2f682e:	589a      	ldr	r2, [r3, r2]
  2f6830:	3208      	adds	r2, #8
  2f6832:	6002      	str	r2, [r0, #0]
  2f6834:	4a08      	ldr	r2, [pc, #32]	(2f6858 <_ZN13ScriptCommandIN4Data15ActorRepositionEED0Ev+0x34>)
  2f6836:	589a      	ldr	r2, [r3, r2]
  2f6838:	3208      	adds	r2, #8
  2f683a:	6082      	str	r2, [r0, #8]
  2f683c:	6940      	ldr	r0, [r0, #20]
  2f683e:	2800      	cmp	r0, #0
  2f6840:	d001      	beq.n	2f6846 <_ZN13ScriptCommandIN4Data15ActorRepositionEED0Ev+0x22>
  2f6842:	f78a fde9 	bl	281418 <_ZdaPv>
  2f6846:	1c20      	adds	r0, r4, #0
  2f6848:	f78a fdec 	bl	281424 <_ZdlPv>
  2f684c:	1c20      	adds	r0, r4, #0
  2f684e:	bd10      	pop	{r4, pc}
  2f6850:	0037d358 	.word	0x0037d358
  2f6854:	00002d94 	.word	0x00002d94
  2f6858:	000035b8 	.word	0x000035b8
