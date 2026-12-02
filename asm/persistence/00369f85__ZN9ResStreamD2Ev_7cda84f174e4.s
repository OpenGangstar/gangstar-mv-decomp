/* _ZN9ResStreamD2Ev
 * ResStream::~ResStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54909
 * Address: 0x00369f85  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: ResStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54909
 * Status: analysis listing
 */

00369f84 <_ZN9ResStreamD2Ev>:
  369f84:	b510      	push	{r4, lr}
  369f86:	4b0b      	ldr	r3, [pc, #44]	(369fb4 <_ZN9ResStreamD2Ev+0x30>)
  369f88:	4a0b      	ldr	r2, [pc, #44]	(369fb8 <_ZN9ResStreamD2Ev+0x34>)
  369f8a:	1c04      	adds	r4, r0, #0
  369f8c:	447b      	add	r3, pc
  369f8e:	589a      	ldr	r2, [r3, r2]
  369f90:	3208      	adds	r2, #8
  369f92:	6002      	str	r2, [r0, #0]
  369f94:	f7ff f898 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  369f98:	4b08      	ldr	r3, [pc, #32]	(369fbc <_ZN9ResStreamD2Ev+0x38>)
  369f9a:	58e0      	ldr	r0, [r4, r3]
  369f9c:	2800      	cmp	r0, #0
  369f9e:	d001      	beq.n	369fa4 <_ZN9ResStreamD2Ev+0x20>
  369fa0:	f717 fa3a 	bl	281418 <_ZdaPv>
  369fa4:	4b05      	ldr	r3, [pc, #20]	(369fbc <_ZN9ResStreamD2Ev+0x38>)
  369fa6:	2200      	movs	r2, #0
  369fa8:	1c20      	adds	r0, r4, #0
  369faa:	50e2      	str	r2, [r4, r3]
  369fac:	f7ff f8c6 	bl	36913c <_ZN12BufferStreamD2Ev>
  369fb0:	1c20      	adds	r0, r4, #0
  369fb2:	bd10      	pop	{r4, pc}
  369fb4:	00309bf8 	.word	0x00309bf8
  369fb8:	00002498 	.word	0x00002498
  369fbc:	0000040c 	.word	0x0000040c
