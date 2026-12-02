/* _ZN6Player10updateAnimEf
 * Player::updateAnim(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46822
 * Address: 0x003288c9  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46822
 * Status: analysis listing
 */

003288c8 <_ZN6Player10updateAnimEf>:
  3288c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3288ca:	4647      	mov	r7, r8
  3288cc:	b480      	push	{r7}
  3288ce:	1c07      	adds	r7, r0, #0
  3288d0:	2401      	movs	r4, #1
  3288d2:	3730      	adds	r7, #48
  3288d4:	4264      	negs	r4, r4
  3288d6:	1c05      	adds	r5, r0, #0
  3288d8:	4688      	mov	r8, r1
  3288da:	b084      	sub	sp, #16
  3288dc:	1c38      	adds	r0, r7, #0
  3288de:	1c21      	adds	r1, r4, #0
  3288e0:	f00c fe9a 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3288e4:	1e06      	subs	r6, r0, #0
  3288e6:	d003      	beq.n	3288f0 <_ZN6Player10updateAnimEf+0x28>
  3288e8:	b004      	add	sp, #16
  3288ea:	bc04      	pop	{r2}
  3288ec:	4690      	mov	r8, r2
  3288ee:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3288f0:	4640      	mov	r0, r8
  3288f2:	f756 e850 	blx	27e994 <_stack+0x1fe994>
  3288f6:	1c01      	adds	r1, r0, #0
  3288f8:	1c38      	adds	r0, r7, #0
  3288fa:	f00c fa27 	bl	334d4c <_ZN17CharacterAnimator15updateAnimationEi>
  3288fe:	2800      	cmp	r0, #0
  328900:	d0f2      	beq.n	3288e8 <_ZN6Player10updateAnimEf+0x20>
  328902:	4f0b      	ldr	r7, [pc, #44]	(328930 <_ZN6Player10updateAnimEf+0x68>)
  328904:	59e9      	ldr	r1, [r5, r7]
  328906:	1c4a      	adds	r2, r1, #1
  328908:	d0ee      	beq.n	3288e8 <_ZN6Player10updateAnimEf+0x20>
  32890a:	686b      	ldr	r3, [r5, #4]
  32890c:	2207      	movs	r2, #7
  32890e:	9200      	str	r2, [sp, #0]
  328910:	4698      	mov	r8, r3
  328912:	227d      	movs	r2, #125
  328914:	23c2      	movs	r3, #194
  328916:	9201      	str	r2, [sp, #4]
  328918:	005b      	lsls	r3, r3, #1
  32891a:	9602      	str	r6, [sp, #8]
  32891c:	4642      	mov	r2, r8
  32891e:	58d6      	ldr	r6, [r2, r3]
  328920:	22fe      	movs	r2, #254
  328922:	1d28      	adds	r0, r5, #4
  328924:	0592      	lsls	r2, r2, #22
  328926:	2301      	movs	r3, #1
  328928:	47b0      	blx	r6
  32892a:	51ec      	str	r4, [r5, r7]
  32892c:	e7dc      	b.n	3288e8 <_ZN6Player10updateAnimEf+0x20>
  32892e:	46c0      	nop			(mov r8, r8)
  328930:	000006e4 	.word	0x000006e4
