/* _ZN10DataStreamC2ER6StreamNS_6endianE
 * DataStream::DataStream(Stream&, DataStream::endian)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62981
 * Address: 0x00369991  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62981
 * Status: analysis listing
 */

00369990 <_ZN10DataStreamC2ER6StreamNS_6endianE>:
  369990:	b5f0      	push	{r4, r5, r6, r7, lr}
  369992:	b083      	sub	sp, #12
  369994:	4d0d      	ldr	r5, [pc, #52]	(3699cc <_ZN10DataStreamC2ER6StreamNS_6endianE+0x3c>)
  369996:	1c04      	adds	r4, r0, #0
  369998:	1c0e      	adds	r6, r1, #0
  36999a:	1c17      	adds	r7, r2, #0
  36999c:	f000 fb44 	bl	36a028 <_ZN6StreamC2Ev>
  3699a0:	4b0b      	ldr	r3, [pc, #44]	(3699d0 <_ZN10DataStreamC2ER6StreamNS_6endianE+0x40>)
  3699a2:	447d      	add	r5, pc
  3699a4:	60a6      	str	r6, [r4, #8]
  3699a6:	58eb      	ldr	r3, [r5, r3]
  3699a8:	3f01      	subs	r7, #1
  3699aa:	1c20      	adds	r0, r4, #0
  3699ac:	3308      	adds	r3, #8
  3699ae:	6023      	str	r3, [r4, #0]
  3699b0:	7933      	ldrb	r3, [r6, #4]
  3699b2:	7123      	strb	r3, [r4, #4]
  3699b4:	2301      	movs	r3, #1
  3699b6:	9301      	str	r3, [sp, #4]
  3699b8:	427b      	negs	r3, r7
  3699ba:	415f      	adcs	r7, r3
  3699bc:	ab01      	add	r3, sp, #4
  3699be:	781b      	ldrb	r3, [r3, #0]
  3699c0:	b003      	add	sp, #12
  3699c2:	425a      	negs	r2, r3
  3699c4:	4153      	adcs	r3, r2
  3699c6:	405f      	eors	r7, r3
  3699c8:	7327      	strb	r7, [r4, #12]
  3699ca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3699cc:	0030a1e2 	.word	0x0030a1e2
  3699d0:	00001e18 	.word	0x00001e18
