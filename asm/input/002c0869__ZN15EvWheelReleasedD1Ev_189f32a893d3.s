/* _ZN15EvWheelReleasedD1Ev
 * EvWheelReleased::~EvWheelReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66620
 * Address: 0x002c0869  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvWheelReleased; source-marker subsystem differs:vehicles
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66620
 * Status: analysis listing
 */

002c0868 <_ZN15EvWheelReleasedD1Ev>:
  2c0868:	4b03      	ldr	r3, [pc, #12]	(2c0878 <_ZN15EvWheelReleasedD1Ev+0x10>)
  2c086a:	4a04      	ldr	r2, [pc, #16]	(2c087c <_ZN15EvWheelReleasedD1Ev+0x14>)
  2c086c:	447b      	add	r3, pc
  2c086e:	589a      	ldr	r2, [r3, r2]
  2c0870:	3208      	adds	r2, #8
  2c0872:	6002      	str	r2, [r0, #0]
  2c0874:	4770      	bx	lr
  2c0876:	46c0      	nop			(mov r8, r8)
  2c0878:	003b3318 	.word	0x003b3318
  2c087c:	0000092c 	.word	0x0000092c
