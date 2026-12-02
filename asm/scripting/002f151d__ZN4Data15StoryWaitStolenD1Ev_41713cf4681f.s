/* _ZN4Data15StoryWaitStolenD1Ev
 * Data::StoryWaitStolen::~StoryWaitStolen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59642
 * Address: 0x002f151d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitStolen
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59642
 * Status: analysis listing
 */

002f151c <_ZN4Data15StoryWaitStolenD1Ev>:
  2f151c:	b510      	push	{r4, lr}
  2f151e:	4b07      	ldr	r3, [pc, #28]	(2f153c <_ZN4Data15StoryWaitStolenD1Ev+0x20>)
  2f1520:	4a07      	ldr	r2, [pc, #28]	(2f1540 <_ZN4Data15StoryWaitStolenD1Ev+0x24>)
  2f1522:	1c04      	adds	r4, r0, #0
  2f1524:	447b      	add	r3, pc
  2f1526:	589a      	ldr	r2, [r3, r2]
  2f1528:	3208      	adds	r2, #8
  2f152a:	6002      	str	r2, [r0, #0]
  2f152c:	68c0      	ldr	r0, [r0, #12]
  2f152e:	2800      	cmp	r0, #0
  2f1530:	d001      	beq.n	2f1536 <_ZN4Data15StoryWaitStolenD1Ev+0x1a>
  2f1532:	f78f ff71 	bl	281418 <_ZdaPv>
  2f1536:	1c20      	adds	r0, r4, #0
  2f1538:	bd10      	pop	{r4, pc}
  2f153a:	46c0      	nop			(mov r8, r8)
  2f153c:	00382660 	.word	0x00382660
  2f1540:	000029a0 	.word	0x000029a0
