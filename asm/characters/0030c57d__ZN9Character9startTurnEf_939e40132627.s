/* _ZN9Character9startTurnEf
 * Character::startTurn(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56059
 * Address: 0x0030c57d  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56059
 * Status: analysis listing
 */

0030c57c <_ZN9Character9startTurnEf>:
  30c57c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30c57e:	4647      	mov	r7, r8
  30c580:	b480      	push	{r7}
  30c582:	4b1f      	ldr	r3, [pc, #124]	(30c600 <_ZN9Character9startTurnEf+0x84>)
  30c584:	4688      	mov	r8, r1
  30c586:	b084      	sub	sp, #16
  30c588:	58c1      	ldr	r1, [r0, r3]
  30c58a:	23cb      	movs	r3, #203
  30c58c:	00db      	lsls	r3, r3, #3
  30c58e:	58c6      	ldr	r6, [r0, r3]
  30c590:	4b1c      	ldr	r3, [pc, #112]	(30c604 <_ZN9Character9startTurnEf+0x88>)
  30c592:	1c04      	adds	r4, r0, #0
  30c594:	58c5      	ldr	r5, [r0, r3]
  30c596:	1c08      	adds	r0, r1, #0
  30c598:	f772 edf8 	blx	27f18c <_stack+0x1ff18c>
  30c59c:	1c31      	adds	r1, r6, #0
  30c59e:	1c07      	adds	r7, r0, #0
  30c5a0:	1c30      	adds	r0, r6, #0
  30c5a2:	f772 edf4 	blx	27f18c <_stack+0x1ff18c>
  30c5a6:	1c01      	adds	r1, r0, #0
  30c5a8:	1c38      	adds	r0, r7, #0
  30c5aa:	f772 ed18 	blx	27efdc <_stack+0x1fefdc>
  30c5ae:	1c29      	adds	r1, r5, #0
  30c5b0:	1c06      	adds	r6, r0, #0
  30c5b2:	1c28      	adds	r0, r5, #0
  30c5b4:	f772 edea 	blx	27f18c <_stack+0x1ff18c>
  30c5b8:	1c01      	adds	r1, r0, #0
  30c5ba:	1c30      	adds	r0, r6, #0
  30c5bc:	f772 ed0e 	blx	27efdc <_stack+0x1fefdc>
  30c5c0:	2100      	movs	r1, #0
  30c5c2:	f772 e93a 	blx	27e838 <_stack+0x1fe838>
  30c5c6:	2800      	cmp	r0, #0
  30c5c8:	d016      	beq.n	30c5f8 <_ZN9Character9startTurnEf+0x7c>
  30c5ca:	23cc      	movs	r3, #204
  30c5cc:	00db      	lsls	r3, r3, #3
  30c5ce:	4642      	mov	r2, r8
  30c5d0:	50e2      	str	r2, [r4, r3]
  30c5d2:	4b0d      	ldr	r3, [pc, #52]	(30c608 <_ZN9Character9startTurnEf+0x8c>)
  30c5d4:	2201      	movs	r2, #1
  30c5d6:	2106      	movs	r1, #6
  30c5d8:	54e2      	strb	r2, [r4, r3]
  30c5da:	9100      	str	r1, [sp, #0]
  30c5dc:	6822      	ldr	r2, [r4, #0]
  30c5de:	217d      	movs	r1, #125
  30c5e0:	9101      	str	r1, [sp, #4]
  30c5e2:	23c4      	movs	r3, #196
  30c5e4:	2100      	movs	r1, #0
  30c5e6:	005b      	lsls	r3, r3, #1
  30c5e8:	9102      	str	r1, [sp, #8]
  30c5ea:	58d5      	ldr	r5, [r2, r3]
  30c5ec:	22fe      	movs	r2, #254
  30c5ee:	1c20      	adds	r0, r4, #0
  30c5f0:	218d      	movs	r1, #141
  30c5f2:	0592      	lsls	r2, r2, #22
  30c5f4:	2300      	movs	r3, #0
  30c5f6:	47a8      	blx	r5
  30c5f8:	b004      	add	sp, #16
  30c5fa:	bc04      	pop	{r2}
  30c5fc:	4690      	mov	r8, r2
  30c5fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30c600:	00000654 	.word	0x00000654
  30c604:	0000065c 	.word	0x0000065c
  30c608:	00000664 	.word	0x00000664
