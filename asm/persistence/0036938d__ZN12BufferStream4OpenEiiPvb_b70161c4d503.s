/* _ZN12BufferStream4OpenEiiPvb
 * BufferStream::Open(int, int, void*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48681
 * Address: 0x0036938d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48681
 * Status: analysis listing
 */

0036938c <_ZN12BufferStream4OpenEiiPvb>:
  36938c:	b570      	push	{r4, r5, r6, lr}
  36938e:	1c04      	adds	r4, r0, #0
  369390:	a804      	add	r0, sp, #16
  369392:	7805      	ldrb	r5, [r0, #0]
  369394:	1c20      	adds	r0, r4, #0
  369396:	f7ff ffc5 	bl	369324 <_ZN12BufferStream4OpenEiiPv>
  36939a:	4b01      	ldr	r3, [pc, #4]	(3693a0 <_ZN12BufferStream4OpenEiiPvb+0x14>)
  36939c:	54e5      	strb	r5, [r4, r3]
  36939e:	bd70      	pop	{r4, r5, r6, pc}
  3693a0:	0000041c 	.word	0x0000041c
