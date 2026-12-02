/* _ZN13ScriptCommandIN4Data14StoryWaitPhotoEED1Ev
 * ScriptCommand<Data::StoryWaitPhoto>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60333
 * Address: 0x002f1431  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60333
 * Status: analysis listing
 */

002f1430 <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED1Ev>:
  2f1430:	b510      	push	{r4, lr}
  2f1432:	4b09      	ldr	r3, [pc, #36]	(2f1458 <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED1Ev+0x28>)
  2f1434:	4a09      	ldr	r2, [pc, #36]	(2f145c <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED1Ev+0x2c>)
  2f1436:	1c04      	adds	r4, r0, #0
  2f1438:	447b      	add	r3, pc
  2f143a:	589a      	ldr	r2, [r3, r2]
  2f143c:	3208      	adds	r2, #8
  2f143e:	6002      	str	r2, [r0, #0]
  2f1440:	4a07      	ldr	r2, [pc, #28]	(2f1460 <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED1Ev+0x30>)
  2f1442:	589a      	ldr	r2, [r3, r2]
  2f1444:	3208      	adds	r2, #8
  2f1446:	6082      	str	r2, [r0, #8]
  2f1448:	6940      	ldr	r0, [r0, #20]
  2f144a:	2800      	cmp	r0, #0
  2f144c:	d001      	beq.n	2f1452 <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED1Ev+0x22>
  2f144e:	f78f ffe3 	bl	281418 <_ZdaPv>
  2f1452:	1c20      	adds	r0, r4, #0
  2f1454:	bd10      	pop	{r4, pc}
  2f1456:	46c0      	nop			(mov r8, r8)
  2f1458:	0038274c 	.word	0x0038274c
  2f145c:	00002ef0 	.word	0x00002ef0
  2f1460:	00000cc4 	.word	0x00000cc4
