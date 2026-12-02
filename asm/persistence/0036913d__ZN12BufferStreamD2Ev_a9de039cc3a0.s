/* _ZN12BufferStreamD2Ev
 * BufferStream::~BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52657
 * Address: 0x0036913d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52657
 * Status: analysis listing
 */

0036913c <_ZN12BufferStreamD2Ev>:
  36913c:	b570      	push	{r4, r5, r6, lr}
  36913e:	4c07      	ldr	r4, [pc, #28]	(36915c <_ZN12BufferStreamD2Ev+0x20>)
  369140:	4b07      	ldr	r3, [pc, #28]	(369160 <_ZN12BufferStreamD2Ev+0x24>)
  369142:	1c05      	adds	r5, r0, #0
  369144:	447c      	add	r4, pc
  369146:	58e3      	ldr	r3, [r4, r3]
  369148:	3308      	adds	r3, #8
  36914a:	6003      	str	r3, [r0, #0]
  36914c:	f7ff ffbc 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  369150:	4b04      	ldr	r3, [pc, #16]	(369164 <_ZN12BufferStreamD2Ev+0x28>)
  369152:	1c28      	adds	r0, r5, #0
  369154:	58e3      	ldr	r3, [r4, r3]
  369156:	3308      	adds	r3, #8
  369158:	602b      	str	r3, [r5, #0]
  36915a:	bd70      	pop	{r4, r5, r6, pc}
  36915c:	0030aa40 	.word	0x0030aa40
  369160:	0000123c 	.word	0x0000123c
  369164:	00002348 	.word	0x00002348
