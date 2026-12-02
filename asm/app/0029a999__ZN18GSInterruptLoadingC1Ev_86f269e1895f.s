/* _ZN18GSInterruptLoadingC1Ev
 * GSInterruptLoading::GSInterruptLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63399
 * Address: 0x0029a999  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInterruptLoading
 * Source file candidate: GSInterruptLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63399
 * Status: analysis listing
 */

0029a998 <_ZN18GSInterruptLoadingC1Ev>:
  29a998:	4b05      	ldr	r3, [pc, #20]	(29a9b0 <_ZN18GSInterruptLoadingC1Ev+0x18>)
  29a99a:	4a06      	ldr	r2, [pc, #24]	(29a9b4 <_ZN18GSInterruptLoadingC1Ev+0x1c>)
  29a99c:	447b      	add	r3, pc
  29a99e:	589a      	ldr	r2, [r3, r2]
  29a9a0:	3208      	adds	r2, #8
  29a9a2:	6002      	str	r2, [r0, #0]
  29a9a4:	4a04      	ldr	r2, [pc, #16]	(29a9b8 <_ZN18GSInterruptLoadingC1Ev+0x20>)
  29a9a6:	589b      	ldr	r3, [r3, r2]
  29a9a8:	2201      	movs	r2, #1
  29a9aa:	701a      	strb	r2, [r3, #0]
  29a9ac:	4770      	bx	lr
  29a9ae:	46c0      	nop			(mov r8, r8)
  29a9b0:	003d91e8 	.word	0x003d91e8
  29a9b4:	00000cf4 	.word	0x00000cf4
  29a9b8:	00000578 	.word	0x00000578
