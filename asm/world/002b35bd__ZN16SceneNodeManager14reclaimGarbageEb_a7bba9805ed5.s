/* _ZN16SceneNodeManager14reclaimGarbageEb
 * SceneNodeManager::reclaimGarbage(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46385
 * Address: 0x002b35bd  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46385
 * Status: analysis listing
 */

002b35bc <_ZN16SceneNodeManager14reclaimGarbageEb>:
  2b35bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b35be:	465f      	mov	r7, fp
  2b35c0:	4656      	mov	r6, sl
  2b35c2:	464d      	mov	r5, r9
  2b35c4:	4644      	mov	r4, r8
  2b35c6:	b4f0      	push	{r4, r5, r6, r7}
  2b35c8:	b083      	sub	sp, #12
  2b35ca:	9101      	str	r1, [sp, #4]
  2b35cc:	9000      	str	r0, [sp, #0]
  2b35ce:	f7ce ff1b 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b35d2:	4b35      	ldr	r3, [pc, #212]	(2b36a8 <_ZN16SceneNodeManager14reclaimGarbageEb+0xec>)
  2b35d4:	58c3      	ldr	r3, [r0, r3]
  2b35d6:	6a18      	ldr	r0, [r3, #32]
  2b35d8:	6803      	ldr	r3, [r0, #0]
  2b35da:	68db      	ldr	r3, [r3, #12]
  2b35dc:	4798      	blx	r3
  2b35de:	4683      	mov	fp, r0
  2b35e0:	9800      	ldr	r0, [sp, #0]
  2b35e2:	9a00      	ldr	r2, [sp, #0]
  2b35e4:	6980      	ldr	r0, [r0, #24]
  2b35e6:	69d1      	ldr	r1, [r2, #28]
  2b35e8:	4682      	mov	sl, r0
  2b35ea:	458a      	cmp	sl, r1
  2b35ec:	d051      	beq.n	2b3692 <_ZN16SceneNodeManager14reclaimGarbageEb+0xd6>
  2b35ee:	23fa      	movs	r3, #250
  2b35f0:	0098      	lsls	r0, r3, #2
  2b35f2:	4681      	mov	r9, r0
  2b35f4:	4652      	mov	r2, sl
  2b35f6:	6814      	ldr	r4, [r2, #0]
  2b35f8:	69a3      	ldr	r3, [r4, #24]
  2b35fa:	69e7      	ldr	r7, [r4, #28]
  2b35fc:	6962      	ldr	r2, [r4, #20]
  2b35fe:	1aff      	subs	r7, r7, r3
  2b3600:	10bf      	asrs	r7, r7, #2
  2b3602:	42ba      	cmp	r2, r7
  2b3604:	da41      	bge.n	2b368a <_ZN16SceneNodeManager14reclaimGarbageEb+0xce>
  2b3606:	68e2      	ldr	r2, [r4, #12]
  2b3608:	4658      	mov	r0, fp
  2b360a:	1a82      	subs	r2, r0, r2
  2b360c:	454a      	cmp	r2, r9
  2b360e:	d802      	bhi.n	2b3616 <_ZN16SceneNodeManager14reclaimGarbageEb+0x5a>
  2b3610:	9a01      	ldr	r2, [sp, #4]
  2b3612:	2a00      	cmp	r2, #0
  2b3614:	d039      	beq.n	2b368a <_ZN16SceneNodeManager14reclaimGarbageEb+0xce>
  2b3616:	2f00      	cmp	r7, #0
  2b3618:	dd37      	ble.n	2b368a <_ZN16SceneNodeManager14reclaimGarbageEb+0xce>
  2b361a:	681e      	ldr	r6, [r3, #0]
  2b361c:	7833      	ldrb	r3, [r6, #0]
  2b361e:	2b00      	cmp	r3, #0
  2b3620:	d033      	beq.n	2b368a <_ZN16SceneNodeManager14reclaimGarbageEb+0xce>
  2b3622:	2100      	movs	r1, #0
  2b3624:	4688      	mov	r8, r1
  2b3626:	2500      	movs	r5, #0
  2b3628:	e00a      	b.n	2b3640 <_ZN16SceneNodeManager14reclaimGarbageEb+0x84>
  2b362a:	00ab      	lsls	r3, r5, #2
  2b362c:	4698      	mov	r8, r3
  2b362e:	69a3      	ldr	r3, [r4, #24]
  2b3630:	4640      	mov	r0, r8
  2b3632:	581e      	ldr	r6, [r3, r0]
  2b3634:	7833      	ldrb	r3, [r6, #0]
  2b3636:	2b00      	cmp	r3, #0
  2b3638:	d025      	beq.n	2b3686 <_ZN16SceneNodeManager14reclaimGarbageEb+0xca>
  2b363a:	6963      	ldr	r3, [r4, #20]
  2b363c:	429f      	cmp	r7, r3
  2b363e:	dd2f      	ble.n	2b36a0 <_ZN16SceneNodeManager14reclaimGarbageEb+0xe4>
  2b3640:	68f3      	ldr	r3, [r6, #12]
  2b3642:	4658      	mov	r0, fp
  2b3644:	1ac3      	subs	r3, r0, r3
  2b3646:	454b      	cmp	r3, r9
  2b3648:	d91a      	bls.n	2b3680 <_ZN16SceneNodeManager14reclaimGarbageEb+0xc4>
  2b364a:	1c30      	adds	r0, r6, #0
  2b364c:	f7ff ff96 	bl	2b357c <_ZN4NodeD1Ev>
  2b3650:	1c30      	adds	r0, r6, #0
  2b3652:	f7cd fee7 	bl	281424 <_ZdlPv>
  2b3656:	6922      	ldr	r2, [r4, #16]
  2b3658:	69a3      	ldr	r3, [r4, #24]
  2b365a:	4641      	mov	r1, r8
  2b365c:	43d2      	mvns	r2, r2
  2b365e:	19d2      	adds	r2, r2, r7
  2b3660:	0092      	lsls	r2, r2, #2
  2b3662:	58d2      	ldr	r2, [r2, r3]
  2b3664:	3d01      	subs	r5, #1
  2b3666:	505a      	str	r2, [r3, r1]
  2b3668:	6922      	ldr	r2, [r4, #16]
  2b366a:	69a3      	ldr	r3, [r4, #24]
  2b366c:	43d2      	mvns	r2, r2
  2b366e:	19d2      	adds	r2, r2, r7
  2b3670:	3f01      	subs	r7, #1
  2b3672:	00b9      	lsls	r1, r7, #2
  2b3674:	58c9      	ldr	r1, [r1, r3]
  2b3676:	0092      	lsls	r2, r2, #2
  2b3678:	5099      	str	r1, [r3, r2]
  2b367a:	69e3      	ldr	r3, [r4, #28]
  2b367c:	3b04      	subs	r3, #4
  2b367e:	61e3      	str	r3, [r4, #28]
  2b3680:	3501      	adds	r5, #1
  2b3682:	42af      	cmp	r7, r5
  2b3684:	dcd1      	bgt.n	2b362a <_ZN16SceneNodeManager14reclaimGarbageEb+0x6e>
  2b3686:	9a00      	ldr	r2, [sp, #0]
  2b3688:	69d1      	ldr	r1, [r2, #28]
  2b368a:	2304      	movs	r3, #4
  2b368c:	449a      	add	sl, r3
  2b368e:	458a      	cmp	sl, r1
  2b3690:	d1b0      	bne.n	2b35f4 <_ZN16SceneNodeManager14reclaimGarbageEb+0x38>
  2b3692:	b003      	add	sp, #12
  2b3694:	bc3c      	pop	{r2, r3, r4, r5}
  2b3696:	4690      	mov	r8, r2
  2b3698:	4699      	mov	r9, r3
  2b369a:	46a2      	mov	sl, r4
  2b369c:	46ab      	mov	fp, r5
  2b369e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b36a0:	9b00      	ldr	r3, [sp, #0]
  2b36a2:	69d9      	ldr	r1, [r3, #28]
  2b36a4:	e7f1      	b.n	2b368a <_ZN16SceneNodeManager14reclaimGarbageEb+0xce>
  2b36a6:	46c0      	nop			(mov r8, r8)
  2b36a8:	000179bc 	.word	0x000179bc
