/* _ZN12BufferStream5WriteEPKvi
 * BufferStream::Write(void const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54574
 * Address: 0x003692b5  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54574
 * Status: analysis listing
 */

003692b4 <_ZN12BufferStream5WriteEPKvi>:
  3692b4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3692b6:	2683      	movs	r6, #131
  3692b8:	00f6      	lsls	r6, r6, #3
  3692ba:	2382      	movs	r3, #130
  3692bc:	1c15      	adds	r5, r2, #0
  3692be:	00db      	lsls	r3, r3, #3
  3692c0:	5982      	ldr	r2, [r0, r6]
  3692c2:	1c04      	adds	r4, r0, #0
  3692c4:	58c0      	ldr	r0, [r0, r3]
  3692c6:	1c0f      	adds	r7, r1, #0
  3692c8:	18a9      	adds	r1, r5, r2
  3692ca:	4281      	cmp	r1, r0
  3692cc:	dd0d      	ble.n	3692ea <_ZN12BufferStream5WriteEPKvi+0x36>
  3692ce:	4812      	ldr	r0, [pc, #72]	(369318 <_ZN12BufferStream5WriteEPKvi+0x64>)
  3692d0:	5820      	ldr	r0, [r4, r0]
  3692d2:	4281      	cmp	r1, r0
  3692d4:	dd17      	ble.n	369306 <_ZN12BufferStream5WriteEPKvi+0x52>
  3692d6:	4b11      	ldr	r3, [pc, #68]	(36931c <_ZN12BufferStream5WriteEPKvi+0x68>)
  3692d8:	5ce3      	ldrb	r3, [r4, r3]
  3692da:	2b00      	cmp	r3, #0
  3692dc:	d115      	bne.n	36930a <_ZN12BufferStream5WriteEPKvi+0x56>
  3692de:	2382      	movs	r3, #130
  3692e0:	00db      	lsls	r3, r3, #3
  3692e2:	50e1      	str	r1, [r4, r3]
  3692e4:	2383      	movs	r3, #131
  3692e6:	00db      	lsls	r3, r3, #3
  3692e8:	58e2      	ldr	r2, [r4, r3]
  3692ea:	4b0d      	ldr	r3, [pc, #52]	(369320 <_ZN12BufferStream5WriteEPKvi+0x6c>)
  3692ec:	1c39      	adds	r1, r7, #0
  3692ee:	58e0      	ldr	r0, [r4, r3]
  3692f0:	1880      	adds	r0, r0, r2
  3692f2:	1c2a      	adds	r2, r5, #0
  3692f4:	f715 ecda 	blx	27ecac <_stack+0x1fecac>
  3692f8:	2383      	movs	r3, #131
  3692fa:	00db      	lsls	r3, r3, #3
  3692fc:	58e2      	ldr	r2, [r4, r3]
  3692fe:	1c28      	adds	r0, r5, #0
  369300:	18aa      	adds	r2, r5, r2
  369302:	50e2      	str	r2, [r4, r3]
  369304:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  369306:	50e1      	str	r1, [r4, r3]
  369308:	e7ef      	b.n	3692ea <_ZN12BufferStream5WriteEPKvi+0x36>
  36930a:	1c20      	adds	r0, r4, #0
  36930c:	f7ff ff2c 	bl	369168 <_ZN12BufferStream13ReserveBufferEi>
  369310:	59a1      	ldr	r1, [r4, r6]
  369312:	1869      	adds	r1, r5, r1
  369314:	e7e3      	b.n	3692de <_ZN12BufferStream5WriteEPKvi+0x2a>
  369316:	46c0      	nop			(mov r8, r8)
  369318:	00000414 	.word	0x00000414
  36931c:	0000041c 	.word	0x0000041c
  369320:	0000040c 	.word	0x0000040c
