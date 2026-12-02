/* _ZN9GSLoading13setGameLoadedEb
 * GSLoading::setGameLoaded(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70889
 * Address: 0x0029adc9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70889
 * Status: analysis listing
 */

0029adc8 <_ZN9GSLoading13setGameLoadedEb>:
  29adc8:	4b02      	ldr	r3, [pc, #8]	(29add4 <_ZN9GSLoading13setGameLoadedEb+0xc>)
  29adca:	4a03      	ldr	r2, [pc, #12]	(29add8 <_ZN9GSLoading13setGameLoadedEb+0x10>)
  29adcc:	447b      	add	r3, pc
  29adce:	589b      	ldr	r3, [r3, r2]
  29add0:	7018      	strb	r0, [r3, #0]
  29add2:	4770      	bx	lr
  29add4:	003d8db8 	.word	0x003d8db8
  29add8:	00002068 	.word	0x00002068
