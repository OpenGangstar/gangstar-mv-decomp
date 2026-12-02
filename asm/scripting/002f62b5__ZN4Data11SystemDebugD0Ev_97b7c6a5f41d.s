/* _ZN4Data11SystemDebugD0Ev
 * Data::SystemDebug::~SystemDebug()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51649
 * Address: 0x002f62b5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemDebug
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51649
 * Status: analysis listing
 */

002f62b4 <_ZN4Data11SystemDebugD0Ev>:
  2f62b4:	b510      	push	{r4, lr}
  2f62b6:	4b08      	ldr	r3, [pc, #32]	(2f62d8 <_ZN4Data11SystemDebugD0Ev+0x24>)
  2f62b8:	4a08      	ldr	r2, [pc, #32]	(2f62dc <_ZN4Data11SystemDebugD0Ev+0x28>)
  2f62ba:	1c04      	adds	r4, r0, #0
  2f62bc:	447b      	add	r3, pc
  2f62be:	589a      	ldr	r2, [r3, r2]
  2f62c0:	3208      	adds	r2, #8
  2f62c2:	6002      	str	r2, [r0, #0]
  2f62c4:	68c0      	ldr	r0, [r0, #12]
  2f62c6:	2800      	cmp	r0, #0
  2f62c8:	d001      	beq.n	2f62ce <_ZN4Data11SystemDebugD0Ev+0x1a>
  2f62ca:	f78b f8a5 	bl	281418 <_ZdaPv>
  2f62ce:	1c20      	adds	r0, r4, #0
  2f62d0:	f78b f8a8 	bl	281424 <_ZdlPv>
  2f62d4:	1c20      	adds	r0, r4, #0
  2f62d6:	bd10      	pop	{r4, pc}
  2f62d8:	0037d8c8 	.word	0x0037d8c8
  2f62dc:	000022ec 	.word	0x000022ec
