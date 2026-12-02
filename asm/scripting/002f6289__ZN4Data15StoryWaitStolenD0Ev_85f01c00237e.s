/* _ZN4Data15StoryWaitStolenD0Ev
 * Data::StoryWaitStolen::~StoryWaitStolen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65356
 * Address: 0x002f6289  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitStolen
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65356
 * Status: analysis listing
 */

002f6288 <_ZN4Data15StoryWaitStolenD0Ev>:
  2f6288:	b510      	push	{r4, lr}
  2f628a:	4b08      	ldr	r3, [pc, #32]	(2f62ac <_ZN4Data15StoryWaitStolenD0Ev+0x24>)
  2f628c:	4a08      	ldr	r2, [pc, #32]	(2f62b0 <_ZN4Data15StoryWaitStolenD0Ev+0x28>)
  2f628e:	1c04      	adds	r4, r0, #0
  2f6290:	447b      	add	r3, pc
  2f6292:	589a      	ldr	r2, [r3, r2]
  2f6294:	3208      	adds	r2, #8
  2f6296:	6002      	str	r2, [r0, #0]
  2f6298:	68c0      	ldr	r0, [r0, #12]
  2f629a:	2800      	cmp	r0, #0
  2f629c:	d001      	beq.n	2f62a2 <_ZN4Data15StoryWaitStolenD0Ev+0x1a>
  2f629e:	f78b f8bb 	bl	281418 <_ZdaPv>
  2f62a2:	1c20      	adds	r0, r4, #0
  2f62a4:	f78b f8be 	bl	281424 <_ZdlPv>
  2f62a8:	1c20      	adds	r0, r4, #0
  2f62aa:	bd10      	pop	{r4, pc}
  2f62ac:	0037d8f4 	.word	0x0037d8f4
  2f62b0:	000029a0 	.word	0x000029a0
