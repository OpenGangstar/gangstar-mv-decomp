/* _ZN6CarBar6updateEd
 * CarBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46176
 * Address: 0x002b9671  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: CarBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46176
 * Status: analysis listing
 */

002b9670 <_ZN6CarBar6updateEd>:
  2b9670:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b9672:	4657      	mov	r7, sl
  2b9674:	4646      	mov	r6, r8
  2b9676:	b4c0      	push	{r6, r7}
  2b9678:	4935      	ldr	r1, [pc, #212]	(2b9750 <_ZN6CarBar6updateEd+0xe0>)
  2b967a:	1c1f      	adds	r7, r3, #0
  2b967c:	4b35      	ldr	r3, [pc, #212]	(2b9754 <_ZN6CarBar6updateEd+0xe4>)
  2b967e:	4479      	add	r1, pc
  2b9680:	1c05      	adds	r5, r0, #0
  2b9682:	58cb      	ldr	r3, [r1, r3]
  2b9684:	1c16      	adds	r6, r2, #0
  2b9686:	681c      	ldr	r4, [r3, #0]
  2b9688:	2c00      	cmp	r4, #0
  2b968a:	d009      	beq.n	2b96a0 <_ZN6CarBar6updateEd+0x30>
  2b968c:	23b1      	movs	r3, #177
  2b968e:	00db      	lsls	r3, r3, #3
  2b9690:	58e3      	ldr	r3, [r4, r3]
  2b9692:	055a      	lsls	r2, r3, #21
  2b9694:	d408      	bmi.n	2b96a8 <_ZN6CarBar6updateEd+0x38>
  2b9696:	1c28      	adds	r0, r5, #0
  2b9698:	1c32      	adds	r2, r6, #0
  2b969a:	1c3b      	adds	r3, r7, #0
  2b969c:	f000 fc8c 	bl	2b9fb8 <_ZN5Gauge6updateEd>
  2b96a0:	bc0c      	pop	{r2, r3}
  2b96a2:	4690      	mov	r8, r2
  2b96a4:	469a      	mov	sl, r3
  2b96a6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b96a8:	6862      	ldr	r2, [r4, #4]
  2b96aa:	2386      	movs	r3, #134
  2b96ac:	005b      	lsls	r3, r3, #1
  2b96ae:	1d20      	adds	r0, r4, #4
  2b96b0:	58d3      	ldr	r3, [r2, r3]
  2b96b2:	4798      	blx	r3
  2b96b4:	2800      	cmp	r0, #0
  2b96b6:	d0ee      	beq.n	2b9696 <_ZN6CarBar6updateEd+0x26>
  2b96b8:	6823      	ldr	r3, [r4, #0]
  2b96ba:	1c20      	adds	r0, r4, #0
  2b96bc:	6c5b      	ldr	r3, [r3, #68]
  2b96be:	4798      	blx	r3
  2b96c0:	6802      	ldr	r2, [r0, #0]
  2b96c2:	2384      	movs	r3, #132
  2b96c4:	58d3      	ldr	r3, [r2, r3]
  2b96c6:	4798      	blx	r3
  2b96c8:	6823      	ldr	r3, [r4, #0]
  2b96ca:	4680      	mov	r8, r0
  2b96cc:	1c20      	adds	r0, r4, #0
  2b96ce:	6c5b      	ldr	r3, [r3, #68]
  2b96d0:	4798      	blx	r3
  2b96d2:	6802      	ldr	r2, [r0, #0]
  2b96d4:	2380      	movs	r3, #128
  2b96d6:	58d3      	ldr	r3, [r2, r3]
  2b96d8:	4798      	blx	r3
  2b96da:	4682      	mov	sl, r0
  2b96dc:	4640      	mov	r0, r8
  2b96de:	f7c5 eb58 	blx	27ed90 <_stack+0x1fed90>
  2b96e2:	4680      	mov	r8, r0
  2b96e4:	4650      	mov	r0, sl
  2b96e6:	f7c5 eb54 	blx	27ed90 <_stack+0x1fed90>
  2b96ea:	1c01      	adds	r1, r0, #0
  2b96ec:	4640      	mov	r0, r8
  2b96ee:	f7c5 ece2 	blx	27f0b4 <_stack+0x1ff0b4>
  2b96f2:	f7c5 eaf4 	blx	27ecdc <_stack+0x1fecdc>
  2b96f6:	4b15      	ldr	r3, [pc, #84]	(2b974c <_ZN6CarBar6updateEd+0xdc>)
  2b96f8:	4a13      	ldr	r2, [pc, #76]	(2b9748 <_ZN6CarBar6updateEd+0xd8>)
  2b96fa:	f7c5 ea84 	blx	27ec04 <_stack+0x1fec04>
  2b96fe:	2800      	cmp	r0, #0
  2b9700:	d005      	beq.n	2b970e <_ZN6CarBar6updateEd+0x9e>
  2b9702:	2201      	movs	r2, #1
  2b9704:	1c28      	adds	r0, r5, #0
  2b9706:	21fa      	movs	r1, #250
  2b9708:	4252      	negs	r2, r2
  2b970a:	f000 fc3f 	bl	2b9f8c <_ZN5Gauge12triggerFlashEii>
  2b970e:	6dab      	ldr	r3, [r5, #88]
  2b9710:	1c20      	adds	r0, r4, #0
  2b9712:	4698      	mov	r8, r3
  2b9714:	6823      	ldr	r3, [r4, #0]
  2b9716:	6c5b      	ldr	r3, [r3, #68]
  2b9718:	4798      	blx	r3
  2b971a:	6802      	ldr	r2, [r0, #0]
  2b971c:	2384      	movs	r3, #132
  2b971e:	58d3      	ldr	r3, [r2, r3]
  2b9720:	4798      	blx	r3
  2b9722:	6823      	ldr	r3, [r4, #0]
  2b9724:	4682      	mov	sl, r0
  2b9726:	1c20      	adds	r0, r4, #0
  2b9728:	6c5b      	ldr	r3, [r3, #68]
  2b972a:	4798      	blx	r3
  2b972c:	6802      	ldr	r2, [r0, #0]
  2b972e:	2380      	movs	r3, #128
  2b9730:	58d3      	ldr	r3, [r2, r3]
  2b9732:	4798      	blx	r3
  2b9734:	4652      	mov	r2, sl
  2b9736:	1c01      	adds	r1, r0, #0
  2b9738:	4640      	mov	r0, r8
  2b973a:	4350      	muls	r0, r2
  2b973c:	f7c5 e85e 	blx	27e7fc <_stack+0x1fe7fc>
  2b9740:	4643      	mov	r3, r8
  2b9742:	1a18      	subs	r0, r3, r0
  2b9744:	6628      	str	r0, [r5, #96]
  2b9746:	e7a6      	b.n	2b9696 <_ZN6CarBar6updateEd+0x26>
  2b9748:	33333333 	.word	0x33333333
  2b974c:	3fd33333 	.word	0x3fd33333
  2b9750:	003ba506 	.word	0x003ba506
  2b9754:	00002844 	.word	0x00002844
