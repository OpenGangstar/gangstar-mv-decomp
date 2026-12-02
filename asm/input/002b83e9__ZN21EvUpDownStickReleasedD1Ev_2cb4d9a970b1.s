/* _ZN21EvUpDownStickReleasedD1Ev
 * EvUpDownStickReleased::~EvUpDownStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61044
 * Address: 0x002b83e9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvUpDownStickReleased
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61044
 * Status: analysis listing
 */

002b83e8 <_ZN21EvUpDownStickReleasedD1Ev>:
  2b83e8:	4b03      	ldr	r3, [pc, #12]	(2b83f8 <_ZN21EvUpDownStickReleasedD1Ev+0x10>)
  2b83ea:	4a04      	ldr	r2, [pc, #16]	(2b83fc <_ZN21EvUpDownStickReleasedD1Ev+0x14>)
  2b83ec:	447b      	add	r3, pc
  2b83ee:	589a      	ldr	r2, [r3, r2]
  2b83f0:	3208      	adds	r2, #8
  2b83f2:	6002      	str	r2, [r0, #0]
  2b83f4:	4770      	bx	lr
  2b83f6:	46c0      	nop			(mov r8, r8)
  2b83f8:	003bb798 	.word	0x003bb798
  2b83fc:	0000092c 	.word	0x0000092c
