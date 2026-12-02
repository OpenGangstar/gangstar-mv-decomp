/* _ZN7Point2DIsED1Ev
 * Point2D<short>::~Point2D()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50602
 * Address: 0x002b841d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Point2D; source-marker subsystem differs:input
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50602
 * Status: analysis listing
 */

002b841c <_ZN7Point2DIsED1Ev>:
  2b841c:	4b03      	ldr	r3, [pc, #12]	(2b842c <_ZN7Point2DIsED1Ev+0x10>)
  2b841e:	4a04      	ldr	r2, [pc, #16]	(2b8430 <_ZN7Point2DIsED1Ev+0x14>)
  2b8420:	447b      	add	r3, pc
  2b8422:	589a      	ldr	r2, [r3, r2]
  2b8424:	3208      	adds	r2, #8
  2b8426:	6002      	str	r2, [r0, #0]
  2b8428:	4770      	bx	lr
  2b842a:	46c0      	nop			(mov r8, r8)
  2b842c:	003bb764 	.word	0x003bb764
  2b8430:	00001940 	.word	0x00001940
