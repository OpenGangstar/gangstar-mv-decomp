/* _ZN4Data9ActorDownD0Ev
 * Data::ActorDown::~ActorDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52028
 * Address: 0x002f554d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDown
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52028
 * Status: analysis listing
 */

002f554c <_ZN4Data9ActorDownD0Ev>:
  2f554c:	b510      	push	{r4, lr}
  2f554e:	4b08      	ldr	r3, [pc, #32]	(2f5570 <_ZN4Data9ActorDownD0Ev+0x24>)
  2f5550:	4a08      	ldr	r2, [pc, #32]	(2f5574 <_ZN4Data9ActorDownD0Ev+0x28>)
  2f5552:	1c04      	adds	r4, r0, #0
  2f5554:	447b      	add	r3, pc
  2f5556:	589a      	ldr	r2, [r3, r2]
  2f5558:	3208      	adds	r2, #8
  2f555a:	6002      	str	r2, [r0, #0]
  2f555c:	68c0      	ldr	r0, [r0, #12]
  2f555e:	2800      	cmp	r0, #0
  2f5560:	d001      	beq.n	2f5566 <_ZN4Data9ActorDownD0Ev+0x1a>
  2f5562:	f78b ff59 	bl	281418 <_ZdaPv>
  2f5566:	1c20      	adds	r0, r4, #0
  2f5568:	f78b ff5c 	bl	281424 <_ZdlPv>
  2f556c:	1c20      	adds	r0, r4, #0
  2f556e:	bd10      	pop	{r4, pc}
  2f5570:	0037e630 	.word	0x0037e630
  2f5574:	000016d8 	.word	0x000016d8
