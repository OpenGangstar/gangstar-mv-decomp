/* _ZN4Data19StoryWaitCheckpointD0Ev
 * Data::StoryWaitCheckpoint::~StoryWaitCheckpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51823
 * Address: 0x002f6231  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitCheckpoint
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51823
 * Status: analysis listing
 */

002f6230 <_ZN4Data19StoryWaitCheckpointD0Ev>:
  2f6230:	b510      	push	{r4, lr}
  2f6232:	4b08      	ldr	r3, [pc, #32]	(2f6254 <_ZN4Data19StoryWaitCheckpointD0Ev+0x24>)
  2f6234:	4a08      	ldr	r2, [pc, #32]	(2f6258 <_ZN4Data19StoryWaitCheckpointD0Ev+0x28>)
  2f6236:	1c04      	adds	r4, r0, #0
  2f6238:	447b      	add	r3, pc
  2f623a:	589a      	ldr	r2, [r3, r2]
  2f623c:	3208      	adds	r2, #8
  2f623e:	6002      	str	r2, [r0, #0]
  2f6240:	68c0      	ldr	r0, [r0, #12]
  2f6242:	2800      	cmp	r0, #0
  2f6244:	d001      	beq.n	2f624a <_ZN4Data19StoryWaitCheckpointD0Ev+0x1a>
  2f6246:	f78b f8e7 	bl	281418 <_ZdaPv>
  2f624a:	1c20      	adds	r0, r4, #0
  2f624c:	f78b f8ea 	bl	281424 <_ZdlPv>
  2f6250:	1c20      	adds	r0, r4, #0
  2f6252:	bd10      	pop	{r4, pc}
  2f6254:	0037d94c 	.word	0x0037d94c
  2f6258:	00001d4c 	.word	0x00001d4c
