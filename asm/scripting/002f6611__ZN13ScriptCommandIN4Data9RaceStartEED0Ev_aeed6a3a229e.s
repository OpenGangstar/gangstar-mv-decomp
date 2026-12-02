/* _ZN13ScriptCommandIN4Data9RaceStartEED0Ev
 * ScriptCommand<Data::RaceStart>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59700
 * Address: 0x002f6611  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59700
 * Status: analysis listing
 */

002f6610 <_ZN13ScriptCommandIN4Data9RaceStartEED0Ev>:
  2f6610:	b510      	push	{r4, lr}
  2f6612:	4b0a      	ldr	r3, [pc, #40]	(2f663c <_ZN13ScriptCommandIN4Data9RaceStartEED0Ev+0x2c>)
  2f6614:	4a0a      	ldr	r2, [pc, #40]	(2f6640 <_ZN13ScriptCommandIN4Data9RaceStartEED0Ev+0x30>)
  2f6616:	1c04      	adds	r4, r0, #0
  2f6618:	447b      	add	r3, pc
  2f661a:	589a      	ldr	r2, [r3, r2]
  2f661c:	3208      	adds	r2, #8
  2f661e:	6002      	str	r2, [r0, #0]
  2f6620:	4a08      	ldr	r2, [pc, #32]	(2f6644 <_ZN13ScriptCommandIN4Data9RaceStartEED0Ev+0x34>)
  2f6622:	589a      	ldr	r2, [r3, r2]
  2f6624:	3208      	adds	r2, #8
  2f6626:	6082      	str	r2, [r0, #8]
  2f6628:	6940      	ldr	r0, [r0, #20]
  2f662a:	2800      	cmp	r0, #0
  2f662c:	d001      	beq.n	2f6632 <_ZN13ScriptCommandIN4Data9RaceStartEED0Ev+0x22>
  2f662e:	f78a fef3 	bl	281418 <_ZdaPv>
  2f6632:	1c20      	adds	r0, r4, #0
  2f6634:	f78a fef6 	bl	281424 <_ZdlPv>
  2f6638:	1c20      	adds	r0, r4, #0
  2f663a:	bd10      	pop	{r4, pc}
  2f663c:	0037d56c 	.word	0x0037d56c
  2f6640:	000032f0 	.word	0x000032f0
  2f6644:	000013c8 	.word	0x000013c8
