/* _ZN9ResStreamC2Ei
 * ResStream::ResStream(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49778
 * Address: 0x00369e95  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: ResStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49778
 * Status: analysis listing
 */

00369e94 <_ZN9ResStreamC2Ei>:
  369e94:	b570      	push	{r4, r5, r6, lr}
  369e96:	4c05      	ldr	r4, [pc, #20]	(369eac <_ZN9ResStreamC2Ei+0x18>)
  369e98:	1c05      	adds	r5, r0, #0
  369e9a:	f7ff fb73 	bl	369584 <_ZN12BufferStreamC2Ev>
  369e9e:	4b04      	ldr	r3, [pc, #16]	(369eb0 <_ZN9ResStreamC2Ei+0x1c>)
  369ea0:	447c      	add	r4, pc
  369ea2:	1c28      	adds	r0, r5, #0
  369ea4:	58e3      	ldr	r3, [r4, r3]
  369ea6:	3308      	adds	r3, #8
  369ea8:	602b      	str	r3, [r5, #0]
  369eaa:	bd70      	pop	{r4, r5, r6, pc}
  369eac:	00309ce4 	.word	0x00309ce4
  369eb0:	00002498 	.word	0x00002498
