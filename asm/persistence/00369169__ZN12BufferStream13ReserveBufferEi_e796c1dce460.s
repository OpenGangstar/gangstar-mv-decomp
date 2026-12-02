/* _ZN12BufferStream13ReserveBufferEi
 * BufferStream::ReserveBuffer(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67887
 * Address: 0x00369169  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67887
 * Status: analysis listing
 */

00369168 <_ZN12BufferStream13ReserveBufferEi>:
  369168:	b570      	push	{r4, r5, r6, lr}
  36916a:	4a18      	ldr	r2, [pc, #96]	(3691cc <_ZN12BufferStream13ReserveBufferEi+0x64>)
  36916c:	4b18      	ldr	r3, [pc, #96]	(3691d0 <_ZN12BufferStream13ReserveBufferEi+0x68>)
  36916e:	1c04      	adds	r4, r0, #0
  369170:	5882      	ldr	r2, [r0, r2]
  369172:	447b      	add	r3, pc
  369174:	428a      	cmp	r2, r1
  369176:	da27      	bge.n	3691c8 <_ZN12BufferStream13ReserveBufferEi+0x60>
  369178:	4a16      	ldr	r2, [pc, #88]	(3691d4 <_ZN12BufferStream13ReserveBufferEi+0x6c>)
  36917a:	004d      	lsls	r5, r1, #1
  36917c:	1c28      	adds	r0, r5, #0
  36917e:	4295      	cmp	r5, r2
  369180:	dc02      	bgt.n	369188 <_ZN12BufferStream13ReserveBufferEi+0x20>
  369182:	2080      	movs	r0, #128
  369184:	00c0      	lsls	r0, r0, #3
  369186:	1c05      	adds	r5, r0, #0
  369188:	4913      	ldr	r1, [pc, #76]	(3691d8 <_ZN12BufferStream13ReserveBufferEi+0x70>)
  36918a:	221c      	movs	r2, #28
  36918c:	1859      	adds	r1, r3, r1
  36918e:	2302      	movs	r3, #2
  369190:	f718 f9c6 	bl	281520 <_Z11CustomAllocjPKcii>
  369194:	2382      	movs	r3, #130
  369196:	00db      	lsls	r3, r3, #3
  369198:	58e2      	ldr	r2, [r4, r3]
  36919a:	1c06      	adds	r6, r0, #0
  36919c:	2a00      	cmp	r2, #0
  36919e:	dd03      	ble.n	3691a8 <_ZN12BufferStream13ReserveBufferEi+0x40>
  3691a0:	4b0e      	ldr	r3, [pc, #56]	(3691dc <_ZN12BufferStream13ReserveBufferEi+0x74>)
  3691a2:	58e1      	ldr	r1, [r4, r3]
  3691a4:	f715 ed82 	blx	27ecac <_stack+0x1fecac>
  3691a8:	4b0c      	ldr	r3, [pc, #48]	(3691dc <_ZN12BufferStream13ReserveBufferEi+0x74>)
  3691aa:	58e0      	ldr	r0, [r4, r3]
  3691ac:	1d63      	adds	r3, r4, #5
  3691ae:	4298      	cmp	r0, r3
  3691b0:	d006      	beq.n	3691c0 <_ZN12BufferStream13ReserveBufferEi+0x58>
  3691b2:	2800      	cmp	r0, #0
  3691b4:	d001      	beq.n	3691ba <_ZN12BufferStream13ReserveBufferEi+0x52>
  3691b6:	f718 f92f 	bl	281418 <_ZdaPv>
  3691ba:	4b08      	ldr	r3, [pc, #32]	(3691dc <_ZN12BufferStream13ReserveBufferEi+0x74>)
  3691bc:	2200      	movs	r2, #0
  3691be:	50e2      	str	r2, [r4, r3]
  3691c0:	4b06      	ldr	r3, [pc, #24]	(3691dc <_ZN12BufferStream13ReserveBufferEi+0x74>)
  3691c2:	50e6      	str	r6, [r4, r3]
  3691c4:	3308      	adds	r3, #8
  3691c6:	50e5      	str	r5, [r4, r3]
  3691c8:	bd70      	pop	{r4, r5, r6, pc}
  3691ca:	46c0      	nop			(mov r8, r8)
  3691cc:	00000414 	.word	0x00000414
  3691d0:	0030aa12 	.word	0x0030aa12
  3691d4:	000003ff 	.word	0x000003ff
  3691d8:	fff513fc 	.word	0xfff513fc
  3691dc:	0000040c 	.word	0x0000040c
