/* _ZN13ScriptCommandIN4Data17ActorArrestTargetEED0Ev
 * ScriptCommand<Data::ActorArrestTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60542
 * Address: 0x002f76b1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60542
 * Status: analysis listing
 */

002f76b0 <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED0Ev>:
  2f76b0:	b510      	push	{r4, lr}
  2f76b2:	4b0a      	ldr	r3, [pc, #40]	(2f76dc <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED0Ev+0x2c>)
  2f76b4:	4a0a      	ldr	r2, [pc, #40]	(2f76e0 <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED0Ev+0x30>)
  2f76b6:	1c04      	adds	r4, r0, #0
  2f76b8:	447b      	add	r3, pc
  2f76ba:	589a      	ldr	r2, [r3, r2]
  2f76bc:	3208      	adds	r2, #8
  2f76be:	6002      	str	r2, [r0, #0]
  2f76c0:	4a08      	ldr	r2, [pc, #32]	(2f76e4 <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED0Ev+0x34>)
  2f76c2:	589a      	ldr	r2, [r3, r2]
  2f76c4:	3208      	adds	r2, #8
  2f76c6:	6082      	str	r2, [r0, #8]
  2f76c8:	6940      	ldr	r0, [r0, #20]
  2f76ca:	2800      	cmp	r0, #0
  2f76cc:	d001      	beq.n	2f76d2 <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED0Ev+0x22>
  2f76ce:	f789 fea3 	bl	281418 <_ZdaPv>
  2f76d2:	1c20      	adds	r0, r4, #0
  2f76d4:	f789 fea6 	bl	281424 <_ZdlPv>
  2f76d8:	1c20      	adds	r0, r4, #0
  2f76da:	bd10      	pop	{r4, pc}
  2f76dc:	0037c4cc 	.word	0x0037c4cc
  2f76e0:	00002688 	.word	0x00002688
  2f76e4:	00001ae0 	.word	0x00001ae0
