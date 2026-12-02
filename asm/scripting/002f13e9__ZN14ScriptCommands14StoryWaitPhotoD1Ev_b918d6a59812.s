/* _ZN14ScriptCommands14StoryWaitPhotoD1Ev
 * ScriptCommands::StoryWaitPhoto::~StoryWaitPhoto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68747
 * Address: 0x002f13e9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68747
 * Status: analysis listing
 */

002f13e8 <_ZN14ScriptCommands14StoryWaitPhotoD1Ev>:
  2f13e8:	b510      	push	{r4, lr}
  2f13ea:	4b09      	ldr	r3, [pc, #36]	(2f1410 <_ZN14ScriptCommands14StoryWaitPhotoD1Ev+0x28>)
  2f13ec:	4a09      	ldr	r2, [pc, #36]	(2f1414 <_ZN14ScriptCommands14StoryWaitPhotoD1Ev+0x2c>)
  2f13ee:	1c04      	adds	r4, r0, #0
  2f13f0:	447b      	add	r3, pc
  2f13f2:	589a      	ldr	r2, [r3, r2]
  2f13f4:	3208      	adds	r2, #8
  2f13f6:	6002      	str	r2, [r0, #0]
  2f13f8:	4a07      	ldr	r2, [pc, #28]	(2f1418 <_ZN14ScriptCommands14StoryWaitPhotoD1Ev+0x30>)
  2f13fa:	589a      	ldr	r2, [r3, r2]
  2f13fc:	3208      	adds	r2, #8
  2f13fe:	6082      	str	r2, [r0, #8]
  2f1400:	6940      	ldr	r0, [r0, #20]
  2f1402:	2800      	cmp	r0, #0
  2f1404:	d001      	beq.n	2f140a <_ZN14ScriptCommands14StoryWaitPhotoD1Ev+0x22>
  2f1406:	f790 f807 	bl	281418 <_ZdaPv>
  2f140a:	1c20      	adds	r0, r4, #0
  2f140c:	bd10      	pop	{r4, pc}
  2f140e:	46c0      	nop			(mov r8, r8)
  2f1410:	00382794 	.word	0x00382794
  2f1414:	00002ef0 	.word	0x00002ef0
  2f1418:	00000cc4 	.word	0x00000cc4
