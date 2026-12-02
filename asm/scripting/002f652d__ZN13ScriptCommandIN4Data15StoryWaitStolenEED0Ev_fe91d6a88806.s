/* _ZN13ScriptCommandIN4Data15StoryWaitStolenEED0Ev
 * ScriptCommand<Data::StoryWaitStolen>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58469
 * Address: 0x002f652d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58469
 * Status: analysis listing
 */

002f652c <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED0Ev>:
  2f652c:	b510      	push	{r4, lr}
  2f652e:	4b0a      	ldr	r3, [pc, #40]	(2f6558 <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED0Ev+0x2c>)
  2f6530:	4a0a      	ldr	r2, [pc, #40]	(2f655c <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED0Ev+0x30>)
  2f6532:	1c04      	adds	r4, r0, #0
  2f6534:	447b      	add	r3, pc
  2f6536:	589a      	ldr	r2, [r3, r2]
  2f6538:	3208      	adds	r2, #8
  2f653a:	6002      	str	r2, [r0, #0]
  2f653c:	4a08      	ldr	r2, [pc, #32]	(2f6560 <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED0Ev+0x34>)
  2f653e:	589a      	ldr	r2, [r3, r2]
  2f6540:	3208      	adds	r2, #8
  2f6542:	6082      	str	r2, [r0, #8]
  2f6544:	6940      	ldr	r0, [r0, #20]
  2f6546:	2800      	cmp	r0, #0
  2f6548:	d001      	beq.n	2f654e <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED0Ev+0x22>
  2f654a:	f78a ff65 	bl	281418 <_ZdaPv>
  2f654e:	1c20      	adds	r0, r4, #0
  2f6550:	f78a ff68 	bl	281424 <_ZdlPv>
  2f6554:	1c20      	adds	r0, r4, #0
  2f6556:	bd10      	pop	{r4, pc}
  2f6558:	0037d650 	.word	0x0037d650
  2f655c:	00001ca8 	.word	0x00001ca8
  2f6560:	000029a0 	.word	0x000029a0
