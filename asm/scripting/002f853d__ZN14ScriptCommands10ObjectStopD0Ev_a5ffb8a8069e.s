/* _ZN14ScriptCommands10ObjectStopD0Ev
 * ScriptCommands::ObjectStop::~ObjectStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66960
 * Address: 0x002f853d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66960
 * Status: analysis listing
 */

002f853c <_ZN14ScriptCommands10ObjectStopD0Ev>:
  2f853c:	b510      	push	{r4, lr}
  2f853e:	4b0a      	ldr	r3, [pc, #40]	(2f8568 <_ZN14ScriptCommands10ObjectStopD0Ev+0x2c>)
  2f8540:	4a0a      	ldr	r2, [pc, #40]	(2f856c <_ZN14ScriptCommands10ObjectStopD0Ev+0x30>)
  2f8542:	1c04      	adds	r4, r0, #0
  2f8544:	447b      	add	r3, pc
  2f8546:	589a      	ldr	r2, [r3, r2]
  2f8548:	3208      	adds	r2, #8
  2f854a:	6002      	str	r2, [r0, #0]
  2f854c:	4a08      	ldr	r2, [pc, #32]	(2f8570 <_ZN14ScriptCommands10ObjectStopD0Ev+0x34>)
  2f854e:	589a      	ldr	r2, [r3, r2]
  2f8550:	3208      	adds	r2, #8
  2f8552:	6082      	str	r2, [r0, #8]
  2f8554:	6940      	ldr	r0, [r0, #20]
  2f8556:	2800      	cmp	r0, #0
  2f8558:	d001      	beq.n	2f855e <_ZN14ScriptCommands10ObjectStopD0Ev+0x22>
  2f855a:	f788 ff5d 	bl	281418 <_ZdaPv>
  2f855e:	1c20      	adds	r0, r4, #0
  2f8560:	f788 ff60 	bl	281424 <_ZdlPv>
  2f8564:	1c20      	adds	r0, r4, #0
  2f8566:	bd10      	pop	{r4, pc}
  2f8568:	0037b640 	.word	0x0037b640
  2f856c:	00001b94 	.word	0x00001b94
  2f8570:	000012c8 	.word	0x000012c8
