/* _ZN4Data15StoryWaitKilledD2Ev
 * Data::StoryWaitKilled::~StoryWaitKilled()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55743
 * Address: 0x002f12bd  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitKilled
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55743
 * Status: analysis listing
 */

002f12bc <_ZN4Data15StoryWaitKilledD2Ev>:
  2f12bc:	b510      	push	{r4, lr}
  2f12be:	4b11      	ldr	r3, [pc, #68]	(2f1304 <_ZN4Data15StoryWaitKilledD2Ev+0x48>)
  2f12c0:	4a11      	ldr	r2, [pc, #68]	(2f1308 <_ZN4Data15StoryWaitKilledD2Ev+0x4c>)
  2f12c2:	1c04      	adds	r4, r0, #0
  2f12c4:	447b      	add	r3, pc
  2f12c6:	589a      	ldr	r2, [r3, r2]
  2f12c8:	3208      	adds	r2, #8
  2f12ca:	6002      	str	r2, [r0, #0]
  2f12cc:	68c0      	ldr	r0, [r0, #12]
  2f12ce:	2800      	cmp	r0, #0
  2f12d0:	d001      	beq.n	2f12d6 <_ZN4Data15StoryWaitKilledD2Ev+0x1a>
  2f12d2:	f790 f8a1 	bl	281418 <_ZdaPv>
  2f12d6:	6960      	ldr	r0, [r4, #20]
  2f12d8:	2800      	cmp	r0, #0
  2f12da:	d001      	beq.n	2f12e0 <_ZN4Data15StoryWaitKilledD2Ev+0x24>
  2f12dc:	f790 f89c 	bl	281418 <_ZdaPv>
  2f12e0:	69e0      	ldr	r0, [r4, #28]
  2f12e2:	2800      	cmp	r0, #0
  2f12e4:	d001      	beq.n	2f12ea <_ZN4Data15StoryWaitKilledD2Ev+0x2e>
  2f12e6:	f790 f897 	bl	281418 <_ZdaPv>
  2f12ea:	6a60      	ldr	r0, [r4, #36]
  2f12ec:	2800      	cmp	r0, #0
  2f12ee:	d001      	beq.n	2f12f4 <_ZN4Data15StoryWaitKilledD2Ev+0x38>
  2f12f0:	f790 f892 	bl	281418 <_ZdaPv>
  2f12f4:	6ae0      	ldr	r0, [r4, #44]
  2f12f6:	2800      	cmp	r0, #0
  2f12f8:	d001      	beq.n	2f12fe <_ZN4Data15StoryWaitKilledD2Ev+0x42>
  2f12fa:	f790 f88d 	bl	281418 <_ZdaPv>
  2f12fe:	1c20      	adds	r0, r4, #0
  2f1300:	bd10      	pop	{r4, pc}
  2f1302:	46c0      	nop			(mov r8, r8)
  2f1304:	003828c0 	.word	0x003828c0
  2f1308:	00002ac4 	.word	0x00002ac4
