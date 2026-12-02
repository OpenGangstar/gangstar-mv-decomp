/* _ZN12BufferStreamC2EiiPvb
 * BufferStream::BufferStream(int, int, void*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46511
 * Address: 0x003694d1  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46511
 * Status: analysis listing
 */

003694d0 <_ZN12BufferStreamC2EiiPvb>:
  3694d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3694d2:	4657      	mov	r7, sl
  3694d4:	4646      	mov	r6, r8
  3694d6:	b4c0      	push	{r6, r7}
  3694d8:	b083      	sub	sp, #12
  3694da:	469a      	mov	sl, r3
  3694dc:	4d12      	ldr	r5, [pc, #72]	(369528 <_ZN12BufferStreamC2EiiPvb+0x58>)
  3694de:	ab0a      	add	r3, sp, #40
  3694e0:	1c04      	adds	r4, r0, #0
  3694e2:	4690      	mov	r8, r2
  3694e4:	781e      	ldrb	r6, [r3, #0]
  3694e6:	1c0f      	adds	r7, r1, #0
  3694e8:	f000 fd9e 	bl	36a028 <_ZN6StreamC2Ev>
  3694ec:	4b0f      	ldr	r3, [pc, #60]	(36952c <_ZN12BufferStreamC2EiiPvb+0x5c>)
  3694ee:	447d      	add	r5, pc
  3694f0:	2200      	movs	r2, #0
  3694f2:	58eb      	ldr	r3, [r5, r3]
  3694f4:	1c20      	adds	r0, r4, #0
  3694f6:	1c39      	adds	r1, r7, #0
  3694f8:	3308      	adds	r3, #8
  3694fa:	6023      	str	r3, [r4, #0]
  3694fc:	4b0c      	ldr	r3, [pc, #48]	(369530 <_ZN12BufferStreamC2EiiPvb+0x60>)
  3694fe:	9600      	str	r6, [sp, #0]
  369500:	50e2      	str	r2, [r4, r3]
  369502:	3308      	adds	r3, #8
  369504:	50e2      	str	r2, [r4, r3]
  369506:	2383      	movs	r3, #131
  369508:	00db      	lsls	r3, r3, #3
  36950a:	50e2      	str	r2, [r4, r3]
  36950c:	4b09      	ldr	r3, [pc, #36]	(369534 <_ZN12BufferStreamC2EiiPvb+0x64>)
  36950e:	2201      	movs	r2, #1
  369510:	54e2      	strb	r2, [r4, r3]
  369512:	4642      	mov	r2, r8
  369514:	4653      	mov	r3, sl
  369516:	f7ff ff39 	bl	36938c <_ZN12BufferStream4OpenEiiPvb>
  36951a:	b003      	add	sp, #12
  36951c:	1c20      	adds	r0, r4, #0
  36951e:	bc0c      	pop	{r2, r3}
  369520:	4690      	mov	r8, r2
  369522:	469a      	mov	sl, r3
  369524:	bdf0      	pop	{r4, r5, r6, r7, pc}
  369526:	46c0      	nop			(mov r8, r8)
  369528:	0030a696 	.word	0x0030a696
  36952c:	0000123c 	.word	0x0000123c
  369530:	0000040c 	.word	0x0000040c
  369534:	0000041c 	.word	0x0000041c
