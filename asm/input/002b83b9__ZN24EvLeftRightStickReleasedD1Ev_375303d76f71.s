/* _ZN24EvLeftRightStickReleasedD1Ev
 * EvLeftRightStickReleased::~EvLeftRightStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53569
 * Address: 0x002b83b9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvLeftRightStickReleased
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53569
 * Status: analysis listing
 */

002b83b8 <_ZN24EvLeftRightStickReleasedD1Ev>:
  2b83b8:	4b03      	ldr	r3, [pc, #12]	(2b83c8 <_ZN24EvLeftRightStickReleasedD1Ev+0x10>)
  2b83ba:	4a04      	ldr	r2, [pc, #16]	(2b83cc <_ZN24EvLeftRightStickReleasedD1Ev+0x14>)
  2b83bc:	447b      	add	r3, pc
  2b83be:	589a      	ldr	r2, [r3, r2]
  2b83c0:	3208      	adds	r2, #8
  2b83c2:	6002      	str	r2, [r0, #0]
  2b83c4:	4770      	bx	lr
  2b83c6:	46c0      	nop			(mov r8, r8)
  2b83c8:	003bb7c8 	.word	0x003bb7c8
  2b83cc:	0000092c 	.word	0x0000092c
