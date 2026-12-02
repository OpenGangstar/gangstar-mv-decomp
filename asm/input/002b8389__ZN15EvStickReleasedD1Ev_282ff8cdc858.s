/* _ZN15EvStickReleasedD1Ev
 * EvStickReleased::~EvStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54243
 * Address: 0x002b8389  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvStickReleased
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54243
 * Status: analysis listing
 */

002b8388 <_ZN15EvStickReleasedD1Ev>:
  2b8388:	4b03      	ldr	r3, [pc, #12]	(2b8398 <_ZN15EvStickReleasedD1Ev+0x10>)
  2b838a:	4a04      	ldr	r2, [pc, #16]	(2b839c <_ZN15EvStickReleasedD1Ev+0x14>)
  2b838c:	447b      	add	r3, pc
  2b838e:	589a      	ldr	r2, [r3, r2]
  2b8390:	3208      	adds	r2, #8
  2b8392:	6002      	str	r2, [r0, #0]
  2b8394:	4770      	bx	lr
  2b8396:	46c0      	nop			(mov r8, r8)
  2b8398:	003bb7f8 	.word	0x003bb7f8
  2b839c:	0000092c 	.word	0x0000092c
