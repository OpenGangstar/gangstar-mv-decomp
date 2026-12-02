/* _ZN12BufferStreamC1EiiPvb
 * BufferStream::BufferStream(int, int, void*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64684
 * Address: 0x00369469  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64684
 * Status: analysis listing
 */

00369468 <_ZN12BufferStreamC1EiiPvb>:
  369468:	b5f0      	push	{r4, r5, r6, r7, lr}
  36946a:	4657      	mov	r7, sl
  36946c:	4646      	mov	r6, r8
  36946e:	b4c0      	push	{r6, r7}
  369470:	b083      	sub	sp, #12
  369472:	469a      	mov	sl, r3
  369474:	4d12      	ldr	r5, [pc, #72]	(3694c0 <_ZN12BufferStreamC1EiiPvb+0x58>)
  369476:	ab0a      	add	r3, sp, #40
  369478:	1c04      	adds	r4, r0, #0
  36947a:	4690      	mov	r8, r2
  36947c:	781e      	ldrb	r6, [r3, #0]
  36947e:	1c0f      	adds	r7, r1, #0
  369480:	f000 fdd2 	bl	36a028 <_ZN6StreamC2Ev>
  369484:	4b0f      	ldr	r3, [pc, #60]	(3694c4 <_ZN12BufferStreamC1EiiPvb+0x5c>)
  369486:	447d      	add	r5, pc
  369488:	2200      	movs	r2, #0
  36948a:	58eb      	ldr	r3, [r5, r3]
  36948c:	1c20      	adds	r0, r4, #0
  36948e:	1c39      	adds	r1, r7, #0
  369490:	3308      	adds	r3, #8
  369492:	6023      	str	r3, [r4, #0]
  369494:	4b0c      	ldr	r3, [pc, #48]	(3694c8 <_ZN12BufferStreamC1EiiPvb+0x60>)
  369496:	9600      	str	r6, [sp, #0]
  369498:	50e2      	str	r2, [r4, r3]
  36949a:	3308      	adds	r3, #8
  36949c:	50e2      	str	r2, [r4, r3]
  36949e:	2383      	movs	r3, #131
  3694a0:	00db      	lsls	r3, r3, #3
  3694a2:	50e2      	str	r2, [r4, r3]
  3694a4:	4b09      	ldr	r3, [pc, #36]	(3694cc <_ZN12BufferStreamC1EiiPvb+0x64>)
  3694a6:	2201      	movs	r2, #1
  3694a8:	54e2      	strb	r2, [r4, r3]
  3694aa:	4642      	mov	r2, r8
  3694ac:	4653      	mov	r3, sl
  3694ae:	f7ff ff6d 	bl	36938c <_ZN12BufferStream4OpenEiiPvb>
  3694b2:	b003      	add	sp, #12
  3694b4:	1c20      	adds	r0, r4, #0
  3694b6:	bc0c      	pop	{r2, r3}
  3694b8:	4690      	mov	r8, r2
  3694ba:	469a      	mov	sl, r3
  3694bc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3694be:	46c0      	nop			(mov r8, r8)
  3694c0:	0030a6fe 	.word	0x0030a6fe
  3694c4:	0000123c 	.word	0x0000123c
  3694c8:	0000040c 	.word	0x0000040c
  3694cc:	0000041c 	.word	0x0000041c
