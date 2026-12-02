/* _ZN12BufferStreamD1Ev
 * BufferStream::~BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47753
 * Address: 0x00369111  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47753
 * Status: analysis listing
 */

00369110 <_ZN12BufferStreamD1Ev>:
  369110:	b570      	push	{r4, r5, r6, lr}
  369112:	4c07      	ldr	r4, [pc, #28]	(369130 <_ZN12BufferStreamD1Ev+0x20>)
  369114:	4b07      	ldr	r3, [pc, #28]	(369134 <_ZN12BufferStreamD1Ev+0x24>)
  369116:	1c05      	adds	r5, r0, #0
  369118:	447c      	add	r4, pc
  36911a:	58e3      	ldr	r3, [r4, r3]
  36911c:	3308      	adds	r3, #8
  36911e:	6003      	str	r3, [r0, #0]
  369120:	f7ff ffd2 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  369124:	4b04      	ldr	r3, [pc, #16]	(369138 <_ZN12BufferStreamD1Ev+0x28>)
  369126:	1c28      	adds	r0, r5, #0
  369128:	58e3      	ldr	r3, [r4, r3]
  36912a:	3308      	adds	r3, #8
  36912c:	602b      	str	r3, [r5, #0]
  36912e:	bd70      	pop	{r4, r5, r6, pc}
  369130:	0030aa6c 	.word	0x0030aa6c
  369134:	0000123c 	.word	0x0000123c
  369138:	00002348 	.word	0x00002348
