/* _ZN4Data10PropAttachD0Ev
 * Data::PropAttach::~PropAttach()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56046
 * Address: 0x002f61d9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PropAttach
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56046
 * Status: analysis listing
 */

002f61d8 <_ZN4Data10PropAttachD0Ev>:
  2f61d8:	b510      	push	{r4, lr}
  2f61da:	4b08      	ldr	r3, [pc, #32]	(2f61fc <_ZN4Data10PropAttachD0Ev+0x24>)
  2f61dc:	4a08      	ldr	r2, [pc, #32]	(2f6200 <_ZN4Data10PropAttachD0Ev+0x28>)
  2f61de:	1c04      	adds	r4, r0, #0
  2f61e0:	447b      	add	r3, pc
  2f61e2:	589a      	ldr	r2, [r3, r2]
  2f61e4:	3208      	adds	r2, #8
  2f61e6:	6002      	str	r2, [r0, #0]
  2f61e8:	6900      	ldr	r0, [r0, #16]
  2f61ea:	2800      	cmp	r0, #0
  2f61ec:	d001      	beq.n	2f61f2 <_ZN4Data10PropAttachD0Ev+0x1a>
  2f61ee:	f78b f913 	bl	281418 <_ZdaPv>
  2f61f2:	1c20      	adds	r0, r4, #0
  2f61f4:	f78b f916 	bl	281424 <_ZdlPv>
  2f61f8:	1c20      	adds	r0, r4, #0
  2f61fa:	bd10      	pop	{r4, pc}
  2f61fc:	0037d9a4 	.word	0x0037d9a4
  2f6200:	00003598 	.word	0x00003598
