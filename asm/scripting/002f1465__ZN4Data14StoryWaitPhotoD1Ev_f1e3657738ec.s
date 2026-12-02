/* _ZN4Data14StoryWaitPhotoD1Ev
 * Data::StoryWaitPhoto::~StoryWaitPhoto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72322
 * Address: 0x002f1465  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitPhoto
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72322
 * Status: analysis listing
 */

002f1464 <_ZN4Data14StoryWaitPhotoD1Ev>:
  2f1464:	b510      	push	{r4, lr}
  2f1466:	4b07      	ldr	r3, [pc, #28]	(2f1484 <_ZN4Data14StoryWaitPhotoD1Ev+0x20>)
  2f1468:	4a07      	ldr	r2, [pc, #28]	(2f1488 <_ZN4Data14StoryWaitPhotoD1Ev+0x24>)
  2f146a:	1c04      	adds	r4, r0, #0
  2f146c:	447b      	add	r3, pc
  2f146e:	589a      	ldr	r2, [r3, r2]
  2f1470:	3208      	adds	r2, #8
  2f1472:	6002      	str	r2, [r0, #0]
  2f1474:	68c0      	ldr	r0, [r0, #12]
  2f1476:	2800      	cmp	r0, #0
  2f1478:	d001      	beq.n	2f147e <_ZN4Data14StoryWaitPhotoD1Ev+0x1a>
  2f147a:	f78f ffcd 	bl	281418 <_ZdaPv>
  2f147e:	1c20      	adds	r0, r4, #0
  2f1480:	bd10      	pop	{r4, pc}
  2f1482:	46c0      	nop			(mov r8, r8)
  2f1484:	00382718 	.word	0x00382718
  2f1488:	00000cc4 	.word	0x00000cc4
