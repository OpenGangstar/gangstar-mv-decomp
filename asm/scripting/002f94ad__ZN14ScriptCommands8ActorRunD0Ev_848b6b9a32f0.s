/* _ZN14ScriptCommands8ActorRunD0Ev
 * ScriptCommands::ActorRun::~ActorRun()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62304
 * Address: 0x002f94ad  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62304
 * Status: analysis listing
 */

002f94ac <_ZN14ScriptCommands8ActorRunD0Ev>:
  2f94ac:	b510      	push	{r4, lr}
  2f94ae:	4b0a      	ldr	r3, [pc, #40]	(2f94d8 <_ZN14ScriptCommands8ActorRunD0Ev+0x2c>)
  2f94b0:	4a0a      	ldr	r2, [pc, #40]	(2f94dc <_ZN14ScriptCommands8ActorRunD0Ev+0x30>)
  2f94b2:	1c04      	adds	r4, r0, #0
  2f94b4:	447b      	add	r3, pc
  2f94b6:	589a      	ldr	r2, [r3, r2]
  2f94b8:	3208      	adds	r2, #8
  2f94ba:	6002      	str	r2, [r0, #0]
  2f94bc:	4a08      	ldr	r2, [pc, #32]	(2f94e0 <_ZN14ScriptCommands8ActorRunD0Ev+0x34>)
  2f94be:	589a      	ldr	r2, [r3, r2]
  2f94c0:	3208      	adds	r2, #8
  2f94c2:	6082      	str	r2, [r0, #8]
  2f94c4:	6980      	ldr	r0, [r0, #24]
  2f94c6:	2800      	cmp	r0, #0
  2f94c8:	d001      	beq.n	2f94ce <_ZN14ScriptCommands8ActorRunD0Ev+0x22>
  2f94ca:	f787 ffa5 	bl	281418 <_ZdaPv>
  2f94ce:	1c20      	adds	r0, r4, #0
  2f94d0:	f787 ffa8 	bl	281424 <_ZdlPv>
  2f94d4:	1c20      	adds	r0, r4, #0
  2f94d6:	bd10      	pop	{r4, pc}
  2f94d8:	0037a6d0 	.word	0x0037a6d0
  2f94dc:	00003644 	.word	0x00003644
  2f94e0:	00000ef8 	.word	0x00000ef8
