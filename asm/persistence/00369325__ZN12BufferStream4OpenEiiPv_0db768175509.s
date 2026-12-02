/* _ZN12BufferStream4OpenEiiPv
 * BufferStream::Open(int, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63269
 * Address: 0x00369325  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63269
 * Status: analysis listing
 */

00369324 <_ZN12BufferStream4OpenEiiPv>:
  369324:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  369326:	1c1f      	adds	r7, r3, #0
  369328:	6803      	ldr	r3, [r0, #0]
  36932a:	1c04      	adds	r4, r0, #0
  36932c:	1c0d      	adds	r5, r1, #0
  36932e:	689b      	ldr	r3, [r3, #8]
  369330:	1c16      	adds	r6, r2, #0
  369332:	4798      	blx	r3
  369334:	2381      	movs	r3, #129
  369336:	00db      	lsls	r3, r3, #3
  369338:	50e5      	str	r5, [r4, r3]
  36933a:	2383      	movs	r3, #131
  36933c:	2582      	movs	r5, #130
  36933e:	2200      	movs	r2, #0
  369340:	00db      	lsls	r3, r3, #3
  369342:	00ed      	lsls	r5, r5, #3
  369344:	50e2      	str	r2, [r4, r3]
  369346:	5162      	str	r2, [r4, r5]
  369348:	2f00      	cmp	r7, #0
  36934a:	d009      	beq.n	369360 <_ZN12BufferStream4OpenEiiPv+0x3c>
  36934c:	4b0c      	ldr	r3, [pc, #48]	(369380 <_ZN12BufferStream4OpenEiiPv+0x5c>)
  36934e:	5166      	str	r6, [r4, r5]
  369350:	50e7      	str	r7, [r4, r3]
  369352:	3308      	adds	r3, #8
  369354:	50e6      	str	r6, [r4, r3]
  369356:	3308      	adds	r3, #8
  369358:	54e2      	strb	r2, [r4, r3]
  36935a:	2301      	movs	r3, #1
  36935c:	7123      	strb	r3, [r4, #4]
  36935e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  369360:	4b08      	ldr	r3, [pc, #32]	(369384 <_ZN12BufferStream4OpenEiiPv+0x60>)
  369362:	2201      	movs	r2, #1
  369364:	1c20      	adds	r0, r4, #0
  369366:	54e2      	strb	r2, [r4, r3]
  369368:	1d62      	adds	r2, r4, #5
  36936a:	3b10      	subs	r3, #16
  36936c:	50e2      	str	r2, [r4, r3]
  36936e:	4a06      	ldr	r2, [pc, #24]	(369388 <_ZN12BufferStream4OpenEiiPv+0x64>)
  369370:	2380      	movs	r3, #128
  369372:	00db      	lsls	r3, r3, #3
  369374:	50a3      	str	r3, [r4, r2]
  369376:	1c31      	adds	r1, r6, #0
  369378:	f7ff fef6 	bl	369168 <_ZN12BufferStream13ReserveBufferEi>
  36937c:	5166      	str	r6, [r4, r5]
  36937e:	e7ec      	b.n	36935a <_ZN12BufferStream4OpenEiiPv+0x36>
  369380:	0000040c 	.word	0x0000040c
  369384:	0000041c 	.word	0x0000041c
  369388:	00000414 	.word	0x00000414
