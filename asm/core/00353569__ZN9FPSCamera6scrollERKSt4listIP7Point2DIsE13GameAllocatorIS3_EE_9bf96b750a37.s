/* _ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE
 * FPSCamera::scroll(std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66270
 * Address: 0x00353569  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66270
 * Status: analysis listing
 */

00353568 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>:
  353568:	b5f0      	push	{r4, r5, r6, r7, lr}
  35356a:	465f      	mov	r7, fp
  35356c:	4656      	mov	r6, sl
  35356e:	464d      	mov	r5, r9
  353570:	4644      	mov	r4, r8
  353572:	b4f0      	push	{r4, r5, r6, r7}
  353574:	680b      	ldr	r3, [r1, #0]
  353576:	b093      	sub	sp, #76
  353578:	1c04      	adds	r4, r0, #0
  35357a:	689b      	ldr	r3, [r3, #8]
  35357c:	4e6c      	ldr	r6, [pc, #432]	(353730 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c8>)
  35357e:	27cc      	movs	r7, #204
  353580:	2204      	movs	r2, #4
  353582:	5e99      	ldrsh	r1, [r3, r2]
  353584:	4d6b      	ldr	r5, [pc, #428]	(353734 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1cc>)
  353586:	9107      	str	r1, [sp, #28]
  353588:	2206      	movs	r2, #6
  35358a:	5e99      	ldrsh	r1, [r3, r2]
  35358c:	447d      	add	r5, pc
  35358e:	9106      	str	r1, [sp, #24]
  353590:	6b83      	ldr	r3, [r0, #56]
  353592:	9907      	ldr	r1, [sp, #28]
  353594:	9a06      	ldr	r2, [sp, #24]
  353596:	1a59      	subs	r1, r3, r1
  353598:	6bc3      	ldr	r3, [r0, #60]
  35359a:	468b      	mov	fp, r1
  35359c:	1a9a      	subs	r2, r3, r2
  35359e:	4691      	mov	r9, r2
  3535a0:	f72e ff32 	bl	282408 <_ZN11Application11GetInstanceEv>
  3535a4:	5983      	ldr	r3, [r0, r6]
  3535a6:	691b      	ldr	r3, [r3, #16]
  3535a8:	59db      	ldr	r3, [r3, r7]
  3535aa:	3b04      	subs	r3, #4
  3535ac:	681b      	ldr	r3, [r3, #0]
  3535ae:	6a1a      	ldr	r2, [r3, #32]
  3535b0:	699b      	ldr	r3, [r3, #24]
  3535b2:	1ad3      	subs	r3, r2, r3
  3535b4:	469a      	mov	sl, r3
  3535b6:	f72e ff27 	bl	282408 <_ZN11Application11GetInstanceEv>
  3535ba:	5983      	ldr	r3, [r0, r6]
  3535bc:	691b      	ldr	r3, [r3, #16]
  3535be:	59db      	ldr	r3, [r3, r7]
  3535c0:	3b04      	subs	r3, #4
  3535c2:	681b      	ldr	r3, [r3, #0]
  3535c4:	69df      	ldr	r7, [r3, #28]
  3535c6:	695b      	ldr	r3, [r3, #20]
  3535c8:	1aff      	subs	r7, r7, r3
  3535ca:	f7fd fc4f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3535ce:	f7fc fe57 	bl	350280 <_ZNK13CameraManager6getFOVEv>
  3535d2:	4680      	mov	r8, r0
  3535d4:	f7fd fc4a 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3535d8:	f7fc fe52 	bl	350280 <_ZNK13CameraManager6getFOVEv>
  3535dc:	1c06      	adds	r6, r0, #0
  3535de:	4650      	mov	r0, sl
  3535e0:	f72b ebd6 	blx	27ed90 <_stack+0x1fed90>
  3535e4:	1c01      	adds	r1, r0, #0
  3535e6:	1c30      	adds	r0, r6, #0
  3535e8:	f72b ed64 	blx	27f0b4 <_stack+0x1ff0b4>
  3535ec:	1c06      	adds	r6, r0, #0
  3535ee:	4648      	mov	r0, r9
  3535f0:	f72b ebce 	blx	27ed90 <_stack+0x1fed90>
  3535f4:	1c01      	adds	r1, r0, #0
  3535f6:	1c30      	adds	r0, r6, #0
  3535f8:	f72b edc8 	blx	27f18c <_stack+0x1ff18c>
  3535fc:	4b4e      	ldr	r3, [pc, #312]	(353738 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1d0>)
  3535fe:	9009      	str	r0, [sp, #36]
  353600:	58eb      	ldr	r3, [r5, r3]
  353602:	681b      	ldr	r3, [r3, #0]
  353604:	1d19      	adds	r1, r3, #4
  353606:	685b      	ldr	r3, [r3, #4]
  353608:	1c08      	adds	r0, r1, #0
  35360a:	468a      	mov	sl, r1
  35360c:	6f5a      	ldr	r2, [r3, #116]
  35360e:	9208      	str	r2, [sp, #32]
  353610:	6e1b      	ldr	r3, [r3, #96]
  353612:	4798      	blx	r3
  353614:	4681      	mov	r9, r0
  353616:	1c38      	adds	r0, r7, #0
  353618:	f72b ebba 	blx	27ed90 <_stack+0x1fed90>
  35361c:	1c01      	adds	r1, r0, #0
  35361e:	4640      	mov	r0, r8
  353620:	f72b ed48 	blx	27f0b4 <_stack+0x1ff0b4>
  353624:	1c05      	adds	r5, r0, #0
  353626:	4658      	mov	r0, fp
  353628:	f72b ebb2 	blx	27ed90 <_stack+0x1fed90>
  35362c:	1c01      	adds	r1, r0, #0
  35362e:	1c28      	adds	r0, r5, #0
  353630:	f72b edac 	blx	27f18c <_stack+0x1ff18c>
  353634:	4941      	ldr	r1, [pc, #260]	(35373c <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1d4>)
  353636:	f72b edaa 	blx	27f18c <_stack+0x1ff18c>
  35363a:	f72b eb50 	blx	27ecdc <_stack+0x1fecdc>
  35363e:	4b39      	ldr	r3, [pc, #228]	(353724 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1bc>)
  353640:	4a37      	ldr	r2, [pc, #220]	(353720 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1b8>)
  353642:	f72b ec36 	blx	27eeb0 <_stack+0x1feeb0>
  353646:	1c05      	adds	r5, r0, #0
  353648:	1c0e      	adds	r6, r1, #0
  35364a:	f72a efca 	blx	27e5e0 <_stack+0x1fe5e0>
  35364e:	9004      	str	r0, [sp, #16]
  353650:	9105      	str	r1, [sp, #20]
  353652:	1c28      	adds	r0, r5, #0
  353654:	1c31      	adds	r1, r6, #0
  353656:	f72b e83c 	blx	27e6d0 <_stack+0x1fe6d0>
  35365a:	4a33      	ldr	r2, [pc, #204]	(353728 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c0>)
  35365c:	4b33      	ldr	r3, [pc, #204]	(35372c <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c4>)
  35365e:	9002      	str	r0, [sp, #8]
  353660:	9103      	str	r1, [sp, #12]
  353662:	f72b ec26 	blx	27eeb0 <_stack+0x1feeb0>
  353666:	4a30      	ldr	r2, [pc, #192]	(353728 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c0>)
  353668:	4b30      	ldr	r3, [pc, #192]	(35372c <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c4>)
  35366a:	1c0f      	adds	r7, r1, #0
  35366c:	1c06      	adds	r6, r0, #0
  35366e:	9804      	ldr	r0, [sp, #16]
  353670:	9905      	ldr	r1, [sp, #20]
  353672:	f72b ec1e 	blx	27eeb0 <_stack+0x1feeb0>
  353676:	9000      	str	r0, [sp, #0]
  353678:	9101      	str	r1, [sp, #4]
  35367a:	9a00      	ldr	r2, [sp, #0]
  35367c:	9b01      	ldr	r3, [sp, #4]
  35367e:	1c39      	adds	r1, r7, #0
  353680:	1c30      	adds	r0, r6, #0
  353682:	f72b e9ca 	blx	27ea18 <_stack+0x1fea18>
  353686:	f72b ea8e 	blx	27eba4 <_stack+0x1feba4>
  35368a:	9a00      	ldr	r2, [sp, #0]
  35368c:	9b01      	ldr	r3, [sp, #4]
  35368e:	900e      	str	r0, [sp, #56]
  353690:	1c39      	adds	r1, r7, #0
  353692:	1c30      	adds	r0, r6, #0
  353694:	f72b ec66 	blx	27ef64 <_stack+0x1fef64>
  353698:	f72b ea84 	blx	27eba4 <_stack+0x1feba4>
  35369c:	4a22      	ldr	r2, [pc, #136]	(353728 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c0>)
  35369e:	4b23      	ldr	r3, [pc, #140]	(35372c <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c4>)
  3536a0:	ad0e      	add	r5, sp, #56
  3536a2:	6068      	str	r0, [r5, #4]
  3536a4:	1c39      	adds	r1, r7, #0
  3536a6:	1c30      	adds	r0, r6, #0
  3536a8:	f72b ec02 	blx	27eeb0 <_stack+0x1feeb0>
  3536ac:	1c02      	adds	r2, r0, #0
  3536ae:	1c0b      	adds	r3, r1, #0
  3536b0:	9804      	ldr	r0, [sp, #16]
  3536b2:	9905      	ldr	r1, [sp, #20]
  3536b4:	f72b e9b0 	blx	27ea18 <_stack+0x1fea18>
  3536b8:	f72b ea74 	blx	27eba4 <_stack+0x1feba4>
  3536bc:	4a1a      	ldr	r2, [pc, #104]	(353728 <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c0>)
  3536be:	4b1b      	ldr	r3, [pc, #108]	(35372c <_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c4>)
  3536c0:	60a8      	str	r0, [r5, #8]
  3536c2:	9800      	ldr	r0, [sp, #0]
  3536c4:	9901      	ldr	r1, [sp, #4]
  3536c6:	f72b ebf4 	blx	27eeb0 <_stack+0x1feeb0>
  3536ca:	1c0b      	adds	r3, r1, #0
  3536cc:	1c02      	adds	r2, r0, #0
  3536ce:	9802      	ldr	r0, [sp, #8]
  3536d0:	9903      	ldr	r1, [sp, #12]
  3536d2:	f72b ec48 	blx	27ef64 <_stack+0x1fef64>
  3536d6:	f72b ea66 	blx	27eba4 <_stack+0x1feba4>
  3536da:	ae0a      	add	r6, sp, #40
  3536dc:	60e8      	str	r0, [r5, #12]
  3536de:	1c28      	adds	r0, r5, #0
  3536e0:	f73c fb7a 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  3536e4:	1c2a      	adds	r2, r5, #0
  3536e6:	1c30      	adds	r0, r6, #0
  3536e8:	4649      	mov	r1, r9
  3536ea:	f7b8 fb99 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  3536ee:	4650      	mov	r0, sl
  3536f0:	1c31      	adds	r1, r6, #0
  3536f2:	9b08      	ldr	r3, [sp, #32]
  3536f4:	4798      	blx	r3
  3536f6:	9a09      	ldr	r2, [sp, #36]
  3536f8:	2380      	movs	r3, #128
  3536fa:	061b      	lsls	r3, r3, #24
  3536fc:	18d1      	adds	r1, r2, r3
  3536fe:	1c20      	adds	r0, r4, #0
  353700:	f7ff fc92 	bl	353028 <_ZN9FPSCamera16incVerticalAngleEf>
  353704:	9907      	ldr	r1, [sp, #28]
  353706:	9a06      	ldr	r2, [sp, #24]
  353708:	b013      	add	sp, #76
  35370a:	63a1      	str	r1, [r4, #56]
  35370c:	63e2      	str	r2, [r4, #60]
  35370e:	bc3c      	pop	{r2, r3, r4, r5}
  353710:	4690      	mov	r8, r2
  353712:	4699      	mov	r9, r3
  353714:	46a2      	mov	sl, r4
  353716:	46ab      	mov	fp, r5
  353718:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35371a:	46c0      	nop			(mov r8, r8)
  35371c:	46c0      	nop			(mov r8, r8)
  35371e:	46c0      	nop			(mov r8, r8)
  353720:	00000000 	.word	0x00000000
  353724:	3fe00000 	.word	0x3fe00000
  353728:	00000000 	.word	0x00000000
  35372c:	00000000 	.word	0x00000000
  353730:	000179bc 	.word	0x000179bc
  353734:	003205f8 	.word	0x003205f8
  353738:	00002844 	.word	0x00002844
  35373c:	bc8efa35 	.word	0xbc8efa35
