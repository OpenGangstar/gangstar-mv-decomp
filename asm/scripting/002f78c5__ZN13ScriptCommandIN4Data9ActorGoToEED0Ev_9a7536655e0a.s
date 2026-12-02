/* _ZN13ScriptCommandIN4Data9ActorGoToEED0Ev
 * ScriptCommand<Data::ActorGoTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54256
 * Address: 0x002f78c5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54256
 * Status: analysis listing
 */

002f78c4 <_ZN13ScriptCommandIN4Data9ActorGoToEED0Ev>:
  2f78c4:	b510      	push	{r4, lr}
  2f78c6:	4b0a      	ldr	r3, [pc, #40]	(2f78f0 <_ZN13ScriptCommandIN4Data9ActorGoToEED0Ev+0x2c>)
  2f78c8:	4a0a      	ldr	r2, [pc, #40]	(2f78f4 <_ZN13ScriptCommandIN4Data9ActorGoToEED0Ev+0x30>)
  2f78ca:	1c04      	adds	r4, r0, #0
  2f78cc:	447b      	add	r3, pc
  2f78ce:	589a      	ldr	r2, [r3, r2]
  2f78d0:	3208      	adds	r2, #8
  2f78d2:	6002      	str	r2, [r0, #0]
  2f78d4:	4a08      	ldr	r2, [pc, #32]	(2f78f8 <_ZN13ScriptCommandIN4Data9ActorGoToEED0Ev+0x34>)
  2f78d6:	589a      	ldr	r2, [r3, r2]
  2f78d8:	3208      	adds	r2, #8
  2f78da:	6082      	str	r2, [r0, #8]
  2f78dc:	6940      	ldr	r0, [r0, #20]
  2f78de:	2800      	cmp	r0, #0
  2f78e0:	d001      	beq.n	2f78e6 <_ZN13ScriptCommandIN4Data9ActorGoToEED0Ev+0x22>
  2f78e2:	f789 fd99 	bl	281418 <_ZdaPv>
  2f78e6:	1c20      	adds	r0, r4, #0
  2f78e8:	f789 fd9c 	bl	281424 <_ZdlPv>
  2f78ec:	1c20      	adds	r0, r4, #0
  2f78ee:	bd10      	pop	{r4, pc}
  2f78f0:	0037c2b8 	.word	0x0037c2b8
  2f78f4:	00000c40 	.word	0x00000c40
  2f78f8:	00002488 	.word	0x00002488
