/* _ZN4Data15StoryWaitKilledD1Ev
 * Data::StoryWaitKilled::~StoryWaitKilled()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53323
 * Address: 0x002f1385  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitKilled
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53323
 * Status: analysis listing
 */

002f1384 <_ZN4Data15StoryWaitKilledD1Ev>:
  2f1384:	b510      	push	{r4, lr}
  2f1386:	4b11      	ldr	r3, [pc, #68]	(2f13cc <_ZN4Data15StoryWaitKilledD1Ev+0x48>)
  2f1388:	4a11      	ldr	r2, [pc, #68]	(2f13d0 <_ZN4Data15StoryWaitKilledD1Ev+0x4c>)
  2f138a:	1c04      	adds	r4, r0, #0
  2f138c:	447b      	add	r3, pc
  2f138e:	589a      	ldr	r2, [r3, r2]
  2f1390:	3208      	adds	r2, #8
  2f1392:	6002      	str	r2, [r0, #0]
  2f1394:	68c0      	ldr	r0, [r0, #12]
  2f1396:	2800      	cmp	r0, #0
  2f1398:	d001      	beq.n	2f139e <_ZN4Data15StoryWaitKilledD1Ev+0x1a>
  2f139a:	f790 f83d 	bl	281418 <_ZdaPv>
  2f139e:	6960      	ldr	r0, [r4, #20]
  2f13a0:	2800      	cmp	r0, #0
  2f13a2:	d001      	beq.n	2f13a8 <_ZN4Data15StoryWaitKilledD1Ev+0x24>
  2f13a4:	f790 f838 	bl	281418 <_ZdaPv>
  2f13a8:	69e0      	ldr	r0, [r4, #28]
  2f13aa:	2800      	cmp	r0, #0
  2f13ac:	d001      	beq.n	2f13b2 <_ZN4Data15StoryWaitKilledD1Ev+0x2e>
  2f13ae:	f790 f833 	bl	281418 <_ZdaPv>
  2f13b2:	6a60      	ldr	r0, [r4, #36]
  2f13b4:	2800      	cmp	r0, #0
  2f13b6:	d001      	beq.n	2f13bc <_ZN4Data15StoryWaitKilledD1Ev+0x38>
  2f13b8:	f790 f82e 	bl	281418 <_ZdaPv>
  2f13bc:	6ae0      	ldr	r0, [r4, #44]
  2f13be:	2800      	cmp	r0, #0
  2f13c0:	d001      	beq.n	2f13c6 <_ZN4Data15StoryWaitKilledD1Ev+0x42>
  2f13c2:	f790 f829 	bl	281418 <_ZdaPv>
  2f13c6:	1c20      	adds	r0, r4, #0
  2f13c8:	bd10      	pop	{r4, pc}
  2f13ca:	46c0      	nop			(mov r8, r8)
  2f13cc:	003827f8 	.word	0x003827f8
  2f13d0:	00002ac4 	.word	0x00002ac4
