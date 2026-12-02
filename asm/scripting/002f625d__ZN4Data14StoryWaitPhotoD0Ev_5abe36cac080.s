/* _ZN4Data14StoryWaitPhotoD0Ev
 * Data::StoryWaitPhoto::~StoryWaitPhoto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50279
 * Address: 0x002f625d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitPhoto
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50279
 * Status: analysis listing
 */

002f625c <_ZN4Data14StoryWaitPhotoD0Ev>:
  2f625c:	b510      	push	{r4, lr}
  2f625e:	4b08      	ldr	r3, [pc, #32]	(2f6280 <_ZN4Data14StoryWaitPhotoD0Ev+0x24>)
  2f6260:	4a08      	ldr	r2, [pc, #32]	(2f6284 <_ZN4Data14StoryWaitPhotoD0Ev+0x28>)
  2f6262:	1c04      	adds	r4, r0, #0
  2f6264:	447b      	add	r3, pc
  2f6266:	589a      	ldr	r2, [r3, r2]
  2f6268:	3208      	adds	r2, #8
  2f626a:	6002      	str	r2, [r0, #0]
  2f626c:	68c0      	ldr	r0, [r0, #12]
  2f626e:	2800      	cmp	r0, #0
  2f6270:	d001      	beq.n	2f6276 <_ZN4Data14StoryWaitPhotoD0Ev+0x1a>
  2f6272:	f78b f8d1 	bl	281418 <_ZdaPv>
  2f6276:	1c20      	adds	r0, r4, #0
  2f6278:	f78b f8d4 	bl	281424 <_ZdlPv>
  2f627c:	1c20      	adds	r0, r4, #0
  2f627e:	bd10      	pop	{r4, pc}
  2f6280:	0037d920 	.word	0x0037d920
  2f6284:	00000cc4 	.word	0x00000cc4
