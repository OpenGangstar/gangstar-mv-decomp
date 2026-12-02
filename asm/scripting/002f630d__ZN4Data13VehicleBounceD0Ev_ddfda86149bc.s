/* _ZN4Data13VehicleBounceD0Ev
 * Data::VehicleBounce::~VehicleBounce()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51048
 * Address: 0x002f630d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleBounce
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51048
 * Status: analysis listing
 */

002f630c <_ZN4Data13VehicleBounceD0Ev>:
  2f630c:	b510      	push	{r4, lr}
  2f630e:	4b08      	ldr	r3, [pc, #32]	(2f6330 <_ZN4Data13VehicleBounceD0Ev+0x24>)
  2f6310:	4a08      	ldr	r2, [pc, #32]	(2f6334 <_ZN4Data13VehicleBounceD0Ev+0x28>)
  2f6312:	1c04      	adds	r4, r0, #0
  2f6314:	447b      	add	r3, pc
  2f6316:	589a      	ldr	r2, [r3, r2]
  2f6318:	3208      	adds	r2, #8
  2f631a:	6002      	str	r2, [r0, #0]
  2f631c:	6940      	ldr	r0, [r0, #20]
  2f631e:	2800      	cmp	r0, #0
  2f6320:	d001      	beq.n	2f6326 <_ZN4Data13VehicleBounceD0Ev+0x1a>
  2f6322:	f78b f879 	bl	281418 <_ZdaPv>
  2f6326:	1c20      	adds	r0, r4, #0
  2f6328:	f78b f87c 	bl	281424 <_ZdlPv>
  2f632c:	1c20      	adds	r0, r4, #0
  2f632e:	bd10      	pop	{r4, pc}
  2f6330:	0037d870 	.word	0x0037d870
  2f6334:	00001e6c 	.word	0x00001e6c
