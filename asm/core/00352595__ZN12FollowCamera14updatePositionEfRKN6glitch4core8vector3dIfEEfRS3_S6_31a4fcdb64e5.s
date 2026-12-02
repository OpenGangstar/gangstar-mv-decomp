/* _ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff
 * FollowCamera::updatePosition(float, glitch::core::vector3d<float> const&, float, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46384
 * Address: 0x00352595  Size: 0x208
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46384
 * Status: analysis listing
 */

00352594 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff>:
  352594:	b5f0      	push	{r4, r5, r6, r7, lr}
  352596:	465f      	mov	r7, fp
  352598:	4656      	mov	r6, sl
  35259a:	464d      	mov	r5, r9
  35259c:	4644      	mov	r4, r8
  35259e:	b4f0      	push	{r4, r5, r6, r7}
  3525a0:	b095      	sub	sp, #84
  3525a2:	4698      	mov	r8, r3
  3525a4:	9b1e      	ldr	r3, [sp, #120]
  3525a6:	9101      	str	r1, [sp, #4]
  3525a8:	6851      	ldr	r1, [r2, #4]
  3525aa:	1c04      	adds	r4, r0, #0
  3525ac:	68c0      	ldr	r0, [r0, #12]
  3525ae:	1c15      	adds	r5, r2, #0
  3525b0:	4699      	mov	r9, r3
  3525b2:	f72c e978 	blx	27e8a4 <_stack+0x1fe8a4>
  3525b6:	68a9      	ldr	r1, [r5, #8]
  3525b8:	1c07      	adds	r7, r0, #0
  3525ba:	6920      	ldr	r0, [r4, #16]
  3525bc:	f72c e972 	blx	27e8a4 <_stack+0x1fe8a4>
  3525c0:	6829      	ldr	r1, [r5, #0]
  3525c2:	4682      	mov	sl, r0
  3525c4:	68a0      	ldr	r0, [r4, #8]
  3525c6:	f72c e96e 	blx	27e8a4 <_stack+0x1fe8a4>
  3525ca:	ae11      	add	r6, sp, #68
  3525cc:	4653      	mov	r3, sl
  3525ce:	9011      	str	r0, [sp, #68]
  3525d0:	6077      	str	r7, [r6, #4]
  3525d2:	60b3      	str	r3, [r6, #8]
  3525d4:	1c30      	adds	r0, r6, #0
  3525d6:	f73d fc4f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3525da:	464b      	mov	r3, r9
  3525dc:	6819      	ldr	r1, [r3, #0]
  3525de:	9811      	ldr	r0, [sp, #68]
  3525e0:	f72c edd4 	blx	27f18c <_stack+0x1ff18c>
  3525e4:	464b      	mov	r3, r9
  3525e6:	6859      	ldr	r1, [r3, #4]
  3525e8:	1c07      	adds	r7, r0, #0
  3525ea:	6870      	ldr	r0, [r6, #4]
  3525ec:	f72c edce 	blx	27f18c <_stack+0x1ff18c>
  3525f0:	1c01      	adds	r1, r0, #0
  3525f2:	1c38      	adds	r0, r7, #0
  3525f4:	f72c ecf2 	blx	27efdc <_stack+0x1fefdc>
  3525f8:	464b      	mov	r3, r9
  3525fa:	6899      	ldr	r1, [r3, #8]
  3525fc:	1c07      	adds	r7, r0, #0
  3525fe:	68b0      	ldr	r0, [r6, #8]
  352600:	f72c edc4 	blx	27f18c <_stack+0x1ff18c>
  352604:	1c01      	adds	r1, r0, #0
  352606:	1c38      	adds	r0, r7, #0
  352608:	f72c ece8 	blx	27efdc <_stack+0x1fefdc>
  35260c:	f72c e962 	blx	27e8d4 <_stack+0x1fe8d4>
  352610:	6ba1      	ldr	r1, [r4, #56]
  352612:	1c07      	adds	r7, r0, #0
  352614:	9801      	ldr	r0, [sp, #4]
  352616:	f72c edba 	blx	27f18c <_stack+0x1ff18c>
  35261a:	495e      	ldr	r1, [pc, #376]	(352794 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x200>)
  35261c:	4682      	mov	sl, r0
  35261e:	f72c edb6 	blx	27f18c <_stack+0x1ff18c>
  352622:	495c      	ldr	r1, [pc, #368]	(352794 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x200>)
  352624:	4683      	mov	fp, r0
  352626:	1c38      	adds	r0, r7, #0
  352628:	f72c edb0 	blx	27f18c <_stack+0x1ff18c>
  35262c:	1c01      	adds	r1, r0, #0
  35262e:	4658      	mov	r0, fp
  352630:	f72c ecd4 	blx	27efdc <_stack+0x1fefdc>
  352634:	9921      	ldr	r1, [sp, #132]
  352636:	1c07      	adds	r7, r0, #0
  352638:	f72c e9a0 	blx	27e97c <_stack+0x1fe97c>
  35263c:	2800      	cmp	r0, #0
  35263e:	d163      	bne.n	352708 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x174>
  352640:	4650      	mov	r0, sl
  352642:	2100      	movs	r1, #0
  352644:	f72c e8f8 	blx	27e838 <_stack+0x1fe838>
  352648:	2800      	cmp	r0, #0
  35264a:	d15d      	bne.n	352708 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x174>
  35264c:	6862      	ldr	r2, [r4, #4]
  35264e:	4b52      	ldr	r3, [pc, #328]	(352798 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x204>)
  352650:	5cd3      	ldrb	r3, [r2, r3]
  352652:	2b00      	cmp	r3, #0
  352654:	d001      	beq.n	35265a <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0xc6>
  352656:	2300      	movs	r3, #0
  352658:	6363      	str	r3, [r4, #52]
  35265a:	af03      	add	r7, sp, #12
  35265c:	2300      	movs	r3, #0
  35265e:	607b      	str	r3, [r7, #4]
  352660:	60bb      	str	r3, [r7, #8]
  352662:	469a      	mov	sl, r3
  352664:	9303      	str	r3, [sp, #12]
  352666:	23fe      	movs	r3, #254
  352668:	059b      	lsls	r3, r3, #22
  35266a:	60fb      	str	r3, [r7, #12]
  35266c:	6b61      	ldr	r1, [r4, #52]
  35266e:	9801      	ldr	r0, [sp, #4]
  352670:	f72c ed8c 	blx	27f18c <_stack+0x1ff18c>
  352674:	464a      	mov	r2, r9
  352676:	1c01      	adds	r1, r0, #0
  352678:	1c38      	adds	r0, r7, #0
  35267a:	f752 fd03 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  35267e:	1c38      	adds	r0, r7, #0
  352680:	f73d fbaa 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  352684:	4653      	mov	r3, sl
  352686:	6363      	str	r3, [r4, #52]
  352688:	6869      	ldr	r1, [r5, #4]
  35268a:	68e0      	ldr	r0, [r4, #12]
  35268c:	f72c e90a 	blx	27e8a4 <_stack+0x1fe8a4>
  352690:	68a9      	ldr	r1, [r5, #8]
  352692:	4682      	mov	sl, r0
  352694:	6920      	ldr	r0, [r4, #16]
  352696:	f72c e906 	blx	27e8a4 <_stack+0x1fe8a4>
  35269a:	6829      	ldr	r1, [r5, #0]
  35269c:	4681      	mov	r9, r0
  35269e:	68a0      	ldr	r0, [r4, #8]
  3526a0:	f72c e900 	blx	27e8a4 <_stack+0x1fe8a4>
  3526a4:	4653      	mov	r3, sl
  3526a6:	6073      	str	r3, [r6, #4]
  3526a8:	464b      	mov	r3, r9
  3526aa:	9011      	str	r0, [sp, #68]
  3526ac:	60b3      	str	r3, [r6, #8]
  3526ae:	1c30      	adds	r0, r6, #0
  3526b0:	f73d fbe2 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3526b4:	ab0b      	add	r3, sp, #44
  3526b6:	1c32      	adds	r2, r6, #0
  3526b8:	469a      	mov	sl, r3
  3526ba:	1c18      	adds	r0, r3, #0
  3526bc:	1c39      	adds	r1, r7, #0
  3526be:	f73b ff41 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  3526c2:	4653      	mov	r3, sl
  3526c4:	6859      	ldr	r1, [r3, #4]
  3526c6:	4640      	mov	r0, r8
  3526c8:	f72c ed60 	blx	27f18c <_stack+0x1ff18c>
  3526cc:	6869      	ldr	r1, [r5, #4]
  3526ce:	f72c ec86 	blx	27efdc <_stack+0x1fefdc>
  3526d2:	4653      	mov	r3, sl
  3526d4:	6899      	ldr	r1, [r3, #8]
  3526d6:	1c07      	adds	r7, r0, #0
  3526d8:	4640      	mov	r0, r8
  3526da:	f72c ed58 	blx	27f18c <_stack+0x1ff18c>
  3526de:	68a9      	ldr	r1, [r5, #8]
  3526e0:	f72c ec7c 	blx	27efdc <_stack+0x1fefdc>
  3526e4:	990b      	ldr	r1, [sp, #44]
  3526e6:	1c06      	adds	r6, r0, #0
  3526e8:	4640      	mov	r0, r8
  3526ea:	f72c ed50 	blx	27f18c <_stack+0x1ff18c>
  3526ee:	6829      	ldr	r1, [r5, #0]
  3526f0:	f72c ec74 	blx	27efdc <_stack+0x1fefdc>
  3526f4:	b015      	add	sp, #84
  3526f6:	60e7      	str	r7, [r4, #12]
  3526f8:	6126      	str	r6, [r4, #16]
  3526fa:	60a0      	str	r0, [r4, #8]
  3526fc:	bc3c      	pop	{r2, r3, r4, r5}
  3526fe:	4690      	mov	r8, r2
  352700:	4699      	mov	r9, r3
  352702:	46a2      	mov	sl, r4
  352704:	46ab      	mov	fp, r5
  352706:	bdf0      	pop	{r4, r5, r6, r7, pc}
  352708:	1c38      	adds	r0, r7, #0
  35270a:	9920      	ldr	r1, [sp, #128]
  35270c:	f72c eb5e 	blx	27edcc <_stack+0x1fedcc>
  352710:	2800      	cmp	r0, #0
  352712:	d037      	beq.n	352784 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x1f0>
  352714:	af07      	add	r7, sp, #28
  352716:	2300      	movs	r3, #0
  352718:	469b      	mov	fp, r3
  35271a:	607b      	str	r3, [r7, #4]
  35271c:	60bb      	str	r3, [r7, #8]
  35271e:	9307      	str	r3, [sp, #28]
  352720:	23fe      	movs	r3, #254
  352722:	059b      	lsls	r3, r3, #22
  352724:	60fb      	str	r3, [r7, #12]
  352726:	4651      	mov	r1, sl
  352728:	9a1f      	ldr	r2, [sp, #124]
  35272a:	1c38      	adds	r0, r7, #0
  35272c:	f752 fcaa 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  352730:	1c38      	adds	r0, r7, #0
  352732:	f73d fb51 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  352736:	465b      	mov	r3, fp
  352738:	63a3      	str	r3, [r4, #56]
  35273a:	ab0e      	add	r3, sp, #56
  35273c:	1c32      	adds	r2, r6, #0
  35273e:	469a      	mov	sl, r3
  352740:	1c18      	adds	r0, r3, #0
  352742:	1c39      	adds	r1, r7, #0
  352744:	f73b fefe 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  352748:	4653      	mov	r3, sl
  35274a:	6859      	ldr	r1, [r3, #4]
  35274c:	4640      	mov	r0, r8
  35274e:	f72c ed1e 	blx	27f18c <_stack+0x1ff18c>
  352752:	6869      	ldr	r1, [r5, #4]
  352754:	f72c ec42 	blx	27efdc <_stack+0x1fefdc>
  352758:	4653      	mov	r3, sl
  35275a:	6899      	ldr	r1, [r3, #8]
  35275c:	4683      	mov	fp, r0
  35275e:	4640      	mov	r0, r8
  352760:	f72c ed14 	blx	27f18c <_stack+0x1ff18c>
  352764:	68a9      	ldr	r1, [r5, #8]
  352766:	f72c ec3a 	blx	27efdc <_stack+0x1fefdc>
  35276a:	990e      	ldr	r1, [sp, #56]
  35276c:	1c07      	adds	r7, r0, #0
  35276e:	4640      	mov	r0, r8
  352770:	f72c ed0c 	blx	27f18c <_stack+0x1ff18c>
  352774:	6829      	ldr	r1, [r5, #0]
  352776:	f72c ec32 	blx	27efdc <_stack+0x1fefdc>
  35277a:	465b      	mov	r3, fp
  35277c:	60a0      	str	r0, [r4, #8]
  35277e:	60e3      	str	r3, [r4, #12]
  352780:	6127      	str	r7, [r4, #16]
  352782:	e763      	b.n	35264c <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0xb8>
  352784:	4650      	mov	r0, sl
  352786:	2100      	movs	r1, #0
  352788:	f72c ea2a 	blx	27ebe0 <_stack+0x1febe0>
  35278c:	2800      	cmp	r0, #0
  35278e:	d100      	bne.n	352792 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x1fe>
  352790:	e75c      	b.n	35264c <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0xb8>
  352792:	e7bf      	b.n	352714 <_ZN12FollowCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x180>
  352794:	42652ee0 	.word	0x42652ee0
  352798:	00000676 	.word	0x00000676
