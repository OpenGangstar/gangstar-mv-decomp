/* _ZN4Data12ActorCopStopD0Ev
 * Data::ActorCopStop::~ActorCopStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62596
 * Address: 0x002f549d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCopStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62596
 * Status: analysis listing
 */

002f549c <_ZN4Data12ActorCopStopD0Ev>:
  2f549c:	b510      	push	{r4, lr}
  2f549e:	4b08      	ldr	r3, [pc, #32]	(2f54c0 <_ZN4Data12ActorCopStopD0Ev+0x24>)
  2f54a0:	4a08      	ldr	r2, [pc, #32]	(2f54c4 <_ZN4Data12ActorCopStopD0Ev+0x28>)
  2f54a2:	1c04      	adds	r4, r0, #0
  2f54a4:	447b      	add	r3, pc
  2f54a6:	589a      	ldr	r2, [r3, r2]
  2f54a8:	3208      	adds	r2, #8
  2f54aa:	6002      	str	r2, [r0, #0]
  2f54ac:	68c0      	ldr	r0, [r0, #12]
  2f54ae:	2800      	cmp	r0, #0
  2f54b0:	d001      	beq.n	2f54b6 <_ZN4Data12ActorCopStopD0Ev+0x1a>
  2f54b2:	f78b ffb1 	bl	281418 <_ZdaPv>
  2f54b6:	1c20      	adds	r0, r4, #0
  2f54b8:	f78b ffb4 	bl	281424 <_ZdlPv>
  2f54bc:	1c20      	adds	r0, r4, #0
  2f54be:	bd10      	pop	{r4, pc}
  2f54c0:	0037e6e0 	.word	0x0037e6e0
  2f54c4:	00002ce0 	.word	0x00002ce0
