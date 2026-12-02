/* _ZN14ScriptCommands19StoryWaitCheckpointD0Ev
 * ScriptCommands::StoryWaitCheckpoint::~StoryWaitCheckpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70567
 * Address: 0x002f81f9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70567
 * Status: analysis listing
 */

002f81f8 <_ZN14ScriptCommands19StoryWaitCheckpointD0Ev>:
  2f81f8:	b510      	push	{r4, lr}
  2f81fa:	4b0a      	ldr	r3, [pc, #40]	(2f8224 <_ZN14ScriptCommands19StoryWaitCheckpointD0Ev+0x2c>)
  2f81fc:	4a0a      	ldr	r2, [pc, #40]	(2f8228 <_ZN14ScriptCommands19StoryWaitCheckpointD0Ev+0x30>)
  2f81fe:	1c04      	adds	r4, r0, #0
  2f8200:	447b      	add	r3, pc
  2f8202:	589a      	ldr	r2, [r3, r2]
  2f8204:	3208      	adds	r2, #8
  2f8206:	6002      	str	r2, [r0, #0]
  2f8208:	4a08      	ldr	r2, [pc, #32]	(2f822c <_ZN14ScriptCommands19StoryWaitCheckpointD0Ev+0x34>)
  2f820a:	589a      	ldr	r2, [r3, r2]
  2f820c:	3208      	adds	r2, #8
  2f820e:	6082      	str	r2, [r0, #8]
  2f8210:	6940      	ldr	r0, [r0, #20]
  2f8212:	2800      	cmp	r0, #0
  2f8214:	d001      	beq.n	2f821a <_ZN14ScriptCommands19StoryWaitCheckpointD0Ev+0x22>
  2f8216:	f789 f8ff 	bl	281418 <_ZdaPv>
  2f821a:	1c20      	adds	r0, r4, #0
  2f821c:	f789 f902 	bl	281424 <_ZdlPv>
  2f8220:	1c20      	adds	r0, r4, #0
  2f8222:	bd10      	pop	{r4, pc}
  2f8224:	0037b984 	.word	0x0037b984
  2f8228:	00000b74 	.word	0x00000b74
  2f822c:	00001d4c 	.word	0x00001d4c
