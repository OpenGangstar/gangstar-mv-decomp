/* _ZN15EvWheelReleasedD0Ev
 * EvWheelReleased::~EvWheelReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68424
 * Address: 0x002c08a1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvWheelReleased; source-marker subsystem differs:vehicles
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68424
 * Status: analysis listing
 */

002c08a0 <_ZN15EvWheelReleasedD0Ev>:
  2c08a0:	b510      	push	{r4, lr}
  2c08a2:	4b05      	ldr	r3, [pc, #20]	(2c08b8 <_ZN15EvWheelReleasedD0Ev+0x18>)
  2c08a4:	4a05      	ldr	r2, [pc, #20]	(2c08bc <_ZN15EvWheelReleasedD0Ev+0x1c>)
  2c08a6:	1c04      	adds	r4, r0, #0
  2c08a8:	447b      	add	r3, pc
  2c08aa:	589a      	ldr	r2, [r3, r2]
  2c08ac:	3208      	adds	r2, #8
  2c08ae:	6002      	str	r2, [r0, #0]
  2c08b0:	f7c0 fdb8 	bl	281424 <_ZdlPv>
  2c08b4:	1c20      	adds	r0, r4, #0
  2c08b6:	bd10      	pop	{r4, pc}
  2c08b8:	003b32dc 	.word	0x003b32dc
  2c08bc:	0000092c 	.word	0x0000092c
