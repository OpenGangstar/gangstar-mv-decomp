/* _ZN4Data15VehicleSetSpeedD0Ev
 * Data::VehicleSetSpeed::~VehicleSetSpeed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54955
 * Address: 0x002f6391  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleSetSpeed
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54955
 * Status: analysis listing
 */

002f6390 <_ZN4Data15VehicleSetSpeedD0Ev>:
  2f6390:	b510      	push	{r4, lr}
  2f6392:	4b08      	ldr	r3, [pc, #32]	(2f63b4 <_ZN4Data15VehicleSetSpeedD0Ev+0x24>)
  2f6394:	4a08      	ldr	r2, [pc, #32]	(2f63b8 <_ZN4Data15VehicleSetSpeedD0Ev+0x28>)
  2f6396:	1c04      	adds	r4, r0, #0
  2f6398:	447b      	add	r3, pc
  2f639a:	589a      	ldr	r2, [r3, r2]
  2f639c:	3208      	adds	r2, #8
  2f639e:	6002      	str	r2, [r0, #0]
  2f63a0:	6900      	ldr	r0, [r0, #16]
  2f63a2:	2800      	cmp	r0, #0
  2f63a4:	d001      	beq.n	2f63aa <_ZN4Data15VehicleSetSpeedD0Ev+0x1a>
  2f63a6:	f78b f837 	bl	281418 <_ZdaPv>
  2f63aa:	1c20      	adds	r0, r4, #0
  2f63ac:	f78b f83a 	bl	281424 <_ZdlPv>
  2f63b0:	1c20      	adds	r0, r4, #0
  2f63b2:	bd10      	pop	{r4, pc}
  2f63b4:	0037d7ec 	.word	0x0037d7ec
  2f63b8:	00001904 	.word	0x00001904
