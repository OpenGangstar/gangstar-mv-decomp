/* _ZN9GSLoadingC2Ev
 * GSLoading::GSLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67079
 * Address: 0x0029addd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67079
 * Status: analysis listing
 */

0029addc <_ZN9GSLoadingC2Ev>:
  29addc:	4b03      	ldr	r3, [pc, #12]	(29adec <_ZN9GSLoadingC2Ev+0x10>)
  29adde:	4a04      	ldr	r2, [pc, #16]	(29adf0 <_ZN9GSLoadingC2Ev+0x14>)
  29ade0:	447b      	add	r3, pc
  29ade2:	589a      	ldr	r2, [r3, r2]
  29ade4:	3208      	adds	r2, #8
  29ade6:	6002      	str	r2, [r0, #0]
  29ade8:	4770      	bx	lr
  29adea:	46c0      	nop			(mov r8, r8)
  29adec:	003d8da4 	.word	0x003d8da4
  29adf0:	00001498 	.word	0x00001498
