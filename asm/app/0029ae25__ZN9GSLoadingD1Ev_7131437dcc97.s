/* _ZN9GSLoadingD1Ev
 * GSLoading::~GSLoading()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64906
 * Address: 0x0029ae25  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64906
 * Status: analysis listing
 */

0029ae24 <_ZN9GSLoadingD1Ev>:
  29ae24:	4b03      	ldr	r3, [pc, #12]	(29ae34 <_ZN9GSLoadingD1Ev+0x10>)
  29ae26:	4a04      	ldr	r2, [pc, #16]	(29ae38 <_ZN9GSLoadingD1Ev+0x14>)
  29ae28:	447b      	add	r3, pc
  29ae2a:	589a      	ldr	r2, [r3, r2]
  29ae2c:	3208      	adds	r2, #8
  29ae2e:	6002      	str	r2, [r0, #0]
  29ae30:	4770      	bx	lr
  29ae32:	46c0      	nop			(mov r8, r8)
  29ae34:	003d8d5c 	.word	0x003d8d5c
  29ae38:	00000a94 	.word	0x00000a94
