/* _ZN4Data15StoryWaitBeatenD1Ev
 * Data::StoryWaitBeaten::~StoryWaitBeaten()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46221
 * Address: 0x002f10dd  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitBeaten
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46221
 * Status: analysis listing
 */

002f10dc <_ZN4Data15StoryWaitBeatenD1Ev>:
  2f10dc:	b510      	push	{r4, lr}
  2f10de:	4b11      	ldr	r3, [pc, #68]	(2f1124 <_ZN4Data15StoryWaitBeatenD1Ev+0x48>)
  2f10e0:	4a11      	ldr	r2, [pc, #68]	(2f1128 <_ZN4Data15StoryWaitBeatenD1Ev+0x4c>)
  2f10e2:	1c04      	adds	r4, r0, #0
  2f10e4:	447b      	add	r3, pc
  2f10e6:	589a      	ldr	r2, [r3, r2]
  2f10e8:	3208      	adds	r2, #8
  2f10ea:	6002      	str	r2, [r0, #0]
  2f10ec:	68c0      	ldr	r0, [r0, #12]
  2f10ee:	2800      	cmp	r0, #0
  2f10f0:	d001      	beq.n	2f10f6 <_ZN4Data15StoryWaitBeatenD1Ev+0x1a>
  2f10f2:	f790 f991 	bl	281418 <_ZdaPv>
  2f10f6:	6960      	ldr	r0, [r4, #20]
  2f10f8:	2800      	cmp	r0, #0
  2f10fa:	d001      	beq.n	2f1100 <_ZN4Data15StoryWaitBeatenD1Ev+0x24>
  2f10fc:	f790 f98c 	bl	281418 <_ZdaPv>
  2f1100:	69e0      	ldr	r0, [r4, #28]
  2f1102:	2800      	cmp	r0, #0
  2f1104:	d001      	beq.n	2f110a <_ZN4Data15StoryWaitBeatenD1Ev+0x2e>
  2f1106:	f790 f987 	bl	281418 <_ZdaPv>
  2f110a:	6a60      	ldr	r0, [r4, #36]
  2f110c:	2800      	cmp	r0, #0
  2f110e:	d001      	beq.n	2f1114 <_ZN4Data15StoryWaitBeatenD1Ev+0x38>
  2f1110:	f790 f982 	bl	281418 <_ZdaPv>
  2f1114:	6ae0      	ldr	r0, [r4, #44]
  2f1116:	2800      	cmp	r0, #0
  2f1118:	d001      	beq.n	2f111e <_ZN4Data15StoryWaitBeatenD1Ev+0x42>
  2f111a:	f790 f97d 	bl	281418 <_ZdaPv>
  2f111e:	1c20      	adds	r0, r4, #0
  2f1120:	bd10      	pop	{r4, pc}
  2f1122:	46c0      	nop			(mov r8, r8)
  2f1124:	00382aa0 	.word	0x00382aa0
  2f1128:	00003228 	.word	0x00003228
