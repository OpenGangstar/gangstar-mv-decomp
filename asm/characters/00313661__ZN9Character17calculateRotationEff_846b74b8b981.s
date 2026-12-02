/* _ZN9Character17calculateRotationEff
 * Character::calculateRotation(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50721
 * Address: 0x00313661  Size: 0x19c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50721
 * Status: analysis listing
 */

00313660 <_ZN9Character17calculateRotationEff>:
  313660:	b5f0      	push	{r4, r5, r6, r7, lr}
  313662:	465f      	mov	r7, fp
  313664:	4656      	mov	r6, sl
  313666:	464d      	mov	r5, r9
  313668:	4644      	mov	r4, r8
  31366a:	b4f0      	push	{r4, r5, r6, r7}
  31366c:	680b      	ldr	r3, [r1, #0]
  31366e:	b099      	sub	sp, #100
  313670:	ad12      	add	r5, sp, #72
  313672:	6ddb      	ldr	r3, [r3, #92]
  313674:	4681      	mov	r9, r0
  313676:	1c28      	adds	r0, r5, #0
  313678:	4693      	mov	fp, r2
  31367a:	1c0c      	adds	r4, r1, #0
  31367c:	4798      	blx	r3
  31367e:	f03d fbf5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  313682:	f03d f8c3 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  313686:	1c06      	adds	r6, r0, #0
  313688:	6871      	ldr	r1, [r6, #4]
  31368a:	6868      	ldr	r0, [r5, #4]
  31368c:	f76b e90a 	blx	27e8a4 <_stack+0x1fe8a4>
  313690:	68b1      	ldr	r1, [r6, #8]
  313692:	4680      	mov	r8, r0
  313694:	68a8      	ldr	r0, [r5, #8]
  313696:	f76b e906 	blx	27e8a4 <_stack+0x1fe8a4>
  31369a:	6831      	ldr	r1, [r6, #0]
  31369c:	1c07      	adds	r7, r0, #0
  31369e:	9812      	ldr	r0, [sp, #72]
  3136a0:	f76b e900 	blx	27e8a4 <_stack+0x1fe8a4>
  3136a4:	ad15      	add	r5, sp, #84
  3136a6:	4643      	mov	r3, r8
  3136a8:	606b      	str	r3, [r5, #4]
  3136aa:	60af      	str	r7, [r5, #8]
  3136ac:	9015      	str	r0, [sp, #84]
  3136ae:	1c28      	adds	r0, r5, #0
  3136b0:	f77c fbe2 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3136b4:	6843      	ldr	r3, [r0, #4]
  3136b6:	6886      	ldr	r6, [r0, #8]
  3136b8:	6807      	ldr	r7, [r0, #0]
  3136ba:	4698      	mov	r8, r3
  3136bc:	606b      	str	r3, [r5, #4]
  3136be:	2380      	movs	r3, #128
  3136c0:	061b      	lsls	r3, r3, #24
  3136c2:	60ae      	str	r6, [r5, #8]
  3136c4:	1c30      	adds	r0, r6, #0
  3136c6:	2100      	movs	r1, #0
  3136c8:	469a      	mov	sl, r3
  3136ca:	9715      	str	r7, [sp, #84]
  3136cc:	f76b ed5e 	blx	27f18c <_stack+0x1ff18c>
  3136d0:	44c2      	add	sl, r8
  3136d2:	1c01      	adds	r1, r0, #0
  3136d4:	4650      	mov	r0, sl
  3136d6:	f76b ec82 	blx	27efdc <_stack+0x1fefdc>
  3136da:	2380      	movs	r3, #128
  3136dc:	061b      	lsls	r3, r3, #24
  3136de:	900f      	str	r0, [sp, #60]
  3136e0:	2100      	movs	r1, #0
  3136e2:	18f0      	adds	r0, r6, r3
  3136e4:	f76b ed52 	blx	27f18c <_stack+0x1ff18c>
  3136e8:	1c01      	adds	r1, r0, #0
  3136ea:	1c38      	adds	r0, r7, #0
  3136ec:	f76b ec76 	blx	27efdc <_stack+0x1fefdc>
  3136f0:	2380      	movs	r3, #128
  3136f2:	ad0f      	add	r5, sp, #60
  3136f4:	061b      	lsls	r3, r3, #24
  3136f6:	6068      	str	r0, [r5, #4]
  3136f8:	2100      	movs	r1, #0
  3136fa:	18f8      	adds	r0, r7, r3
  3136fc:	f76b ed46 	blx	27f18c <_stack+0x1ff18c>
  313700:	2100      	movs	r1, #0
  313702:	1c06      	adds	r6, r0, #0
  313704:	4640      	mov	r0, r8
  313706:	f76b ed42 	blx	27f18c <_stack+0x1ff18c>
  31370a:	1c01      	adds	r1, r0, #0
  31370c:	1c30      	adds	r0, r6, #0
  31370e:	f76b ec66 	blx	27efdc <_stack+0x1fefdc>
  313712:	60a8      	str	r0, [r5, #8]
  313714:	1c28      	adds	r0, r5, #0
  313716:	f77c fbaf 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  31371a:	6803      	ldr	r3, [r0, #0]
  31371c:	af05      	add	r7, sp, #20
  31371e:	4659      	mov	r1, fp
  313720:	930f      	str	r3, [sp, #60]
  313722:	6843      	ldr	r3, [r0, #4]
  313724:	ae0c      	add	r6, sp, #48
  313726:	606b      	str	r3, [r5, #4]
  313728:	6883      	ldr	r3, [r0, #8]
  31372a:	1c38      	adds	r0, r7, #0
  31372c:	60ab      	str	r3, [r5, #8]
  31372e:	f7ff fd9b 	bl	313268 <_ZN6glitch4core10quaternion3setEfff.clone.1>
  313732:	ab09      	add	r3, sp, #36
  313734:	4698      	mov	r8, r3
  313736:	6823      	ldr	r3, [r4, #0]
  313738:	4640      	mov	r0, r8
  31373a:	1c21      	adds	r1, r4, #0
  31373c:	6e9b      	ldr	r3, [r3, #104]
  31373e:	4798      	blx	r3
  313740:	4642      	mov	r2, r8
  313742:	1c39      	adds	r1, r7, #0
  313744:	1c30      	adds	r0, r6, #0
  313746:	f77a fefd 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  31374a:	990c      	ldr	r1, [sp, #48]
  31374c:	980f      	ldr	r0, [sp, #60]
  31374e:	f76b ed1e 	blx	27f18c <_stack+0x1ff18c>
  313752:	6871      	ldr	r1, [r6, #4]
  313754:	1c07      	adds	r7, r0, #0
  313756:	6868      	ldr	r0, [r5, #4]
  313758:	f76b ed18 	blx	27f18c <_stack+0x1ff18c>
  31375c:	1c01      	adds	r1, r0, #0
  31375e:	1c38      	adds	r0, r7, #0
  313760:	f76b ec3c 	blx	27efdc <_stack+0x1fefdc>
  313764:	68b1      	ldr	r1, [r6, #8]
  313766:	1c07      	adds	r7, r0, #0
  313768:	68a8      	ldr	r0, [r5, #8]
  31376a:	f76b ed10 	blx	27f18c <_stack+0x1ff18c>
  31376e:	1c01      	adds	r1, r0, #0
  313770:	1c38      	adds	r0, r7, #0
  313772:	f76b ec34 	blx	27efdc <_stack+0x1fefdc>
  313776:	2380      	movs	r3, #128
  313778:	061b      	lsls	r3, r3, #24
  31377a:	18c0      	adds	r0, r0, r3
  31377c:	4b1b      	ldr	r3, [pc, #108]	(3137ec <_ZN9Character17calculateRotationEff+0x18c>)
  31377e:	5ce3      	ldrb	r3, [r4, r3]
  313780:	2b00      	cmp	r3, #0
  313782:	d128      	bne.n	3137d6 <_ZN9Character17calculateRotationEff+0x176>
  313784:	21fe      	movs	r1, #254
  313786:	0589      	lsls	r1, r1, #22
  313788:	f76b ed00 	blx	27f18c <_stack+0x1ff18c>
  31378c:	1c05      	adds	r5, r0, #0
  31378e:	1c20      	adds	r0, r4, #0
  313790:	f7fa f808 	bl	30d7a4 <_ZNK9Character8isLockedEv>
  313794:	2800      	cmp	r0, #0
  313796:	d006      	beq.n	3137a6 <_ZN9Character17calculateRotationEff+0x146>
  313798:	1c28      	adds	r0, r5, #0
  31379a:	4915      	ldr	r1, [pc, #84]	(3137f0 <_ZN9Character17calculateRotationEff+0x190>)
  31379c:	f76b e84c 	blx	27e838 <_stack+0x1fe838>
  3137a0:	2800      	cmp	r0, #0
  3137a2:	d01a      	beq.n	3137da <_ZN9Character17calculateRotationEff+0x17a>
  3137a4:	4d12      	ldr	r5, [pc, #72]	(3137f0 <_ZN9Character17calculateRotationEff+0x190>)
  3137a6:	6920      	ldr	r0, [r4, #16]
  3137a8:	2398      	movs	r3, #152
  3137aa:	ac01      	add	r4, sp, #4
  3137ac:	6802      	ldr	r2, [r0, #0]
  3137ae:	58d3      	ldr	r3, [r2, r3]
  3137b0:	4798      	blx	r3
  3137b2:	1c29      	adds	r1, r5, #0
  3137b4:	1c06      	adds	r6, r0, #0
  3137b6:	1c20      	adds	r0, r4, #0
  3137b8:	f7ff fd56 	bl	313268 <_ZN6glitch4core10quaternion3setEfff.clone.1>
  3137bc:	4648      	mov	r0, r9
  3137be:	1c31      	adds	r1, r6, #0
  3137c0:	1c22      	adds	r2, r4, #0
  3137c2:	f7f8 fb2d 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  3137c6:	b019      	add	sp, #100
  3137c8:	4648      	mov	r0, r9
  3137ca:	bc3c      	pop	{r2, r3, r4, r5}
  3137cc:	4690      	mov	r8, r2
  3137ce:	4699      	mov	r9, r3
  3137d0:	46a2      	mov	sl, r4
  3137d2:	46ab      	mov	fp, r5
  3137d4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3137d6:	4907      	ldr	r1, [pc, #28]	(3137f4 <_ZN9Character17calculateRotationEff+0x194>)
  3137d8:	e7d6      	b.n	313788 <_ZN9Character17calculateRotationEff+0x128>
  3137da:	1c28      	adds	r0, r5, #0
  3137dc:	4906      	ldr	r1, [pc, #24]	(3137f8 <_ZN9Character17calculateRotationEff+0x198>)
  3137de:	f76b ea00 	blx	27ebe0 <_stack+0x1febe0>
  3137e2:	2800      	cmp	r0, #0
  3137e4:	d0df      	beq.n	3137a6 <_ZN9Character17calculateRotationEff+0x146>
  3137e6:	4d04      	ldr	r5, [pc, #16]	(3137f8 <_ZN9Character17calculateRotationEff+0x198>)
  3137e8:	e7dd      	b.n	3137a6 <_ZN9Character17calculateRotationEff+0x146>
  3137ea:	46c0      	nop			(mov r8, r8)
  3137ec:	00000674 	.word	0x00000674
  3137f0:	3dcccccd 	.word	0x3dcccccd
  3137f4:	bf800000 	.word	0xbf800000
  3137f8:	bdcccccd 	.word	0xbdcccccd
