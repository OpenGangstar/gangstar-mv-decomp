/* _ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_
 * ASprite::GetPixelInfoInFrame(int, int, int, int&, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57845
 * Address: 0x003636b9  Size: 0x1cc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57845
 * Status: analysis listing
 */

003636b8 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_>:
  3636b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3636ba:	465f      	mov	r7, fp
  3636bc:	4656      	mov	r6, sl
  3636be:	464d      	mov	r5, r9
  3636c0:	4644      	mov	r4, r8
  3636c2:	b4f0      	push	{r4, r5, r6, r7}
  3636c4:	b089      	sub	sp, #36
  3636c6:	9204      	str	r2, [sp, #16]
  3636c8:	9006      	str	r0, [sp, #24]
  3636ca:	9305      	str	r3, [sp, #20]
  3636cc:	6840      	ldr	r0, [r0, #4]
  3636ce:	00ca      	lsls	r2, r1, #3
  3636d0:	1a51      	subs	r1, r2, r1
  3636d2:	6a83      	ldr	r3, [r0, #40]
  3636d4:	4683      	mov	fp, r0
  3636d6:	0089      	lsls	r1, r1, #2
  3636d8:	445b      	add	r3, fp
  3636da:	1859      	adds	r1, r3, r1
  3636dc:	784b      	ldrb	r3, [r1, #1]
  3636de:	780a      	ldrb	r2, [r1, #0]
  3636e0:	021b      	lsls	r3, r3, #8
  3636e2:	4313      	orrs	r3, r2
  3636e4:	041b      	lsls	r3, r3, #16
  3636e6:	141b      	asrs	r3, r3, #16
  3636e8:	2b00      	cmp	r3, #0
  3636ea:	dc00      	bgt.n	3636ee <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x36>
  3636ec:	e0c0      	b.n	363870 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1b8>
  3636ee:	7d4a      	ldrb	r2, [r1, #21]
  3636f0:	7d08      	ldrb	r0, [r1, #20]
  3636f2:	465d      	mov	r5, fp
  3636f4:	0212      	lsls	r2, r2, #8
  3636f6:	4302      	orrs	r2, r0
  3636f8:	6aec      	ldr	r4, [r5, #44]
  3636fa:	6a28      	ldr	r0, [r5, #32]
  3636fc:	0412      	lsls	r2, r2, #16
  3636fe:	1412      	asrs	r2, r2, #16
  363700:	46a2      	mov	sl, r4
  363702:	4458      	add	r0, fp
  363704:	4694      	mov	ip, r2
  363706:	00d1      	lsls	r1, r2, #3
  363708:	44da      	add	sl, fp
  36370a:	2200      	movs	r2, #0
  36370c:	4699      	mov	r9, r3
  36370e:	9507      	str	r5, [sp, #28]
  363710:	4680      	mov	r8, r0
  363712:	4653      	mov	r3, sl
  363714:	1858      	adds	r0, r3, r1
  363716:	7843      	ldrb	r3, [r0, #1]
  363718:	7804      	ldrb	r4, [r0, #0]
  36371a:	4693      	mov	fp, r2
  36371c:	021b      	lsls	r3, r3, #8
  36371e:	4323      	orrs	r3, r4
  363720:	009c      	lsls	r4, r3, #2
  363722:	18e3      	adds	r3, r4, r3
  363724:	005b      	lsls	r3, r3, #1
  363726:	4443      	add	r3, r8
  363728:	781c      	ldrb	r4, [r3, #0]
  36372a:	44e3      	add	fp, ip
  36372c:	2c00      	cmp	r4, #0
  36372e:	d000      	beq.n	363732 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x7a>
  363730:	e099      	b.n	363866 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1ae>
  363732:	7884      	ldrb	r4, [r0, #2]
  363734:	9400      	str	r4, [sp, #0]
  363736:	78c5      	ldrb	r5, [r0, #3]
  363738:	9501      	str	r5, [sp, #4]
  36373a:	022c      	lsls	r4, r5, #8
  36373c:	9d00      	ldr	r5, [sp, #0]
  36373e:	79de      	ldrb	r6, [r3, #7]
  363740:	432c      	orrs	r4, r5
  363742:	799d      	ldrb	r5, [r3, #6]
  363744:	0236      	lsls	r6, r6, #8
  363746:	0424      	lsls	r4, r4, #16
  363748:	432e      	orrs	r6, r5
  36374a:	7905      	ldrb	r5, [r0, #4]
  36374c:	0436      	lsls	r6, r6, #16
  36374e:	1424      	asrs	r4, r4, #16
  363750:	9502      	str	r5, [sp, #8]
  363752:	7940      	ldrb	r0, [r0, #5]
  363754:	1436      	asrs	r6, r6, #16
  363756:	1936      	adds	r6, r6, r4
  363758:	9003      	str	r0, [sp, #12]
  36375a:	7a5f      	ldrb	r7, [r3, #9]
  36375c:	0200      	lsls	r0, r0, #8
  36375e:	4328      	orrs	r0, r5
  363760:	7a1d      	ldrb	r5, [r3, #8]
  363762:	023f      	lsls	r7, r7, #8
  363764:	0400      	lsls	r0, r0, #16
  363766:	433d      	orrs	r5, r7
  363768:	042d      	lsls	r5, r5, #16
  36376a:	1400      	asrs	r0, r0, #16
  36376c:	142d      	asrs	r5, r5, #16
  36376e:	182d      	adds	r5, r5, r0
  363770:	1c37      	adds	r7, r6, #0
  363772:	42a6      	cmp	r6, r4
  363774:	dd00      	ble.n	363778 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0xc0>
  363776:	1c27      	adds	r7, r4, #0
  363778:	42a6      	cmp	r6, r4
  36377a:	da00      	bge.n	36377e <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0xc6>
  36377c:	1c26      	adds	r6, r4, #0
  36377e:	1c2c      	adds	r4, r5, #0
  363780:	4285      	cmp	r5, r0
  363782:	dd00      	ble.n	363786 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0xce>
  363784:	1c04      	adds	r4, r0, #0
  363786:	4285      	cmp	r5, r0
  363788:	da00      	bge.n	36378c <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0xd4>
  36378a:	1c05      	adds	r5, r0, #0
  36378c:	9804      	ldr	r0, [sp, #16]
  36378e:	42b8      	cmp	r0, r7
  363790:	db69      	blt.n	363866 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1ae>
  363792:	42b0      	cmp	r0, r6
  363794:	dc67      	bgt.n	363866 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1ae>
  363796:	9805      	ldr	r0, [sp, #20]
  363798:	42a0      	cmp	r0, r4
  36379a:	db64      	blt.n	363866 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1ae>
  36379c:	42a8      	cmp	r0, r5
  36379e:	dc62      	bgt.n	363866 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1ae>
  3637a0:	9907      	ldr	r1, [sp, #28]
  3637a2:	465e      	mov	r6, fp
  3637a4:	9d03      	ldr	r5, [sp, #12]
  3637a6:	69ca      	ldr	r2, [r1, #28]
  3637a8:	468b      	mov	fp, r1
  3637aa:	7859      	ldrb	r1, [r3, #1]
  3637ac:	445a      	add	r2, fp
  3637ae:	0088      	lsls	r0, r1, #2
  3637b0:	1841      	adds	r1, r0, r1
  3637b2:	0089      	lsls	r1, r1, #2
  3637b4:	1852      	adds	r2, r2, r1
  3637b6:	7c54      	ldrb	r4, [r2, #17]
  3637b8:	7c11      	ldrb	r1, [r2, #16]
  3637ba:	7958      	ldrb	r0, [r3, #5]
  3637bc:	0224      	lsls	r4, r4, #8
  3637be:	430c      	orrs	r4, r1
  3637c0:	7c91      	ldrb	r1, [r2, #18]
  3637c2:	0200      	lsls	r0, r0, #8
  3637c4:	0409      	lsls	r1, r1, #16
  3637c6:	430c      	orrs	r4, r1
  3637c8:	7cd1      	ldrb	r1, [r2, #19]
  3637ca:	0609      	lsls	r1, r1, #24
  3637cc:	430c      	orrs	r4, r1
  3637ce:	7919      	ldrb	r1, [r3, #4]
  3637d0:	4301      	orrs	r1, r0
  3637d2:	0228      	lsls	r0, r5, #8
  3637d4:	9d02      	ldr	r5, [sp, #8]
  3637d6:	0409      	lsls	r1, r1, #16
  3637d8:	1409      	asrs	r1, r1, #16
  3637da:	4328      	orrs	r0, r5
  3637dc:	0400      	lsls	r0, r0, #16
  3637de:	1400      	asrs	r0, r0, #16
  3637e0:	1a08      	subs	r0, r1, r0
  3637e2:	9905      	ldr	r1, [sp, #20]
  3637e4:	7815      	ldrb	r5, [r2, #0]
  3637e6:	1840      	adds	r0, r0, r1
  3637e8:	7851      	ldrb	r1, [r2, #1]
  3637ea:	0209      	lsls	r1, r1, #8
  3637ec:	4329      	orrs	r1, r5
  3637ee:	7895      	ldrb	r5, [r2, #2]
  3637f0:	042d      	lsls	r5, r5, #16
  3637f2:	4329      	orrs	r1, r5
  3637f4:	78d5      	ldrb	r5, [r2, #3]
  3637f6:	062d      	lsls	r5, r5, #24
  3637f8:	4329      	orrs	r1, r5
  3637fa:	4341      	muls	r1, r0
  3637fc:	78d8      	ldrb	r0, [r3, #3]
  3637fe:	789d      	ldrb	r5, [r3, #2]
  363800:	0200      	lsls	r0, r0, #8
  363802:	4328      	orrs	r0, r5
  363804:	9d01      	ldr	r5, [sp, #4]
  363806:	0400      	lsls	r0, r0, #16
  363808:	1400      	asrs	r0, r0, #16
  36380a:	022b      	lsls	r3, r5, #8
  36380c:	9d00      	ldr	r5, [sp, #0]
  36380e:	432b      	orrs	r3, r5
  363810:	9d04      	ldr	r5, [sp, #16]
  363812:	041b      	lsls	r3, r3, #16
  363814:	141b      	asrs	r3, r3, #16
  363816:	1ac3      	subs	r3, r0, r3
  363818:	1c28      	adds	r0, r5, #0
  36381a:	4458      	add	r0, fp
  36381c:	1904      	adds	r4, r0, r4
  36381e:	1864      	adds	r4, r4, r1
  363820:	5ce0      	ldrb	r0, [r4, r3]
  363822:	9b12      	ldr	r3, [sp, #72]
  363824:	601e      	str	r6, [r3, #0]
  363826:	9b06      	ldr	r3, [sp, #24]
  363828:	7b14      	ldrb	r4, [r2, #12]
  36382a:	6859      	ldr	r1, [r3, #4]
  36382c:	7b53      	ldrb	r3, [r2, #13]
  36382e:	021b      	lsls	r3, r3, #8
  363830:	4323      	orrs	r3, r4
  363832:	7b94      	ldrb	r4, [r2, #14]
  363834:	7bd2      	ldrb	r2, [r2, #15]
  363836:	0424      	lsls	r4, r4, #16
  363838:	4323      	orrs	r3, r4
  36383a:	0612      	lsls	r2, r2, #24
  36383c:	4313      	orrs	r3, r2
  36383e:	18cb      	adds	r3, r1, r3
  363840:	795a      	ldrb	r2, [r3, #5]
  363842:	791c      	ldrb	r4, [r3, #4]
  363844:	0212      	lsls	r2, r2, #8
  363846:	4322      	orrs	r2, r4
  363848:	799c      	ldrb	r4, [r3, #6]
  36384a:	79db      	ldrb	r3, [r3, #7]
  36384c:	0424      	lsls	r4, r4, #16
  36384e:	4322      	orrs	r2, r4
  363850:	061b      	lsls	r3, r3, #24
  363852:	4313      	orrs	r3, r2
  363854:	0082      	lsls	r2, r0, #2
  363856:	1889      	adds	r1, r1, r2
  363858:	58ca      	ldr	r2, [r1, r3]
  36385a:	4b09      	ldr	r3, [pc, #36]	(363880 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1c8>)
  36385c:	2001      	movs	r0, #1
  36385e:	401a      	ands	r2, r3
  363860:	9b13      	ldr	r3, [sp, #76]
  363862:	601a      	str	r2, [r3, #0]
  363864:	e005      	b.n	363872 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1ba>
  363866:	3201      	adds	r2, #1
  363868:	3108      	adds	r1, #8
  36386a:	4591      	cmp	r9, r2
  36386c:	dd00      	ble.n	363870 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x1b8>
  36386e:	e750      	b.n	363712 <_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_+0x5a>
  363870:	2000      	movs	r0, #0
  363872:	b009      	add	sp, #36
  363874:	bc3c      	pop	{r2, r3, r4, r5}
  363876:	4690      	mov	r8, r2
  363878:	4699      	mov	r9, r3
  36387a:	46a2      	mov	sl, r4
  36387c:	46ab      	mov	fp, r5
  36387e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  363880:	00ffffff 	.word	0x00ffffff
