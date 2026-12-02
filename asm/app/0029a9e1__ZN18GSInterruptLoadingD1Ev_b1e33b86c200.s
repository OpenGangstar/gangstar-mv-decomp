/* _ZN18GSInterruptLoadingD1Ev
 * GSInterruptLoading::~GSInterruptLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53873
 * Address: 0x0029a9e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInterruptLoading
 * Source file candidate: GSInterruptLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53873
 * Status: analysis listing
 */

0029a9e0 <_ZN18GSInterruptLoadingD1Ev>:
  29a9e0:	4b05      	ldr	r3, [pc, #20]	(29a9f8 <_ZN18GSInterruptLoadingD1Ev+0x18>)
  29a9e2:	4a06      	ldr	r2, [pc, #24]	(29a9fc <_ZN18GSInterruptLoadingD1Ev+0x1c>)
  29a9e4:	2100      	movs	r1, #0
  29a9e6:	447b      	add	r3, pc
  29a9e8:	589a      	ldr	r2, [r3, r2]
  29a9ea:	7011      	strb	r1, [r2, #0]
  29a9ec:	4a04      	ldr	r2, [pc, #16]	(29aa00 <_ZN18GSInterruptLoadingD1Ev+0x20>)
  29a9ee:	589a      	ldr	r2, [r3, r2]
  29a9f0:	3208      	adds	r2, #8
  29a9f2:	6002      	str	r2, [r0, #0]
  29a9f4:	4770      	bx	lr
  29a9f6:	46c0      	nop			(mov r8, r8)
  29a9f8:	003d919e 	.word	0x003d919e
  29a9fc:	00000578 	.word	0x00000578
  29aa00:	00000a94 	.word	0x00000a94
