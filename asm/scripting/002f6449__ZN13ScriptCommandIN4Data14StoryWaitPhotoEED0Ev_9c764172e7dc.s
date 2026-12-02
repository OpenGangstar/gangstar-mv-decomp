/* _ZN13ScriptCommandIN4Data14StoryWaitPhotoEED0Ev
 * ScriptCommand<Data::StoryWaitPhoto>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66345
 * Address: 0x002f6449  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66345
 * Status: analysis listing
 */

002f6448 <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED0Ev>:
  2f6448:	b510      	push	{r4, lr}
  2f644a:	4b0a      	ldr	r3, [pc, #40]	(2f6474 <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED0Ev+0x2c>)
  2f644c:	4a0a      	ldr	r2, [pc, #40]	(2f6478 <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED0Ev+0x30>)
  2f644e:	1c04      	adds	r4, r0, #0
  2f6450:	447b      	add	r3, pc
  2f6452:	589a      	ldr	r2, [r3, r2]
  2f6454:	3208      	adds	r2, #8
  2f6456:	6002      	str	r2, [r0, #0]
  2f6458:	4a08      	ldr	r2, [pc, #32]	(2f647c <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED0Ev+0x34>)
  2f645a:	589a      	ldr	r2, [r3, r2]
  2f645c:	3208      	adds	r2, #8
  2f645e:	6082      	str	r2, [r0, #8]
  2f6460:	6940      	ldr	r0, [r0, #20]
  2f6462:	2800      	cmp	r0, #0
  2f6464:	d001      	beq.n	2f646a <_ZN13ScriptCommandIN4Data14StoryWaitPhotoEED0Ev+0x22>
  2f6466:	f78a ffd7 	bl	281418 <_ZdaPv>
  2f646a:	1c20      	adds	r0, r4, #0
  2f646c:	f78a ffda 	bl	281424 <_ZdlPv>
  2f6470:	1c20      	adds	r0, r4, #0
  2f6472:	bd10      	pop	{r4, pc}
  2f6474:	0037d734 	.word	0x0037d734
  2f6478:	00002ef0 	.word	0x00002ef0
  2f647c:	00000cc4 	.word	0x00000cc4
