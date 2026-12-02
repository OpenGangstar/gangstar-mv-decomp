/* _ZN9Explosion13updateShakeFxEi
 * Explosion::updateShakeFx(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57905
 * Address: 0x002c3619  Size: 0xe4
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Explosion
 * Source file candidate: Explosion.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57905
 * Status: analysis listing
 */

002c3618 <_ZN9Explosion13updateShakeFxEi>:
  2c3618:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c361a:	4657      	mov	r7, sl
  2c361c:	464e      	mov	r6, r9
  2c361e:	4645      	mov	r5, r8
  2c3620:	b4e0      	push	{r5, r6, r7}
  2c3622:	4e32      	ldr	r6, [pc, #200]	(2c36ec <_ZN9Explosion13updateShakeFxEi+0xd4>)
  2c3624:	4a32      	ldr	r2, [pc, #200]	(2c36f0 <_ZN9Explosion13updateShakeFxEi+0xd8>)
  2c3626:	2500      	movs	r5, #0
  2c3628:	447e      	add	r6, pc
  2c362a:	58b7      	ldr	r7, [r6, r2]
  2c362c:	6005      	str	r5, [r0, #0]
  2c362e:	6045      	str	r5, [r0, #4]
  2c3630:	6085      	str	r5, [r0, #8]
  2c3632:	683b      	ldr	r3, [r7, #0]
  2c3634:	1c04      	adds	r4, r0, #0
  2c3636:	4689      	mov	r9, r1
  2c3638:	1c18      	adds	r0, r3, #0
  2c363a:	1c29      	adds	r1, r5, #0
  2c363c:	4692      	mov	sl, r2
  2c363e:	4698      	mov	r8, r3
  2c3640:	f7bb e8fa 	blx	27e838 <_stack+0x1fe838>
  2c3644:	2800      	cmp	r0, #0
  2c3646:	d049      	beq.n	2c36dc <_ZN9Explosion13updateShakeFxEi+0xc4>
  2c3648:	4648      	mov	r0, r9
  2c364a:	f7bb eba2 	blx	27ed90 <_stack+0x1fed90>
  2c364e:	1c01      	adds	r1, r0, #0
  2c3650:	4640      	mov	r0, r8
  2c3652:	f7bb e928 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3656:	1c29      	adds	r1, r5, #0
  2c3658:	6038      	str	r0, [r7, #0]
  2c365a:	f7bb eac2 	blx	27ebe0 <_stack+0x1febe0>
  2c365e:	2800      	cmp	r0, #0
  2c3660:	d142      	bne.n	2c36e8 <_ZN9Explosion13updateShakeFxEi+0xd0>
  2c3662:	f7bb edb2 	blx	27f1c8 <_stack+0x1ff1c8>
  2c3666:	21c9      	movs	r1, #201
  2c3668:	f7bb eb62 	blx	27ed30 <_stack+0x1fed30>
  2c366c:	1c08      	adds	r0, r1, #0
  2c366e:	3864      	subs	r0, #100
  2c3670:	f7bb eb8e 	blx	27ed90 <_stack+0x1fed90>
  2c3674:	491f      	ldr	r1, [pc, #124]	(2c36f4 <_ZN9Explosion13updateShakeFxEi+0xdc>)
  2c3676:	f7bb ed8a 	blx	27f18c <_stack+0x1ff18c>
  2c367a:	1c05      	adds	r5, r0, #0
  2c367c:	f7bb eda4 	blx	27f1c8 <_stack+0x1ff1c8>
  2c3680:	21c9      	movs	r1, #201
  2c3682:	f7bb eb56 	blx	27ed30 <_stack+0x1fed30>
  2c3686:	1c08      	adds	r0, r1, #0
  2c3688:	3864      	subs	r0, #100
  2c368a:	f7bb eb82 	blx	27ed90 <_stack+0x1fed90>
  2c368e:	4919      	ldr	r1, [pc, #100]	(2c36f4 <_ZN9Explosion13updateShakeFxEi+0xdc>)
  2c3690:	f7bb ed7c 	blx	27f18c <_stack+0x1ff18c>
  2c3694:	1c07      	adds	r7, r0, #0
  2c3696:	f7bb ed98 	blx	27f1c8 <_stack+0x1ff1c8>
  2c369a:	21c9      	movs	r1, #201
  2c369c:	f7bb eb48 	blx	27ed30 <_stack+0x1fed30>
  2c36a0:	1c08      	adds	r0, r1, #0
  2c36a2:	3864      	subs	r0, #100
  2c36a4:	f7bb eb74 	blx	27ed90 <_stack+0x1fed90>
  2c36a8:	4912      	ldr	r1, [pc, #72]	(2c36f4 <_ZN9Explosion13updateShakeFxEi+0xdc>)
  2c36aa:	f7bb ed70 	blx	27f18c <_stack+0x1ff18c>
  2c36ae:	4652      	mov	r2, sl
  2c36b0:	58b3      	ldr	r3, [r6, r2]
  2c36b2:	4680      	mov	r8, r0
  2c36b4:	4910      	ldr	r1, [pc, #64]	(2c36f8 <_ZN9Explosion13updateShakeFxEi+0xe0>)
  2c36b6:	6818      	ldr	r0, [r3, #0]
  2c36b8:	f7bb ed68 	blx	27f18c <_stack+0x1ff18c>
  2c36bc:	1c06      	adds	r6, r0, #0
  2c36be:	1c31      	adds	r1, r6, #0
  2c36c0:	1c28      	adds	r0, r5, #0
  2c36c2:	f7bb ed64 	blx	27f18c <_stack+0x1ff18c>
  2c36c6:	1c31      	adds	r1, r6, #0
  2c36c8:	6020      	str	r0, [r4, #0]
  2c36ca:	1c38      	adds	r0, r7, #0
  2c36cc:	f7bb ed5e 	blx	27f18c <_stack+0x1ff18c>
  2c36d0:	1c31      	adds	r1, r6, #0
  2c36d2:	6060      	str	r0, [r4, #4]
  2c36d4:	4640      	mov	r0, r8
  2c36d6:	f7bb ed5a 	blx	27f18c <_stack+0x1ff18c>
  2c36da:	60a0      	str	r0, [r4, #8]
  2c36dc:	1c20      	adds	r0, r4, #0
  2c36de:	bc1c      	pop	{r2, r3, r4}
  2c36e0:	4690      	mov	r8, r2
  2c36e2:	4699      	mov	r9, r3
  2c36e4:	46a2      	mov	sl, r4
  2c36e6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c36e8:	603d      	str	r5, [r7, #0]
  2c36ea:	e7ba      	b.n	2c3662 <_ZN9Explosion13updateShakeFxEi+0x4a>
  2c36ec:	003b055c 	.word	0x003b055c
  2c36f0:	00002b3c 	.word	0x00002b3c
  2c36f4:	3c23d70a 	.word	0x3c23d70a
  2c36f8:	3dcccccd 	.word	0x3dcccccd
