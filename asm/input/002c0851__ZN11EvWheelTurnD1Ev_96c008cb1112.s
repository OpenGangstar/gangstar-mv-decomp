/* _ZN11EvWheelTurnD1Ev
 * EvWheelTurn::~EvWheelTurn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67362
 * Address: 0x002c0851  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvWheelTurn; source-marker subsystem differs:vehicles
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67362
 * Status: analysis listing
 */

002c0850 <_ZN11EvWheelTurnD1Ev>:
  2c0850:	4b03      	ldr	r3, [pc, #12]	(2c0860 <_ZN11EvWheelTurnD1Ev+0x10>)
  2c0852:	4a04      	ldr	r2, [pc, #16]	(2c0864 <_ZN11EvWheelTurnD1Ev+0x14>)
  2c0854:	447b      	add	r3, pc
  2c0856:	589a      	ldr	r2, [r3, r2]
  2c0858:	3208      	adds	r2, #8
  2c085a:	6002      	str	r2, [r0, #0]
  2c085c:	4770      	bx	lr
  2c085e:	46c0      	nop			(mov r8, r8)
  2c0860:	003b3330 	.word	0x003b3330
  2c0864:	0000092c 	.word	0x0000092c
