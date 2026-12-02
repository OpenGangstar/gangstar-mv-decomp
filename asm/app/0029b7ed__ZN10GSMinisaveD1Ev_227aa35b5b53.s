/* _ZN10GSMinisaveD1Ev
 * GSMinisave::~GSMinisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46527
 * Address: 0x0029b7ed  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMinisave
 * Source file candidate: GSMinisave.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46527
 * Status: analysis listing
 */

0029b7ec <_ZN10GSMinisaveD1Ev>:
  29b7ec:	4b03      	ldr	r3, [pc, #12]	(29b7fc <_ZN10GSMinisaveD1Ev+0x10>)
  29b7ee:	4a04      	ldr	r2, [pc, #16]	(29b800 <_ZN10GSMinisaveD1Ev+0x14>)
  29b7f0:	447b      	add	r3, pc
  29b7f2:	589a      	ldr	r2, [r3, r2]
  29b7f4:	3208      	adds	r2, #8
  29b7f6:	6002      	str	r2, [r0, #0]
  29b7f8:	4770      	bx	lr
  29b7fa:	46c0      	nop			(mov r8, r8)
  29b7fc:	003d8394 	.word	0x003d8394
  29b800:	00000a94 	.word	0x00000a94
