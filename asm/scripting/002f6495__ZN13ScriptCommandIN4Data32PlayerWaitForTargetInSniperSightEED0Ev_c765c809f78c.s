/* _ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED0Ev
 * ScriptCommand<Data::PlayerWaitForTargetInSniperSight>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51258
 * Address: 0x002f6495  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51258
 * Status: analysis listing
 */

002f6494 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED0Ev>:
  2f6494:	b510      	push	{r4, lr}
  2f6496:	4b0a      	ldr	r3, [pc, #40]	(2f64c0 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED0Ev+0x2c>)
  2f6498:	4a0a      	ldr	r2, [pc, #40]	(2f64c4 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED0Ev+0x30>)
  2f649a:	1c04      	adds	r4, r0, #0
  2f649c:	447b      	add	r3, pc
  2f649e:	589a      	ldr	r2, [r3, r2]
  2f64a0:	3208      	adds	r2, #8
  2f64a2:	6002      	str	r2, [r0, #0]
  2f64a4:	4a08      	ldr	r2, [pc, #32]	(2f64c8 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED0Ev+0x34>)
  2f64a6:	589a      	ldr	r2, [r3, r2]
  2f64a8:	3208      	adds	r2, #8
  2f64aa:	6082      	str	r2, [r0, #8]
  2f64ac:	6940      	ldr	r0, [r0, #20]
  2f64ae:	2800      	cmp	r0, #0
  2f64b0:	d001      	beq.n	2f64b6 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED0Ev+0x22>
  2f64b2:	f78a ffb1 	bl	281418 <_ZdaPv>
  2f64b6:	1c20      	adds	r0, r4, #0
  2f64b8:	f78a ffb4 	bl	281424 <_ZdlPv>
  2f64bc:	1c20      	adds	r0, r4, #0
  2f64be:	bd10      	pop	{r4, pc}
  2f64c0:	0037d6e8 	.word	0x0037d6e8
  2f64c4:	00000f20 	.word	0x00000f20
  2f64c8:	0000064c 	.word	0x0000064c
