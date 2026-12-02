/* _ZN13EvMouseButtonD1Ev
 * EvMouseButton::~EvMouseButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63239
 * Address: 0x002823ad  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvMouseButton; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63239
 * Status: analysis listing
 */

002823ac <_ZN13EvMouseButtonD1Ev>:
  2823ac:	4b03      	ldr	r3, [pc, #12]	(2823bc <_ZN13EvMouseButtonD1Ev+0x10>)
  2823ae:	4a04      	ldr	r2, [pc, #16]	(2823c0 <_ZN13EvMouseButtonD1Ev+0x14>)
  2823b0:	447b      	add	r3, pc
  2823b2:	589a      	ldr	r2, [r3, r2]
  2823b4:	3208      	adds	r2, #8
  2823b6:	6002      	str	r2, [r0, #0]
  2823b8:	4770      	bx	lr
  2823ba:	46c0      	nop			(mov r8, r8)
  2823bc:	003f17d4 	.word	0x003f17d4
  2823c0:	0000092c 	.word	0x0000092c
