/* _ZN13ScriptCommandIN4Data18ActorAcquireTargetEED0Ev
 * ScriptCommand<Data::ActorAcquireTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71806
 * Address: 0x002f67d9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71806
 * Status: analysis listing
 */

002f67d8 <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED0Ev>:
  2f67d8:	b510      	push	{r4, lr}
  2f67da:	4b0a      	ldr	r3, [pc, #40]	(2f6804 <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED0Ev+0x2c>)
  2f67dc:	4a0a      	ldr	r2, [pc, #40]	(2f6808 <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED0Ev+0x30>)
  2f67de:	1c04      	adds	r4, r0, #0
  2f67e0:	447b      	add	r3, pc
  2f67e2:	589a      	ldr	r2, [r3, r2]
  2f67e4:	3208      	adds	r2, #8
  2f67e6:	6002      	str	r2, [r0, #0]
  2f67e8:	4a08      	ldr	r2, [pc, #32]	(2f680c <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED0Ev+0x34>)
  2f67ea:	589a      	ldr	r2, [r3, r2]
  2f67ec:	3208      	adds	r2, #8
  2f67ee:	6082      	str	r2, [r0, #8]
  2f67f0:	6940      	ldr	r0, [r0, #20]
  2f67f2:	2800      	cmp	r0, #0
  2f67f4:	d001      	beq.n	2f67fa <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED0Ev+0x22>
  2f67f6:	f78a fe0f 	bl	281418 <_ZdaPv>
  2f67fa:	1c20      	adds	r0, r4, #0
  2f67fc:	f78a fe12 	bl	281424 <_ZdlPv>
  2f6800:	1c20      	adds	r0, r4, #0
  2f6802:	bd10      	pop	{r4, pc}
  2f6804:	0037d3a4 	.word	0x0037d3a4
  2f6808:	00001150 	.word	0x00001150
  2f680c:	00003020 	.word	0x00003020
