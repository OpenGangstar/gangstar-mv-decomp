/* _ZN12BufferStream4SeekEii
 * BufferStream::Seek(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61026
 * Address: 0x0036923d  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61026
 * Status: analysis listing
 */

0036923c <_ZN12BufferStream4SeekEii>:
  36923c:	b570      	push	{r4, r5, r6, lr}
  36923e:	2383      	movs	r3, #131
  369240:	00db      	lsls	r3, r3, #3
  369242:	1c04      	adds	r4, r0, #0
  369244:	58c3      	ldr	r3, [r0, r3]
  369246:	2a00      	cmp	r2, #0
  369248:	d11d      	bne.n	369286 <_ZN12BufferStream4SeekEii+0x4a>
  36924a:	1c0b      	adds	r3, r1, #0
  36924c:	2b00      	cmp	r3, #0
  36924e:	db24      	blt.n	36929a <_ZN12BufferStream4SeekEii+0x5e>
  369250:	2582      	movs	r5, #130
  369252:	00ed      	lsls	r5, r5, #3
  369254:	5962      	ldr	r2, [r4, r5]
  369256:	4293      	cmp	r3, r2
  369258:	dd24      	ble.n	3692a4 <_ZN12BufferStream4SeekEii+0x68>
  36925a:	4914      	ldr	r1, [pc, #80]	(3692ac <_ZN12BufferStream4SeekEii+0x70>)
  36925c:	5c61      	ldrb	r1, [r4, r1]
  36925e:	2900      	cmp	r1, #0
  369260:	d023      	beq.n	3692aa <_ZN12BufferStream4SeekEii+0x6e>
  369262:	2181      	movs	r1, #129
  369264:	00c9      	lsls	r1, r1, #3
  369266:	5861      	ldr	r1, [r4, r1]
  369268:	0788      	lsls	r0, r1, #30
  36926a:	d51e      	bpl.n	3692aa <_ZN12BufferStream4SeekEii+0x6e>
  36926c:	4910      	ldr	r1, [pc, #64]	(3692b0 <_ZN12BufferStream4SeekEii+0x74>)
  36926e:	5861      	ldr	r1, [r4, r1]
  369270:	428b      	cmp	r3, r1
  369272:	dd04      	ble.n	36927e <_ZN12BufferStream4SeekEii+0x42>
  369274:	1c20      	adds	r0, r4, #0
  369276:	1c19      	adds	r1, r3, #0
  369278:	f7ff ff76 	bl	369168 <_ZN12BufferStream13ReserveBufferEi>
  36927c:	5962      	ldr	r2, [r4, r5]
  36927e:	2383      	movs	r3, #131
  369280:	00db      	lsls	r3, r3, #3
  369282:	50e2      	str	r2, [r4, r3]
  369284:	e011      	b.n	3692aa <_ZN12BufferStream4SeekEii+0x6e>
  369286:	2a01      	cmp	r2, #1
  369288:	d004      	beq.n	369294 <_ZN12BufferStream4SeekEii+0x58>
  36928a:	2a02      	cmp	r2, #2
  36928c:	d1de      	bne.n	36924c <_ZN12BufferStream4SeekEii+0x10>
  36928e:	2382      	movs	r3, #130
  369290:	00db      	lsls	r3, r3, #3
  369292:	58c3      	ldr	r3, [r0, r3]
  369294:	18cb      	adds	r3, r1, r3
  369296:	2b00      	cmp	r3, #0
  369298:	dada      	bge.n	369250 <_ZN12BufferStream4SeekEii+0x14>
  36929a:	2383      	movs	r3, #131
  36929c:	00db      	lsls	r3, r3, #3
  36929e:	2200      	movs	r2, #0
  3692a0:	50e2      	str	r2, [r4, r3]
  3692a2:	e002      	b.n	3692aa <_ZN12BufferStream4SeekEii+0x6e>
  3692a4:	2283      	movs	r2, #131
  3692a6:	00d2      	lsls	r2, r2, #3
  3692a8:	50a3      	str	r3, [r4, r2]
  3692aa:	bd70      	pop	{r4, r5, r6, pc}
  3692ac:	0000041c 	.word	0x0000041c
  3692b0:	00000414 	.word	0x00000414
