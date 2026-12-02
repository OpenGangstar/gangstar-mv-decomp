/* _ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED0Ev
 * ScriptCommand<Data::StoryWaitCheckpoint>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72198
 * Address: 0x002f63fd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72198
 * Status: analysis listing
 */

002f63fc <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED0Ev>:
  2f63fc:	b510      	push	{r4, lr}
  2f63fe:	4b0a      	ldr	r3, [pc, #40]	(2f6428 <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED0Ev+0x2c>)
  2f6400:	4a0a      	ldr	r2, [pc, #40]	(2f642c <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED0Ev+0x30>)
  2f6402:	1c04      	adds	r4, r0, #0
  2f6404:	447b      	add	r3, pc
  2f6406:	589a      	ldr	r2, [r3, r2]
  2f6408:	3208      	adds	r2, #8
  2f640a:	6002      	str	r2, [r0, #0]
  2f640c:	4a08      	ldr	r2, [pc, #32]	(2f6430 <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED0Ev+0x34>)
  2f640e:	589a      	ldr	r2, [r3, r2]
  2f6410:	3208      	adds	r2, #8
  2f6412:	6082      	str	r2, [r0, #8]
  2f6414:	6940      	ldr	r0, [r0, #20]
  2f6416:	2800      	cmp	r0, #0
  2f6418:	d001      	beq.n	2f641e <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED0Ev+0x22>
  2f641a:	f78a fffd 	bl	281418 <_ZdaPv>
  2f641e:	1c20      	adds	r0, r4, #0
  2f6420:	f78b f800 	bl	281424 <_ZdlPv>
  2f6424:	1c20      	adds	r0, r4, #0
  2f6426:	bd10      	pop	{r4, pc}
  2f6428:	0037d780 	.word	0x0037d780
  2f642c:	00000b74 	.word	0x00000b74
  2f6430:	00001d4c 	.word	0x00001d4c
