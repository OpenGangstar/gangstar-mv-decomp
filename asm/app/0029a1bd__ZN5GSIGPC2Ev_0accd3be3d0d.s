/* _ZN5GSIGPC2Ev
 * GSIGP::GSIGP()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72522
 * Address: 0x0029a1bd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSIGP
 * Source file candidate: GSIGP.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72522
 * Status: analysis listing
 */

0029a1bc <_ZN5GSIGPC2Ev>:
  29a1bc:	4b03      	ldr	r3, [pc, #12]	(29a1cc <_ZN5GSIGPC2Ev+0x10>)
  29a1be:	4a04      	ldr	r2, [pc, #16]	(29a1d0 <_ZN5GSIGPC2Ev+0x14>)
  29a1c0:	447b      	add	r3, pc
  29a1c2:	589a      	ldr	r2, [r3, r2]
  29a1c4:	3208      	adds	r2, #8
  29a1c6:	6002      	str	r2, [r0, #0]
  29a1c8:	4770      	bx	lr
  29a1ca:	46c0      	nop			(mov r8, r8)
  29a1cc:	003d99c4 	.word	0x003d99c4
  29a1d0:	0000172c 	.word	0x0000172c
