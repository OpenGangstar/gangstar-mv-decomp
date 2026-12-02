/* _ZN13ScriptCommandIN4Data13ObjectReleaseEED1Ev
 * ScriptCommand<Data::ObjectRelease>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64425
 * Address: 0x002f0341  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64425
 * Status: analysis listing
 */

002f0340 <_ZN13ScriptCommandIN4Data13ObjectReleaseEED1Ev>:
  2f0340:	b510      	push	{r4, lr}
  2f0342:	4b09      	ldr	r3, [pc, #36]	(2f0368 <_ZN13ScriptCommandIN4Data13ObjectReleaseEED1Ev+0x28>)
  2f0344:	4a09      	ldr	r2, [pc, #36]	(2f036c <_ZN13ScriptCommandIN4Data13ObjectReleaseEED1Ev+0x2c>)
  2f0346:	1c04      	adds	r4, r0, #0
  2f0348:	447b      	add	r3, pc
  2f034a:	589a      	ldr	r2, [r3, r2]
  2f034c:	3208      	adds	r2, #8
  2f034e:	6002      	str	r2, [r0, #0]
  2f0350:	4a07      	ldr	r2, [pc, #28]	(2f0370 <_ZN13ScriptCommandIN4Data13ObjectReleaseEED1Ev+0x30>)
  2f0352:	589a      	ldr	r2, [r3, r2]
  2f0354:	3208      	adds	r2, #8
  2f0356:	6082      	str	r2, [r0, #8]
  2f0358:	6940      	ldr	r0, [r0, #20]
  2f035a:	2800      	cmp	r0, #0
  2f035c:	d001      	beq.n	2f0362 <_ZN13ScriptCommandIN4Data13ObjectReleaseEED1Ev+0x22>
  2f035e:	f791 f85b 	bl	281418 <_ZdaPv>
  2f0362:	1c20      	adds	r0, r4, #0
  2f0364:	bd10      	pop	{r4, pc}
  2f0366:	46c0      	nop			(mov r8, r8)
  2f0368:	0038383c 	.word	0x0038383c
  2f036c:	00001608 	.word	0x00001608
  2f0370:	00002664 	.word	0x00002664
