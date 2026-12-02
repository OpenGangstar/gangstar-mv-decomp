/* _ZN9GSLoadingC1Ev
 * GSLoading::GSLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55770
 * Address: 0x0029adf5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55770
 * Status: analysis listing
 */

0029adf4 <_ZN9GSLoadingC1Ev>:
  29adf4:	4b03      	ldr	r3, [pc, #12]	(29ae04 <_ZN9GSLoadingC1Ev+0x10>)
  29adf6:	4a04      	ldr	r2, [pc, #16]	(29ae08 <_ZN9GSLoadingC1Ev+0x14>)
  29adf8:	447b      	add	r3, pc
  29adfa:	589a      	ldr	r2, [r3, r2]
  29adfc:	3208      	adds	r2, #8
  29adfe:	6002      	str	r2, [r0, #0]
  29ae00:	4770      	bx	lr
  29ae02:	46c0      	nop			(mov r8, r8)
  29ae04:	003d8d8c 	.word	0x003d8d8c
  29ae08:	00001498 	.word	0x00001498
