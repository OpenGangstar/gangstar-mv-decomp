/* _ZN9ResStreamD1Ev
 * ResStream::~ResStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46763
 * Address: 0x00369fc1  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: ResStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46763
 * Status: analysis listing
 */

00369fc0 <_ZN9ResStreamD1Ev>:
  369fc0:	b510      	push	{r4, lr}
  369fc2:	4b0b      	ldr	r3, [pc, #44]	(369ff0 <_ZN9ResStreamD1Ev+0x30>)
  369fc4:	4a0b      	ldr	r2, [pc, #44]	(369ff4 <_ZN9ResStreamD1Ev+0x34>)
  369fc6:	1c04      	adds	r4, r0, #0
  369fc8:	447b      	add	r3, pc
  369fca:	589a      	ldr	r2, [r3, r2]
  369fcc:	3208      	adds	r2, #8
  369fce:	6002      	str	r2, [r0, #0]
  369fd0:	f7ff f87a 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  369fd4:	4b08      	ldr	r3, [pc, #32]	(369ff8 <_ZN9ResStreamD1Ev+0x38>)
  369fd6:	58e0      	ldr	r0, [r4, r3]
  369fd8:	2800      	cmp	r0, #0
  369fda:	d001      	beq.n	369fe0 <_ZN9ResStreamD1Ev+0x20>
  369fdc:	f717 fa1c 	bl	281418 <_ZdaPv>
  369fe0:	4b05      	ldr	r3, [pc, #20]	(369ff8 <_ZN9ResStreamD1Ev+0x38>)
  369fe2:	2200      	movs	r2, #0
  369fe4:	1c20      	adds	r0, r4, #0
  369fe6:	50e2      	str	r2, [r4, r3]
  369fe8:	f7ff f8a8 	bl	36913c <_ZN12BufferStreamD2Ev>
  369fec:	1c20      	adds	r0, r4, #0
  369fee:	bd10      	pop	{r4, pc}
  369ff0:	00309bbc 	.word	0x00309bbc
  369ff4:	00002498 	.word	0x00002498
  369ff8:	0000040c 	.word	0x0000040c
