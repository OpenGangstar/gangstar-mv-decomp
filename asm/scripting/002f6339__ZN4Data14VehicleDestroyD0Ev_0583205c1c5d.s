/* _ZN4Data14VehicleDestroyD0Ev
 * Data::VehicleDestroy::~VehicleDestroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72031
 * Address: 0x002f6339  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleDestroy
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72031
 * Status: analysis listing
 */

002f6338 <_ZN4Data14VehicleDestroyD0Ev>:
  2f6338:	b510      	push	{r4, lr}
  2f633a:	4b08      	ldr	r3, [pc, #32]	(2f635c <_ZN4Data14VehicleDestroyD0Ev+0x24>)
  2f633c:	4a08      	ldr	r2, [pc, #32]	(2f6360 <_ZN4Data14VehicleDestroyD0Ev+0x28>)
  2f633e:	1c04      	adds	r4, r0, #0
  2f6340:	447b      	add	r3, pc
  2f6342:	589a      	ldr	r2, [r3, r2]
  2f6344:	3208      	adds	r2, #8
  2f6346:	6002      	str	r2, [r0, #0]
  2f6348:	68c0      	ldr	r0, [r0, #12]
  2f634a:	2800      	cmp	r0, #0
  2f634c:	d001      	beq.n	2f6352 <_ZN4Data14VehicleDestroyD0Ev+0x1a>
  2f634e:	f78b f863 	bl	281418 <_ZdaPv>
  2f6352:	1c20      	adds	r0, r4, #0
  2f6354:	f78b f866 	bl	281424 <_ZdlPv>
  2f6358:	1c20      	adds	r0, r4, #0
  2f635a:	bd10      	pop	{r4, pc}
  2f635c:	0037d844 	.word	0x0037d844
  2f6360:	00002e60 	.word	0x00002e60
