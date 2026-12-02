/* _ZN11EvStickMoveD1Ev
 * EvStickMove::~EvStickMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66312
 * Address: 0x002b8371  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvStickMove
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66312
 * Status: analysis listing
 */

002b8370 <_ZN11EvStickMoveD1Ev>:
  2b8370:	4b03      	ldr	r3, [pc, #12]	(2b8380 <_ZN11EvStickMoveD1Ev+0x10>)
  2b8372:	4a04      	ldr	r2, [pc, #16]	(2b8384 <_ZN11EvStickMoveD1Ev+0x14>)
  2b8374:	447b      	add	r3, pc
  2b8376:	589a      	ldr	r2, [r3, r2]
  2b8378:	3208      	adds	r2, #8
  2b837a:	6002      	str	r2, [r0, #0]
  2b837c:	4770      	bx	lr
  2b837e:	46c0      	nop			(mov r8, r8)
  2b8380:	003bb810 	.word	0x003bb810
  2b8384:	0000092c 	.word	0x0000092c
