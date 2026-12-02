/* _ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_
 * WriteFileStream& operator<< <SSegmentExt>(WriteFileStream&, SSegmentExt const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59287
 * Address: 0x0028f179  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59287
 * Status: analysis listing
 */

0028f178 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_>:
  28f178:	b5f0      	push	{r4, r5, r6, r7, lr}
  28f17a:	4657      	mov	r7, sl
  28f17c:	4646      	mov	r6, r8
  28f17e:	b4c0      	push	{r6, r7}
  28f180:	4b3d      	ldr	r3, [pc, #244]	(28f278 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x100>)
  28f182:	4a3e      	ldr	r2, [pc, #248]	(28f27c <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x104>)
  28f184:	b085      	sub	sp, #20
  28f186:	447b      	add	r3, pc
  28f188:	589a      	ldr	r2, [r3, r2]
  28f18a:	1c05      	adds	r5, r0, #0
  28f18c:	1c0c      	adds	r4, r1, #0
  28f18e:	6812      	ldr	r2, [r2, #0]
  28f190:	4690      	mov	r8, r2
  28f192:	2a00      	cmp	r2, #0
  28f194:	d003      	beq.n	28f19e <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x26>
  28f196:	6852      	ldr	r2, [r2, #4]
  28f198:	4641      	mov	r1, r8
  28f19a:	3201      	adds	r2, #1
  28f19c:	604a      	str	r2, [r1, #4]
  28f19e:	8822      	ldrh	r2, [r4, #0]
  28f1a0:	a903      	add	r1, sp, #12
  28f1a2:	800a      	strh	r2, [r1, #0]
  28f1a4:	0412      	lsls	r2, r2, #16
  28f1a6:	1412      	asrs	r2, r2, #16
  28f1a8:	2a06      	cmp	r2, #6
  28f1aa:	d039      	beq.n	28f220 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0xa8>
  28f1ac:	2a09      	cmp	r2, #9
  28f1ae:	d037      	beq.n	28f220 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0xa8>
  28f1b0:	2a0a      	cmp	r2, #10
  28f1b2:	d035      	beq.n	28f220 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0xa8>
  28f1b4:	1c28      	adds	r0, r5, #0
  28f1b6:	f7ff ff2f 	bl	28f018 <_ZlsItER15WriteFileStreamS1_RKT_>
  28f1ba:	2300      	movs	r3, #0
  28f1bc:	9301      	str	r3, [sp, #4]
  28f1be:	6963      	ldr	r3, [r4, #20]
  28f1c0:	2b00      	cmp	r3, #0
  28f1c2:	d001      	beq.n	28f1c8 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x50>
  28f1c4:	685b      	ldr	r3, [r3, #4]
  28f1c6:	9301      	str	r3, [sp, #4]
  28f1c8:	a901      	add	r1, sp, #4
  28f1ca:	1c28      	adds	r0, r5, #0
  28f1cc:	f7ff fe58 	bl	28ee80 <_ZlsIjER15WriteFileStreamS1_RKT_>
  28f1d0:	6863      	ldr	r3, [r4, #4]
  28f1d2:	466e      	mov	r6, sp
  28f1d4:	360f      	adds	r6, #15
  28f1d6:	1e5a      	subs	r2, r3, #1
  28f1d8:	4193      	sbcs	r3, r2
  28f1da:	7033      	strb	r3, [r6, #0]
  28f1dc:	1c28      	adds	r0, r5, #0
  28f1de:	1c31      	adds	r1, r6, #0
  28f1e0:	f7ff fd5a 	bl	28ec98 <_ZlsIbER15WriteFileStreamS1_RKT_>
  28f1e4:	7833      	ldrb	r3, [r6, #0]
  28f1e6:	2b00      	cmp	r3, #0
  28f1e8:	d140      	bne.n	28f26c <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0xf4>
  28f1ea:	68a2      	ldr	r2, [r4, #8]
  28f1ec:	68e3      	ldr	r3, [r4, #12]
  28f1ee:	466e      	mov	r6, sp
  28f1f0:	360e      	adds	r6, #14
  28f1f2:	1ad3      	subs	r3, r2, r3
  28f1f4:	1e5a      	subs	r2, r3, #1
  28f1f6:	4193      	sbcs	r3, r2
  28f1f8:	7033      	strb	r3, [r6, #0]
  28f1fa:	1c28      	adds	r0, r5, #0
  28f1fc:	1c31      	adds	r1, r6, #0
  28f1fe:	f7ff fd4b 	bl	28ec98 <_ZlsIbER15WriteFileStreamS1_RKT_>
  28f202:	7833      	ldrb	r3, [r6, #0]
  28f204:	2b00      	cmp	r3, #0
  28f206:	d111      	bne.n	28f22c <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0xb4>
  28f208:	4642      	mov	r2, r8
  28f20a:	2a00      	cmp	r2, #0
  28f20c:	d002      	beq.n	28f214 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x9c>
  28f20e:	4640      	mov	r0, r8
  28f210:	f7f2 ff6c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  28f214:	b005      	add	sp, #20
  28f216:	1c28      	adds	r0, r5, #0
  28f218:	bc0c      	pop	{r2, r3}
  28f21a:	4690      	mov	r8, r2
  28f21c:	469a      	mov	sl, r3
  28f21e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28f220:	4a17      	ldr	r2, [pc, #92]	(28f280 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x108>)
  28f222:	589b      	ldr	r3, [r3, r2]
  28f224:	681a      	ldr	r2, [r3, #0]
  28f226:	3201      	adds	r2, #1
  28f228:	601a      	str	r2, [r3, #0]
  28f22a:	e7c3      	b.n	28f1b4 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x3c>
  28f22c:	220a      	movs	r2, #10
  28f22e:	446a      	add	r2, sp
  28f230:	4692      	mov	sl, r2
  28f232:	68a3      	ldr	r3, [r4, #8]
  28f234:	68e2      	ldr	r2, [r4, #12]
  28f236:	4651      	mov	r1, sl
  28f238:	1c28      	adds	r0, r5, #0
  28f23a:	1ad3      	subs	r3, r2, r3
  28f23c:	4a11      	ldr	r2, [pc, #68]	(28f284 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x10c>)
  28f23e:	105b      	asrs	r3, r3, #1
  28f240:	4353      	muls	r3, r2
  28f242:	800b      	strh	r3, [r1, #0]
  28f244:	f7ff fee8 	bl	28f018 <_ZlsItER15WriteFileStreamS1_RKT_>
  28f248:	4652      	mov	r2, sl
  28f24a:	8813      	ldrh	r3, [r2, #0]
  28f24c:	2b00      	cmp	r3, #0
  28f24e:	d0db      	beq.n	28f208 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x90>
  28f250:	2600      	movs	r6, #0
  28f252:	2700      	movs	r7, #0
  28f254:	68a1      	ldr	r1, [r4, #8]
  28f256:	1c28      	adds	r0, r5, #0
  28f258:	3701      	adds	r7, #1
  28f25a:	1989      	adds	r1, r1, r6
  28f25c:	f7ff fef6 	bl	28f04c <_ZlsI21SCollisionVertexIndexER15WriteFileStreamS2_RKT_>
  28f260:	4651      	mov	r1, sl
  28f262:	880b      	ldrh	r3, [r1, #0]
  28f264:	360a      	adds	r6, #10
  28f266:	42bb      	cmp	r3, r7
  28f268:	d8f4      	bhi.n	28f254 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0xdc>
  28f26a:	e7cd      	b.n	28f208 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x90>
  28f26c:	6861      	ldr	r1, [r4, #4]
  28f26e:	1c28      	adds	r0, r5, #0
  28f270:	f7ff ff00 	bl	28f074 <_ZlsI16CollisionBodyDefER15WriteFileStreamS2_RKT_>
  28f274:	e7b9      	b.n	28f1ea <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_+0x72>
  28f276:	46c0      	nop			(mov r8, r8)
  28f278:	003e49fe 	.word	0x003e49fe
  28f27c:	00000b24 	.word	0x00000b24
  28f280:	000023f0 	.word	0x000023f0
  28f284:	cccccccd 	.word	0xcccccccd
