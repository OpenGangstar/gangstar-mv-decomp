/* _ZN12BufferStream5WriteER6Streami
 * BufferStream::Write(Stream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51952
 * Address: 0x003691e1  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51952
 * Status: analysis listing
 */

003691e0 <_ZN12BufferStream5WriteER6Streami>:
  3691e0:	b570      	push	{r4, r5, r6, lr}
  3691e2:	2383      	movs	r3, #131
  3691e4:	00db      	lsls	r3, r3, #3
  3691e6:	1c0e      	adds	r6, r1, #0
  3691e8:	58c1      	ldr	r1, [r0, r3]
  3691ea:	2382      	movs	r3, #130
  3691ec:	00db      	lsls	r3, r3, #3
  3691ee:	1c15      	adds	r5, r2, #0
  3691f0:	1851      	adds	r1, r2, r1
  3691f2:	58c2      	ldr	r2, [r0, r3]
  3691f4:	1c04      	adds	r4, r0, #0
  3691f6:	4291      	cmp	r1, r2
  3691f8:	dd07      	ble.n	36920a <_ZN12BufferStream5WriteER6Streami+0x2a>
  3691fa:	4a0d      	ldr	r2, [pc, #52]	(369230 <_ZN12BufferStream5WriteER6Streami+0x50>)
  3691fc:	5882      	ldr	r2, [r0, r2]
  3691fe:	4291      	cmp	r1, r2
  369200:	dd10      	ble.n	369224 <_ZN12BufferStream5WriteER6Streami+0x44>
  369202:	4b0c      	ldr	r3, [pc, #48]	(369234 <_ZN12BufferStream5WriteER6Streami+0x54>)
  369204:	5cc3      	ldrb	r3, [r0, r3]
  369206:	2b00      	cmp	r3, #0
  369208:	d10e      	bne.n	369228 <_ZN12BufferStream5WriteER6Streami+0x48>
  36920a:	6833      	ldr	r3, [r6, #0]
  36920c:	4a0a      	ldr	r2, [pc, #40]	(369238 <_ZN12BufferStream5WriteER6Streami+0x58>)
  36920e:	1c30      	adds	r0, r6, #0
  369210:	68db      	ldr	r3, [r3, #12]
  369212:	58a1      	ldr	r1, [r4, r2]
  369214:	1c2a      	adds	r2, r5, #0
  369216:	4798      	blx	r3
  369218:	2383      	movs	r3, #131
  36921a:	00db      	lsls	r3, r3, #3
  36921c:	58e2      	ldr	r2, [r4, r3]
  36921e:	18ad      	adds	r5, r5, r2
  369220:	50e5      	str	r5, [r4, r3]
  369222:	bd70      	pop	{r4, r5, r6, pc}
  369224:	50c1      	str	r1, [r0, r3]
  369226:	e7f0      	b.n	36920a <_ZN12BufferStream5WriteER6Streami+0x2a>
  369228:	f7ff ff9e 	bl	369168 <_ZN12BufferStream13ReserveBufferEi>
  36922c:	e7ed      	b.n	36920a <_ZN12BufferStream5WriteER6Streami+0x2a>
  36922e:	46c0      	nop			(mov r8, r8)
  369230:	00000414 	.word	0x00000414
  369234:	0000041c 	.word	0x0000041c
  369238:	0000040c 	.word	0x0000040c
