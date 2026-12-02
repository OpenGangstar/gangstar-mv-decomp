/* _ZrsI11SSegmentExtER14ReadFileStreamS2_RT_
 * ReadFileStream& operator>><SSegmentExt>(ReadFileStream&, SSegmentExt&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68227
 * Address: 0x002956f1  Size: 0x220
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68227
 * Status: analysis listing
 */

002956f0 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_>:
  2956f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2956f2:	465f      	mov	r7, fp
  2956f4:	4656      	mov	r6, sl
  2956f6:	464d      	mov	r5, r9
  2956f8:	4644      	mov	r4, r8
  2956fa:	b4f0      	push	{r4, r5, r6, r7}
  2956fc:	4c7e      	ldr	r4, [pc, #504]	(2958f8 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x208>)
  2956fe:	4b7f      	ldr	r3, [pc, #508]	(2958fc <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x20c>)
  295700:	b08b      	sub	sp, #44
  295702:	447c      	add	r4, pc
  295704:	58e3      	ldr	r3, [r4, r3]
  295706:	4680      	mov	r8, r0
  295708:	1c0d      	adds	r5, r1, #0
  29570a:	681b      	ldr	r3, [r3, #0]
  29570c:	469b      	mov	fp, r3
  29570e:	2b00      	cmp	r3, #0
  295710:	d003      	beq.n	29571a <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x2a>
  295712:	685b      	ldr	r3, [r3, #4]
  295714:	465a      	mov	r2, fp
  295716:	3301      	adds	r3, #1
  295718:	6053      	str	r3, [r2, #4]
  29571a:	ae09      	add	r6, sp, #36
  29571c:	2300      	movs	r3, #0
  29571e:	8033      	strh	r3, [r6, #0]
  295720:	4640      	mov	r0, r8
  295722:	1c31      	adds	r1, r6, #0
  295724:	f7f9 fdcc 	bl	28f2c0 <_ZrsItER14ReadFileStreamS1_RT_>
  295728:	8833      	ldrh	r3, [r6, #0]
  29572a:	2b09      	cmp	r3, #9
  29572c:	d100      	bne.n	295730 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x40>
  29572e:	e085      	b.n	29583c <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x14c>
  295730:	2b06      	cmp	r3, #6
  295732:	d100      	bne.n	295736 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x46>
  295734:	e082      	b.n	29583c <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x14c>
  295736:	2b0a      	cmp	r3, #10
  295738:	d100      	bne.n	29573c <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x4c>
  29573a:	e07f      	b.n	29583c <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x14c>
  29573c:	1c29      	adds	r1, r5, #0
  29573e:	3114      	adds	r1, #20
  295740:	4640      	mov	r0, r8
  295742:	f7f9 fbfb 	bl	28ef3c <_ZrsIjER14ReadFileStreamS1_RT_>
  295746:	8833      	ldrh	r3, [r6, #0]
  295748:	466c      	mov	r4, sp
  29574a:	3427      	adds	r4, #39
  29574c:	2600      	movs	r6, #0
  29574e:	802b      	strh	r3, [r5, #0]
  295750:	806e      	strh	r6, [r5, #2]
  295752:	4640      	mov	r0, r8
  295754:	1c21      	adds	r1, r4, #0
  295756:	f7f9 fa8b 	bl	28ec70 <_ZrsIbER14ReadFileStreamS1_RT_>
  29575a:	7823      	ldrb	r3, [r4, #0]
  29575c:	2b00      	cmp	r3, #0
  29575e:	d14c      	bne.n	2957fa <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x10a>
  295760:	466c      	mov	r4, sp
  295762:	3426      	adds	r4, #38
  295764:	4640      	mov	r0, r8
  295766:	1c21      	adds	r1, r4, #0
  295768:	f7f9 fa82 	bl	28ec70 <_ZrsIbER14ReadFileStreamS1_RT_>
  29576c:	7823      	ldrb	r3, [r4, #0]
  29576e:	2b00      	cmp	r3, #0
  295770:	d10d      	bne.n	29578e <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x9e>
  295772:	465a      	mov	r2, fp
  295774:	2a00      	cmp	r2, #0
  295776:	d002      	beq.n	29577e <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x8e>
  295778:	4658      	mov	r0, fp
  29577a:	f7ec fcb7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  29577e:	b00b      	add	sp, #44
  295780:	4640      	mov	r0, r8
  295782:	bc3c      	pop	{r2, r3, r4, r5}
  295784:	4690      	mov	r8, r2
  295786:	4699      	mov	r9, r3
  295788:	46a2      	mov	sl, r4
  29578a:	46ab      	mov	fp, r5
  29578c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29578e:	466b      	mov	r3, sp
  295790:	3322      	adds	r3, #34
  295792:	1c19      	adds	r1, r3, #0
  295794:	4640      	mov	r0, r8
  295796:	9300      	str	r3, [sp, #0]
  295798:	f7f9 fd92 	bl	28f2c0 <_ZrsItER14ReadFileStreamS1_RT_>
  29579c:	9a00      	ldr	r2, [sp, #0]
  29579e:	8813      	ldrh	r3, [r2, #0]
  2957a0:	2b00      	cmp	r3, #0
  2957a2:	d0e6      	beq.n	295772 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x82>
  2957a4:	2300      	movs	r3, #0
  2957a6:	220a      	movs	r2, #10
  2957a8:	469a      	mov	sl, r3
  2957aa:	ac06      	add	r4, sp, #24
  2957ac:	4252      	negs	r2, r2
  2957ae:	465b      	mov	r3, fp
  2957b0:	2700      	movs	r7, #0
  2957b2:	9202      	str	r2, [sp, #8]
  2957b4:	9305      	str	r3, [sp, #20]
  2957b6:	46c1      	mov	r9, r8
  2957b8:	1c26      	adds	r6, r4, #0
  2957ba:	2200      	movs	r2, #0
  2957bc:	8037      	strh	r7, [r6, #0]
  2957be:	8077      	strh	r7, [r6, #2]
  2957c0:	80b7      	strh	r7, [r6, #4]
  2957c2:	80f7      	strh	r7, [r6, #6]
  2957c4:	7232      	strb	r2, [r6, #8]
  2957c6:	4648      	mov	r0, r9
  2957c8:	1c31      	adds	r1, r6, #0
  2957ca:	f7f9 fd8f 	bl	28f2ec <_ZrsI21SCollisionVertexIndexER14ReadFileStreamS2_RT_>
  2957ce:	68ec      	ldr	r4, [r5, #12]
  2957d0:	692b      	ldr	r3, [r5, #16]
  2957d2:	429c      	cmp	r4, r3
  2957d4:	d038      	beq.n	295848 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x158>
  2957d6:	1c20      	adds	r0, r4, #0
  2957d8:	1c31      	adds	r1, r6, #0
  2957da:	2209      	movs	r2, #9
  2957dc:	f7e9 ea66 	blx	27ecac <_stack+0x1fecac>
  2957e0:	68eb      	ldr	r3, [r5, #12]
  2957e2:	330a      	adds	r3, #10
  2957e4:	60eb      	str	r3, [r5, #12]
  2957e6:	9a00      	ldr	r2, [sp, #0]
  2957e8:	2301      	movs	r3, #1
  2957ea:	449a      	add	sl, r3
  2957ec:	8813      	ldrh	r3, [r2, #0]
  2957ee:	4553      	cmp	r3, sl
  2957f0:	d8e3      	bhi.n	2957ba <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0xca>
  2957f2:	9b05      	ldr	r3, [sp, #20]
  2957f4:	46c8      	mov	r8, r9
  2957f6:	469b      	mov	fp, r3
  2957f8:	e7bb      	b.n	295772 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x82>
  2957fa:	f7fa f85d 	bl	28f8b8 <_ZN16CollisionBodyDef5AllocEv>
  2957fe:	1c04      	adds	r4, r0, #0
  295800:	f7fb fe60 	bl	2914c4 <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EEC1Ej.clone.11>
  295804:	2300      	movs	r3, #0
  295806:	6123      	str	r3, [r4, #16]
  295808:	6163      	str	r3, [r4, #20]
  29580a:	60e3      	str	r3, [r4, #12]
  29580c:	61a3      	str	r3, [r4, #24]
  29580e:	6223      	str	r3, [r4, #32]
  295810:	6263      	str	r3, [r4, #36]
  295812:	62a3      	str	r3, [r4, #40]
  295814:	62e3      	str	r3, [r4, #44]
  295816:	6323      	str	r3, [r4, #48]
  295818:	2201      	movs	r2, #1
  29581a:	2334      	movs	r3, #52
  29581c:	54e2      	strb	r2, [r4, r3]
  29581e:	2335      	movs	r3, #53
  295820:	2200      	movs	r2, #0
  295822:	54e2      	strb	r2, [r4, r3]
  295824:	2336      	movs	r3, #54
  295826:	54e6      	strb	r6, [r4, r3]
  295828:	2337      	movs	r3, #55
  29582a:	61e6      	str	r6, [r4, #28]
  29582c:	54e6      	strb	r6, [r4, r3]
  29582e:	63a6      	str	r6, [r4, #56]
  295830:	4640      	mov	r0, r8
  295832:	606c      	str	r4, [r5, #4]
  295834:	1c21      	adds	r1, r4, #0
  295836:	f7fa f88b 	bl	28f950 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_>
  29583a:	e791      	b.n	295760 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x70>
  29583c:	4b30      	ldr	r3, [pc, #192]	(295900 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x210>)
  29583e:	58e3      	ldr	r3, [r4, r3]
  295840:	681a      	ldr	r2, [r3, #0]
  295842:	3201      	adds	r2, #1
  295844:	601a      	str	r2, [r3, #0]
  295846:	e779      	b.n	29573c <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x4c>
  295848:	68ab      	ldr	r3, [r5, #8]
  29584a:	4a2e      	ldr	r2, [pc, #184]	(295904 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x214>)
  29584c:	1ae3      	subs	r3, r4, r3
  29584e:	105b      	asrs	r3, r3, #1
  295850:	4353      	muls	r3, r2
  295852:	2201      	movs	r2, #1
  295854:	2b00      	cmp	r3, #0
  295856:	d000      	beq.n	29585a <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x16a>
  295858:	1c1a      	adds	r2, r3, #0
  29585a:	18d3      	adds	r3, r2, r3
  29585c:	009a      	lsls	r2, r3, #2
  29585e:	18d3      	adds	r3, r2, r3
  295860:	005b      	lsls	r3, r3, #1
  295862:	1c18      	adds	r0, r3, #0
  295864:	9304      	str	r3, [sp, #16]
  295866:	f7eb ff1f 	bl	2816a8 <_Z11CustomAllocj>
  29586a:	68ab      	ldr	r3, [r5, #8]
  29586c:	4683      	mov	fp, r0
  29586e:	1ae4      	subs	r4, r4, r3
  295870:	9301      	str	r3, [sp, #4]
  295872:	4b24      	ldr	r3, [pc, #144]	(295904 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x214>)
  295874:	1064      	asrs	r4, r4, #1
  295876:	1c1a      	adds	r2, r3, #0
  295878:	4362      	muls	r2, r4
  29587a:	1c04      	adds	r4, r0, #0
  29587c:	9203      	str	r2, [sp, #12]
  29587e:	2a00      	cmp	r2, #0
  295880:	dd19      	ble.n	2958b6 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x1c6>
  295882:	1c33      	adds	r3, r6, #0
  295884:	46d3      	mov	fp, sl
  295886:	2400      	movs	r4, #0
  295888:	46aa      	mov	sl, r5
  29588a:	1c06      	adds	r6, r0, #0
  29588c:	1c15      	adds	r5, r2, #0
  29588e:	4698      	mov	r8, r3
  295890:	9b01      	ldr	r3, [sp, #4]
  295892:	1930      	adds	r0, r6, r4
  295894:	2209      	movs	r2, #9
  295896:	1919      	adds	r1, r3, r4
  295898:	3d01      	subs	r5, #1
  29589a:	f7e9 ea08 	blx	27ecac <_stack+0x1fecac>
  29589e:	340a      	adds	r4, #10
  2958a0:	2d00      	cmp	r5, #0
  2958a2:	d1f5      	bne.n	295890 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x1a0>
  2958a4:	9a03      	ldr	r2, [sp, #12]
  2958a6:	4655      	mov	r5, sl
  2958a8:	46da      	mov	sl, fp
  2958aa:	0094      	lsls	r4, r2, #2
  2958ac:	18a4      	adds	r4, r4, r2
  2958ae:	46b3      	mov	fp, r6
  2958b0:	0064      	lsls	r4, r4, #1
  2958b2:	4646      	mov	r6, r8
  2958b4:	445c      	add	r4, fp
  2958b6:	1c20      	adds	r0, r4, #0
  2958b8:	1c31      	adds	r1, r6, #0
  2958ba:	2209      	movs	r2, #9
  2958bc:	f7e9 e9f6 	blx	27ecac <_stack+0x1fecac>
  2958c0:	68e8      	ldr	r0, [r5, #12]
  2958c2:	68ab      	ldr	r3, [r5, #8]
  2958c4:	340a      	adds	r4, #10
  2958c6:	4298      	cmp	r0, r3
  2958c8:	d00b      	beq.n	2958e2 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x1f2>
  2958ca:	1c02      	adds	r2, r0, #0
  2958cc:	3a0a      	subs	r2, #10
  2958ce:	1ad3      	subs	r3, r2, r3
  2958d0:	4a0d      	ldr	r2, [pc, #52]	(295908 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x218>)
  2958d2:	085b      	lsrs	r3, r3, #1
  2958d4:	4353      	muls	r3, r2
  2958d6:	4a0d      	ldr	r2, [pc, #52]	(29590c <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0x21c>)
  2958d8:	4013      	ands	r3, r2
  2958da:	9a02      	ldr	r2, [sp, #8]
  2958dc:	4353      	muls	r3, r2
  2958de:	3b0a      	subs	r3, #10
  2958e0:	18c0      	adds	r0, r0, r3
  2958e2:	2100      	movs	r1, #0
  2958e4:	f7eb fd68 	bl	2813b8 <_Z10CustomFreePvi>
  2958e8:	465b      	mov	r3, fp
  2958ea:	60ab      	str	r3, [r5, #8]
  2958ec:	60ec      	str	r4, [r5, #12]
  2958ee:	9a04      	ldr	r2, [sp, #16]
  2958f0:	1c13      	adds	r3, r2, #0
  2958f2:	445b      	add	r3, fp
  2958f4:	612b      	str	r3, [r5, #16]
  2958f6:	e776      	b.n	2957e6 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_+0xf6>
  2958f8:	003de482 	.word	0x003de482
  2958fc:	00000b24 	.word	0x00000b24
  295900:	00002ba8 	.word	0x00002ba8
  295904:	cccccccd 	.word	0xcccccccd
  295908:	4ccccccd 	.word	0x4ccccccd
  29590c:	7fffffff 	.word	0x7fffffff
