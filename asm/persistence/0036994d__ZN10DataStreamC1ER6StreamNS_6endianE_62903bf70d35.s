/* _ZN10DataStreamC1ER6StreamNS_6endianE
 * DataStream::DataStream(Stream&, DataStream::endian)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70994
 * Address: 0x0036994d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70994
 * Status: analysis listing
 */

0036994c <_ZN10DataStreamC1ER6StreamNS_6endianE>:
  36994c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36994e:	b083      	sub	sp, #12
  369950:	4d0d      	ldr	r5, [pc, #52]	(369988 <_ZN10DataStreamC1ER6StreamNS_6endianE+0x3c>)
  369952:	1c04      	adds	r4, r0, #0
  369954:	1c0e      	adds	r6, r1, #0
  369956:	1c17      	adds	r7, r2, #0
  369958:	f000 fb66 	bl	36a028 <_ZN6StreamC2Ev>
  36995c:	4b0b      	ldr	r3, [pc, #44]	(36998c <_ZN10DataStreamC1ER6StreamNS_6endianE+0x40>)
  36995e:	447d      	add	r5, pc
  369960:	60a6      	str	r6, [r4, #8]
  369962:	58eb      	ldr	r3, [r5, r3]
  369964:	3f01      	subs	r7, #1
  369966:	1c20      	adds	r0, r4, #0
  369968:	3308      	adds	r3, #8
  36996a:	6023      	str	r3, [r4, #0]
  36996c:	7933      	ldrb	r3, [r6, #4]
  36996e:	7123      	strb	r3, [r4, #4]
  369970:	2301      	movs	r3, #1
  369972:	9301      	str	r3, [sp, #4]
  369974:	427b      	negs	r3, r7
  369976:	415f      	adcs	r7, r3
  369978:	ab01      	add	r3, sp, #4
  36997a:	781b      	ldrb	r3, [r3, #0]
  36997c:	b003      	add	sp, #12
  36997e:	425a      	negs	r2, r3
  369980:	4153      	adcs	r3, r2
  369982:	405f      	eors	r7, r3
  369984:	7327      	strb	r7, [r4, #12]
  369986:	bdf0      	pop	{r4, r5, r6, r7, pc}
  369988:	0030a226 	.word	0x0030a226
  36998c:	00001e18 	.word	0x00001e18
