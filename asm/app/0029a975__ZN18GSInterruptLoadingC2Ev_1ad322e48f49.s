/* _ZN18GSInterruptLoadingC2Ev
 * GSInterruptLoading::GSInterruptLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58620
 * Address: 0x0029a975  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInterruptLoading
 * Source file candidate: GSInterruptLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58620
 * Status: analysis listing
 */

0029a974 <_ZN18GSInterruptLoadingC2Ev>:
  29a974:	4b05      	ldr	r3, [pc, #20]	(29a98c <_ZN18GSInterruptLoadingC2Ev+0x18>)
  29a976:	4a06      	ldr	r2, [pc, #24]	(29a990 <_ZN18GSInterruptLoadingC2Ev+0x1c>)
  29a978:	447b      	add	r3, pc
  29a97a:	589a      	ldr	r2, [r3, r2]
  29a97c:	3208      	adds	r2, #8
  29a97e:	6002      	str	r2, [r0, #0]
  29a980:	4a04      	ldr	r2, [pc, #16]	(29a994 <_ZN18GSInterruptLoadingC2Ev+0x20>)
  29a982:	589b      	ldr	r3, [r3, r2]
  29a984:	2201      	movs	r2, #1
  29a986:	701a      	strb	r2, [r3, #0]
  29a988:	4770      	bx	lr
  29a98a:	46c0      	nop			(mov r8, r8)
  29a98c:	003d920c 	.word	0x003d920c
  29a990:	00000cf4 	.word	0x00000cf4
  29a994:	00000578 	.word	0x00000578
