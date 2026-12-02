/* _ZN5GSIGPC1Ev
 * GSIGP::GSIGP()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68354
 * Address: 0x0029a1d5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSIGP
 * Source file candidate: GSIGP.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68354
 * Status: analysis listing
 */

0029a1d4 <_ZN5GSIGPC1Ev>:
  29a1d4:	4b03      	ldr	r3, [pc, #12]	(29a1e4 <_ZN5GSIGPC1Ev+0x10>)
  29a1d6:	4a04      	ldr	r2, [pc, #16]	(29a1e8 <_ZN5GSIGPC1Ev+0x14>)
  29a1d8:	447b      	add	r3, pc
  29a1da:	589a      	ldr	r2, [r3, r2]
  29a1dc:	3208      	adds	r2, #8
  29a1de:	6002      	str	r2, [r0, #0]
  29a1e0:	4770      	bx	lr
  29a1e2:	46c0      	nop			(mov r8, r8)
  29a1e4:	003d99ac 	.word	0x003d99ac
  29a1e8:	0000172c 	.word	0x0000172c
