/* _ZN20EvLeftRightStickMoveD1Ev
 * EvLeftRightStickMove::~EvLeftRightStickMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71767
 * Address: 0x002b83a1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvLeftRightStickMove
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71767
 * Status: analysis listing
 */

002b83a0 <_ZN20EvLeftRightStickMoveD1Ev>:
  2b83a0:	4b03      	ldr	r3, [pc, #12]	(2b83b0 <_ZN20EvLeftRightStickMoveD1Ev+0x10>)
  2b83a2:	4a04      	ldr	r2, [pc, #16]	(2b83b4 <_ZN20EvLeftRightStickMoveD1Ev+0x14>)
  2b83a4:	447b      	add	r3, pc
  2b83a6:	589a      	ldr	r2, [r3, r2]
  2b83a8:	3208      	adds	r2, #8
  2b83aa:	6002      	str	r2, [r0, #0]
  2b83ac:	4770      	bx	lr
  2b83ae:	46c0      	nop			(mov r8, r8)
  2b83b0:	003bb7e0 	.word	0x003bb7e0
  2b83b4:	0000092c 	.word	0x0000092c
