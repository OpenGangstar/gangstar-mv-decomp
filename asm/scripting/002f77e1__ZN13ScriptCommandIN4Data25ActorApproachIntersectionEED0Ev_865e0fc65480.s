/* _ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED0Ev
 * ScriptCommand<Data::ActorApproachIntersection>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61644
 * Address: 0x002f77e1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61644
 * Status: analysis listing
 */

002f77e0 <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED0Ev>:
  2f77e0:	b510      	push	{r4, lr}
  2f77e2:	4b0a      	ldr	r3, [pc, #40]	(2f780c <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED0Ev+0x2c>)
  2f77e4:	4a0a      	ldr	r2, [pc, #40]	(2f7810 <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED0Ev+0x30>)
  2f77e6:	1c04      	adds	r4, r0, #0
  2f77e8:	447b      	add	r3, pc
  2f77ea:	589a      	ldr	r2, [r3, r2]
  2f77ec:	3208      	adds	r2, #8
  2f77ee:	6002      	str	r2, [r0, #0]
  2f77f0:	4a08      	ldr	r2, [pc, #32]	(2f7814 <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED0Ev+0x34>)
  2f77f2:	589a      	ldr	r2, [r3, r2]
  2f77f4:	3208      	adds	r2, #8
  2f77f6:	6082      	str	r2, [r0, #8]
  2f77f8:	6940      	ldr	r0, [r0, #20]
  2f77fa:	2800      	cmp	r0, #0
  2f77fc:	d001      	beq.n	2f7802 <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED0Ev+0x22>
  2f77fe:	f789 fe0b 	bl	281418 <_ZdaPv>
  2f7802:	1c20      	adds	r0, r4, #0
  2f7804:	f789 fe0e 	bl	281424 <_ZdlPv>
  2f7808:	1c20      	adds	r0, r4, #0
  2f780a:	bd10      	pop	{r4, pc}
  2f780c:	0037c39c 	.word	0x0037c39c
  2f7810:	00001fa0 	.word	0x00001fa0
  2f7814:	000016f4 	.word	0x000016f4
