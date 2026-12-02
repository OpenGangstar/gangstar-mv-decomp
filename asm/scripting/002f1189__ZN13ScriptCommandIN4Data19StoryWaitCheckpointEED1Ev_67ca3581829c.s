/* _ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED1Ev
 * ScriptCommand<Data::StoryWaitCheckpoint>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70117
 * Address: 0x002f1189  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70117
 * Status: analysis listing
 */

002f1188 <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED1Ev>:
  2f1188:	b510      	push	{r4, lr}
  2f118a:	4b09      	ldr	r3, [pc, #36]	(2f11b0 <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED1Ev+0x28>)
  2f118c:	4a09      	ldr	r2, [pc, #36]	(2f11b4 <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED1Ev+0x2c>)
  2f118e:	1c04      	adds	r4, r0, #0
  2f1190:	447b      	add	r3, pc
  2f1192:	589a      	ldr	r2, [r3, r2]
  2f1194:	3208      	adds	r2, #8
  2f1196:	6002      	str	r2, [r0, #0]
  2f1198:	4a07      	ldr	r2, [pc, #28]	(2f11b8 <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED1Ev+0x30>)
  2f119a:	589a      	ldr	r2, [r3, r2]
  2f119c:	3208      	adds	r2, #8
  2f119e:	6082      	str	r2, [r0, #8]
  2f11a0:	6940      	ldr	r0, [r0, #20]
  2f11a2:	2800      	cmp	r0, #0
  2f11a4:	d001      	beq.n	2f11aa <_ZN13ScriptCommandIN4Data19StoryWaitCheckpointEED1Ev+0x22>
  2f11a6:	f790 f937 	bl	281418 <_ZdaPv>
  2f11aa:	1c20      	adds	r0, r4, #0
  2f11ac:	bd10      	pop	{r4, pc}
  2f11ae:	46c0      	nop			(mov r8, r8)
  2f11b0:	003829f4 	.word	0x003829f4
  2f11b4:	00000b74 	.word	0x00000b74
  2f11b8:	00001d4c 	.word	0x00001d4c
