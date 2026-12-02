/* _ZN4Data26ObjectSetRandomDestinationD0Ev
 * Data::ObjectSetRandomDestination::~ObjectSetRandomDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50581
 * Address: 0x002f60d1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetRandomDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50581
 * Status: analysis listing
 */

002f60d0 <_ZN4Data26ObjectSetRandomDestinationD0Ev>:
  2f60d0:	b510      	push	{r4, lr}
  2f60d2:	4b08      	ldr	r3, [pc, #32]	(2f60f4 <_ZN4Data26ObjectSetRandomDestinationD0Ev+0x24>)
  2f60d4:	4a08      	ldr	r2, [pc, #32]	(2f60f8 <_ZN4Data26ObjectSetRandomDestinationD0Ev+0x28>)
  2f60d6:	1c04      	adds	r4, r0, #0
  2f60d8:	447b      	add	r3, pc
  2f60da:	589a      	ldr	r2, [r3, r2]
  2f60dc:	3208      	adds	r2, #8
  2f60de:	6002      	str	r2, [r0, #0]
  2f60e0:	68c0      	ldr	r0, [r0, #12]
  2f60e2:	2800      	cmp	r0, #0
  2f60e4:	d001      	beq.n	2f60ea <_ZN4Data26ObjectSetRandomDestinationD0Ev+0x1a>
  2f60e6:	f78b f997 	bl	281418 <_ZdaPv>
  2f60ea:	1c20      	adds	r0, r4, #0
  2f60ec:	f78b f99a 	bl	281424 <_ZdlPv>
  2f60f0:	1c20      	adds	r0, r4, #0
  2f60f2:	bd10      	pop	{r4, pc}
  2f60f4:	0037daac 	.word	0x0037daac
  2f60f8:	00002970 	.word	0x00002970
