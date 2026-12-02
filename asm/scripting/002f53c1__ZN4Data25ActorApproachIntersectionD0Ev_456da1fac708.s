/* _ZN4Data25ActorApproachIntersectionD0Ev
 * Data::ActorApproachIntersection::~ActorApproachIntersection()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53790
 * Address: 0x002f53c1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorApproachIntersection
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53790
 * Status: analysis listing
 */

002f53c0 <_ZN4Data25ActorApproachIntersectionD0Ev>:
  2f53c0:	b510      	push	{r4, lr}
  2f53c2:	4b08      	ldr	r3, [pc, #32]	(2f53e4 <_ZN4Data25ActorApproachIntersectionD0Ev+0x24>)
  2f53c4:	4a08      	ldr	r2, [pc, #32]	(2f53e8 <_ZN4Data25ActorApproachIntersectionD0Ev+0x28>)
  2f53c6:	1c04      	adds	r4, r0, #0
  2f53c8:	447b      	add	r3, pc
  2f53ca:	589a      	ldr	r2, [r3, r2]
  2f53cc:	3208      	adds	r2, #8
  2f53ce:	6002      	str	r2, [r0, #0]
  2f53d0:	68c0      	ldr	r0, [r0, #12]
  2f53d2:	2800      	cmp	r0, #0
  2f53d4:	d001      	beq.n	2f53da <_ZN4Data25ActorApproachIntersectionD0Ev+0x1a>
  2f53d6:	f78c f81f 	bl	281418 <_ZdaPv>
  2f53da:	1c20      	adds	r0, r4, #0
  2f53dc:	f78c f822 	bl	281424 <_ZdlPv>
  2f53e0:	1c20      	adds	r0, r4, #0
  2f53e2:	bd10      	pop	{r4, pc}
  2f53e4:	0037e7bc 	.word	0x0037e7bc
  2f53e8:	000016f4 	.word	0x000016f4
