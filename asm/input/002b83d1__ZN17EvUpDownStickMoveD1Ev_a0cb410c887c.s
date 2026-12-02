/* _ZN17EvUpDownStickMoveD1Ev
 * EvUpDownStickMove::~EvUpDownStickMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69032
 * Address: 0x002b83d1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvUpDownStickMove
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69032
 * Status: analysis listing
 */

002b83d0 <_ZN17EvUpDownStickMoveD1Ev>:
  2b83d0:	4b03      	ldr	r3, [pc, #12]	(2b83e0 <_ZN17EvUpDownStickMoveD1Ev+0x10>)
  2b83d2:	4a04      	ldr	r2, [pc, #16]	(2b83e4 <_ZN17EvUpDownStickMoveD1Ev+0x14>)
  2b83d4:	447b      	add	r3, pc
  2b83d6:	589a      	ldr	r2, [r3, r2]
  2b83d8:	3208      	adds	r2, #8
  2b83da:	6002      	str	r2, [r0, #0]
  2b83dc:	4770      	bx	lr
  2b83de:	46c0      	nop			(mov r8, r8)
  2b83e0:	003bb7b0 	.word	0x003bb7b0
  2b83e4:	0000092c 	.word	0x0000092c
