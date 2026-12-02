/* _ZN9GSLoading12isGameLoadedEv
 * GSLoading::isGameLoaded()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50278
 * Address: 0x0029adb5  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50278
 * Status: analysis listing
 */

0029adb4 <_ZN9GSLoading12isGameLoadedEv>:
  29adb4:	4b02      	ldr	r3, [pc, #8]	(29adc0 <_ZN9GSLoading12isGameLoadedEv+0xc>)
  29adb6:	4a03      	ldr	r2, [pc, #12]	(29adc4 <_ZN9GSLoading12isGameLoadedEv+0x10>)
  29adb8:	447b      	add	r3, pc
  29adba:	589b      	ldr	r3, [r3, r2]
  29adbc:	7818      	ldrb	r0, [r3, #0]
  29adbe:	4770      	bx	lr
  29adc0:	003d8dcc 	.word	0x003d8dcc
  29adc4:	00002068 	.word	0x00002068
