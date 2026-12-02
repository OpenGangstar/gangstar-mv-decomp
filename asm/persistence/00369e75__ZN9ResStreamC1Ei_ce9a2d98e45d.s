/* _ZN9ResStreamC1Ei
 * ResStream::ResStream(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46874
 * Address: 0x00369e75  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: ResStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46874
 * Status: analysis listing
 */

00369e74 <_ZN9ResStreamC1Ei>:
  369e74:	b570      	push	{r4, r5, r6, lr}
  369e76:	4c05      	ldr	r4, [pc, #20]	(369e8c <_ZN9ResStreamC1Ei+0x18>)
  369e78:	1c05      	adds	r5, r0, #0
  369e7a:	f7ff fb83 	bl	369584 <_ZN12BufferStreamC2Ev>
  369e7e:	4b04      	ldr	r3, [pc, #16]	(369e90 <_ZN9ResStreamC1Ei+0x1c>)
  369e80:	447c      	add	r4, pc
  369e82:	1c28      	adds	r0, r5, #0
  369e84:	58e3      	ldr	r3, [r4, r3]
  369e86:	3308      	adds	r3, #8
  369e88:	602b      	str	r3, [r5, #0]
  369e8a:	bd70      	pop	{r4, r5, r6, pc}
  369e8c:	00309d04 	.word	0x00309d04
  369e90:	00002498 	.word	0x00002498
