/* _ZN18GSInterruptLoadingD2Ev
 * GSInterruptLoading::~GSInterruptLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59256
 * Address: 0x0029a9bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInterruptLoading
 * Source file candidate: GSInterruptLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59256
 * Status: analysis listing
 */

0029a9bc <_ZN18GSInterruptLoadingD2Ev>:
  29a9bc:	4b05      	ldr	r3, [pc, #20]	(29a9d4 <_ZN18GSInterruptLoadingD2Ev+0x18>)
  29a9be:	4a06      	ldr	r2, [pc, #24]	(29a9d8 <_ZN18GSInterruptLoadingD2Ev+0x1c>)
  29a9c0:	2100      	movs	r1, #0
  29a9c2:	447b      	add	r3, pc
  29a9c4:	589a      	ldr	r2, [r3, r2]
  29a9c6:	7011      	strb	r1, [r2, #0]
  29a9c8:	4a04      	ldr	r2, [pc, #16]	(29a9dc <_ZN18GSInterruptLoadingD2Ev+0x20>)
  29a9ca:	589a      	ldr	r2, [r3, r2]
  29a9cc:	3208      	adds	r2, #8
  29a9ce:	6002      	str	r2, [r0, #0]
  29a9d0:	4770      	bx	lr
  29a9d2:	46c0      	nop			(mov r8, r8)
  29a9d4:	003d91c2 	.word	0x003d91c2
  29a9d8:	00000578 	.word	0x00000578
  29a9dc:	00000a94 	.word	0x00000a94
