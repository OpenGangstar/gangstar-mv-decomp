/* _ZN5GSIGPD2Ev
 * GSIGP::~GSIGP()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54951
 * Address: 0x0029a1ed  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSIGP
 * Source file candidate: GSIGP.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54951
 * Status: analysis listing
 */

0029a1ec <_ZN5GSIGPD2Ev>:
  29a1ec:	4b03      	ldr	r3, [pc, #12]	(29a1fc <_ZN5GSIGPD2Ev+0x10>)
  29a1ee:	4a04      	ldr	r2, [pc, #16]	(29a200 <_ZN5GSIGPD2Ev+0x14>)
  29a1f0:	447b      	add	r3, pc
  29a1f2:	589a      	ldr	r2, [r3, r2]
  29a1f4:	3208      	adds	r2, #8
  29a1f6:	6002      	str	r2, [r0, #0]
  29a1f8:	4770      	bx	lr
  29a1fa:	46c0      	nop			(mov r8, r8)
  29a1fc:	003d9994 	.word	0x003d9994
  29a200:	00000a94 	.word	0x00000a94
