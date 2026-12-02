/* _ZN6Stream5WriteERS_i
 * Stream::Write(Stream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56322
 * Address: 0x0036a09d  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: Stream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56322
 * Status: analysis listing
 */

0036a09c <_ZN6Stream5WriteERS_i>:
  36a09c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36a09e:	465f      	mov	r7, fp
  36a0a0:	4656      	mov	r6, sl
  36a0a2:	464d      	mov	r5, r9
  36a0a4:	4644      	mov	r4, r8
  36a0a6:	b4f0      	push	{r4, r5, r6, r7}
  36a0a8:	4b1f      	ldr	r3, [pc, #124]	(36a128 <_ZN6Stream5WriteERS_i+0x8c>)
  36a0aa:	1c0e      	adds	r6, r1, #0
  36a0ac:	491f      	ldr	r1, [pc, #124]	(36a12c <_ZN6Stream5WriteERS_i+0x90>)
  36a0ae:	4699      	mov	r9, r3
  36a0b0:	44f9      	add	r9, pc
  36a0b2:	468b      	mov	fp, r1
  36a0b4:	1c15      	adds	r5, r2, #0
  36a0b6:	464a      	mov	r2, r9
  36a0b8:	445a      	add	r2, fp
  36a0ba:	6813      	ldr	r3, [r2, #0]
  36a0bc:	4c1c      	ldr	r4, [pc, #112]	(36a130 <_ZN6Stream5WriteERS_i+0x94>)
  36a0be:	491d      	ldr	r1, [pc, #116]	(36a134 <_ZN6Stream5WriteERS_i+0x98>)
  36a0c0:	681b      	ldr	r3, [r3, #0]
  36a0c2:	44a5      	add	sp, r4
  36a0c4:	4469      	add	r1, sp
  36a0c6:	1c07      	adds	r7, r0, #0
  36a0c8:	600b      	str	r3, [r1, #0]
  36a0ca:	2d00      	cmp	r5, #0
  36a0cc:	d018      	beq.n	36a100 <_ZN6Stream5WriteERS_i+0x64>
  36a0ce:	2380      	movs	r3, #128
  36a0d0:	aa01      	add	r2, sp, #4
  36a0d2:	00d9      	lsls	r1, r3, #3
  36a0d4:	4690      	mov	r8, r2
  36a0d6:	468a      	mov	sl, r1
  36a0d8:	1c2c      	adds	r4, r5, #0
  36a0da:	4555      	cmp	r5, sl
  36a0dc:	dd01      	ble.n	36a0e2 <_ZN6Stream5WriteERS_i+0x46>
  36a0de:	2480      	movs	r4, #128
  36a0e0:	00e4      	lsls	r4, r4, #3
  36a0e2:	6833      	ldr	r3, [r6, #0]
  36a0e4:	4641      	mov	r1, r8
  36a0e6:	1c22      	adds	r2, r4, #0
  36a0e8:	68db      	ldr	r3, [r3, #12]
  36a0ea:	1c30      	adds	r0, r6, #0
  36a0ec:	4798      	blx	r3
  36a0ee:	683b      	ldr	r3, [r7, #0]
  36a0f0:	1c38      	adds	r0, r7, #0
  36a0f2:	4641      	mov	r1, r8
  36a0f4:	691b      	ldr	r3, [r3, #16]
  36a0f6:	1c22      	adds	r2, r4, #0
  36a0f8:	1b2d      	subs	r5, r5, r4
  36a0fa:	4798      	blx	r3
  36a0fc:	2d00      	cmp	r5, #0
  36a0fe:	d1eb      	bne.n	36a0d8 <_ZN6Stream5WriteERS_i+0x3c>
  36a100:	464a      	mov	r2, r9
  36a102:	445a      	add	r2, fp
  36a104:	490b      	ldr	r1, [pc, #44]	(36a134 <_ZN6Stream5WriteERS_i+0x98>)
  36a106:	6813      	ldr	r3, [r2, #0]
  36a108:	4469      	add	r1, sp
  36a10a:	680a      	ldr	r2, [r1, #0]
  36a10c:	681b      	ldr	r3, [r3, #0]
  36a10e:	429a      	cmp	r2, r3
  36a110:	d107      	bne.n	36a122 <_ZN6Stream5WriteERS_i+0x86>
  36a112:	4b09      	ldr	r3, [pc, #36]	(36a138 <_ZN6Stream5WriteERS_i+0x9c>)
  36a114:	449d      	add	sp, r3
  36a116:	bc3c      	pop	{r2, r3, r4, r5}
  36a118:	4690      	mov	r8, r2
  36a11a:	4699      	mov	r9, r3
  36a11c:	46a2      	mov	sl, r4
  36a11e:	46ab      	mov	fp, r5
  36a120:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36a122:	f714 eb96 	blx	27e850 <_stack+0x1fe850>
  36a126:	46c0      	nop			(mov r8, r8)
  36a128:	00309ad4 	.word	0x00309ad4
  36a12c:	00002ec8 	.word	0x00002ec8
  36a130:	fffffbf4 	.word	0xfffffbf4
  36a134:	00000404 	.word	0x00000404
  36a138:	0000040c 	.word	0x0000040c
