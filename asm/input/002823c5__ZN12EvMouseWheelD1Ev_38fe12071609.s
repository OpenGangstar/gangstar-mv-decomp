/* _ZN12EvMouseWheelD1Ev
 * EvMouseWheel::~EvMouseWheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55132
 * Address: 0x002823c5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvMouseWheel; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55132
 * Status: analysis listing
 */

002823c4 <_ZN12EvMouseWheelD1Ev>:
  2823c4:	4b03      	ldr	r3, [pc, #12]	(2823d4 <_ZN12EvMouseWheelD1Ev+0x10>)
  2823c6:	4a04      	ldr	r2, [pc, #16]	(2823d8 <_ZN12EvMouseWheelD1Ev+0x14>)
  2823c8:	447b      	add	r3, pc
  2823ca:	589a      	ldr	r2, [r3, r2]
  2823cc:	3208      	adds	r2, #8
  2823ce:	6002      	str	r2, [r0, #0]
  2823d0:	4770      	bx	lr
  2823d2:	46c0      	nop			(mov r8, r8)
  2823d4:	003f17bc 	.word	0x003f17bc
  2823d8:	0000092c 	.word	0x0000092c
