/* _ZN4Data19StoryWaitCheckpointD1Ev
 * Data::StoryWaitCheckpoint::~StoryWaitCheckpoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69503
 * Address: 0x002f11bd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitCheckpoint
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69503
 * Status: analysis listing
 */

002f11bc <_ZN4Data19StoryWaitCheckpointD1Ev>:
  2f11bc:	b510      	push	{r4, lr}
  2f11be:	4b07      	ldr	r3, [pc, #28]	(2f11dc <_ZN4Data19StoryWaitCheckpointD1Ev+0x20>)
  2f11c0:	4a07      	ldr	r2, [pc, #28]	(2f11e0 <_ZN4Data19StoryWaitCheckpointD1Ev+0x24>)
  2f11c2:	1c04      	adds	r4, r0, #0
  2f11c4:	447b      	add	r3, pc
  2f11c6:	589a      	ldr	r2, [r3, r2]
  2f11c8:	3208      	adds	r2, #8
  2f11ca:	6002      	str	r2, [r0, #0]
  2f11cc:	68c0      	ldr	r0, [r0, #12]
  2f11ce:	2800      	cmp	r0, #0
  2f11d0:	d001      	beq.n	2f11d6 <_ZN4Data19StoryWaitCheckpointD1Ev+0x1a>
  2f11d2:	f790 f921 	bl	281418 <_ZdaPv>
  2f11d6:	1c20      	adds	r0, r4, #0
  2f11d8:	bd10      	pop	{r4, pc}
  2f11da:	46c0      	nop			(mov r8, r8)
  2f11dc:	003829c0 	.word	0x003829c0
  2f11e0:	00001d4c 	.word	0x00001d4c
