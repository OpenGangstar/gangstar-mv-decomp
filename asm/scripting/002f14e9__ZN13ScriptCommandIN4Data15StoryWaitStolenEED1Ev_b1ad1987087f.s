/* _ZN13ScriptCommandIN4Data15StoryWaitStolenEED1Ev
 * ScriptCommand<Data::StoryWaitStolen>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66763
 * Address: 0x002f14e9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66763
 * Status: analysis listing
 */

002f14e8 <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED1Ev>:
  2f14e8:	b510      	push	{r4, lr}
  2f14ea:	4b09      	ldr	r3, [pc, #36]	(2f1510 <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED1Ev+0x28>)
  2f14ec:	4a09      	ldr	r2, [pc, #36]	(2f1514 <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED1Ev+0x2c>)
  2f14ee:	1c04      	adds	r4, r0, #0
  2f14f0:	447b      	add	r3, pc
  2f14f2:	589a      	ldr	r2, [r3, r2]
  2f14f4:	3208      	adds	r2, #8
  2f14f6:	6002      	str	r2, [r0, #0]
  2f14f8:	4a07      	ldr	r2, [pc, #28]	(2f1518 <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED1Ev+0x30>)
  2f14fa:	589a      	ldr	r2, [r3, r2]
  2f14fc:	3208      	adds	r2, #8
  2f14fe:	6082      	str	r2, [r0, #8]
  2f1500:	6940      	ldr	r0, [r0, #20]
  2f1502:	2800      	cmp	r0, #0
  2f1504:	d001      	beq.n	2f150a <_ZN13ScriptCommandIN4Data15StoryWaitStolenEED1Ev+0x22>
  2f1506:	f78f ff87 	bl	281418 <_ZdaPv>
  2f150a:	1c20      	adds	r0, r4, #0
  2f150c:	bd10      	pop	{r4, pc}
  2f150e:	46c0      	nop			(mov r8, r8)
  2f1510:	00382694 	.word	0x00382694
  2f1514:	00001ca8 	.word	0x00001ca8
  2f1518:	000029a0 	.word	0x000029a0
