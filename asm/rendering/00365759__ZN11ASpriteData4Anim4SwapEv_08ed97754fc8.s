/* _ZN11ASpriteData4Anim4SwapEv
 * ASpriteData::Anim::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58135
 * Address: 0x00365759  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: ASpriteData.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58135
 * Status: analysis listing
 */

00365758 <_ZN11ASpriteData4Anim4SwapEv>:
  365758:	b530      	push	{r4, r5, lr}
  36575a:	b083      	sub	sp, #12
  36575c:	2301      	movs	r3, #1
  36575e:	9301      	str	r3, [sp, #4]
  365760:	ac01      	add	r4, sp, #4
  365762:	7823      	ldrb	r3, [r4, #0]
  365764:	2b00      	cmp	r3, #0
  365766:	d10f      	bne.n	365788 <_ZN11ASpriteData4Anim4SwapEv+0x30>
  365768:	1c03      	adds	r3, r0, #0
  36576a:	1c42      	adds	r2, r0, #1
  36576c:	7815      	ldrb	r5, [r2, #0]
  36576e:	7819      	ldrb	r1, [r3, #0]
  365770:	4069      	eors	r1, r5
  365772:	7019      	strb	r1, [r3, #0]
  365774:	7815      	ldrb	r5, [r2, #0]
  365776:	4069      	eors	r1, r5
  365778:	7011      	strb	r1, [r2, #0]
  36577a:	781d      	ldrb	r5, [r3, #0]
  36577c:	3a01      	subs	r2, #1
  36577e:	4069      	eors	r1, r5
  365780:	7019      	strb	r1, [r3, #0]
  365782:	3301      	adds	r3, #1
  365784:	4293      	cmp	r3, r2
  365786:	d3f1      	bcc.n	36576c <_ZN11ASpriteData4Anim4SwapEv+0x14>
  365788:	2301      	movs	r3, #1
  36578a:	9301      	str	r3, [sp, #4]
  36578c:	7823      	ldrb	r3, [r4, #0]
  36578e:	2b00      	cmp	r3, #0
  365790:	d10f      	bne.n	3657b2 <_ZN11ASpriteData4Anim4SwapEv+0x5a>
  365792:	1c83      	adds	r3, r0, #2
  365794:	1cc2      	adds	r2, r0, #3
  365796:	7815      	ldrb	r5, [r2, #0]
  365798:	7819      	ldrb	r1, [r3, #0]
  36579a:	4069      	eors	r1, r5
  36579c:	7019      	strb	r1, [r3, #0]
  36579e:	7815      	ldrb	r5, [r2, #0]
  3657a0:	4069      	eors	r1, r5
  3657a2:	7011      	strb	r1, [r2, #0]
  3657a4:	781d      	ldrb	r5, [r3, #0]
  3657a6:	3a01      	subs	r2, #1
  3657a8:	4069      	eors	r1, r5
  3657aa:	7019      	strb	r1, [r3, #0]
  3657ac:	3301      	adds	r3, #1
  3657ae:	4293      	cmp	r3, r2
  3657b0:	d3f1      	bcc.n	365796 <_ZN11ASpriteData4Anim4SwapEv+0x3e>
  3657b2:	2301      	movs	r3, #1
  3657b4:	9301      	str	r3, [sp, #4]
  3657b6:	7823      	ldrb	r3, [r4, #0]
  3657b8:	2b00      	cmp	r3, #0
  3657ba:	d10f      	bne.n	3657dc <_ZN11ASpriteData4Anim4SwapEv+0x84>
  3657bc:	1d03      	adds	r3, r0, #4
  3657be:	1dc2      	adds	r2, r0, #7
  3657c0:	7815      	ldrb	r5, [r2, #0]
  3657c2:	7819      	ldrb	r1, [r3, #0]
  3657c4:	4069      	eors	r1, r5
  3657c6:	7019      	strb	r1, [r3, #0]
  3657c8:	7815      	ldrb	r5, [r2, #0]
  3657ca:	4069      	eors	r1, r5
  3657cc:	7011      	strb	r1, [r2, #0]
  3657ce:	781d      	ldrb	r5, [r3, #0]
  3657d0:	3a01      	subs	r2, #1
  3657d2:	4069      	eors	r1, r5
  3657d4:	7019      	strb	r1, [r3, #0]
  3657d6:	3301      	adds	r3, #1
  3657d8:	4293      	cmp	r3, r2
  3657da:	d3f1      	bcc.n	3657c0 <_ZN11ASpriteData4Anim4SwapEv+0x68>
  3657dc:	2301      	movs	r3, #1
  3657de:	9301      	str	r3, [sp, #4]
  3657e0:	7823      	ldrb	r3, [r4, #0]
  3657e2:	2b00      	cmp	r3, #0
  3657e4:	d110      	bne.n	365808 <_ZN11ASpriteData4Anim4SwapEv+0xb0>
  3657e6:	1c03      	adds	r3, r0, #0
  3657e8:	3308      	adds	r3, #8
  3657ea:	300b      	adds	r0, #11
  3657ec:	7801      	ldrb	r1, [r0, #0]
  3657ee:	781a      	ldrb	r2, [r3, #0]
  3657f0:	404a      	eors	r2, r1
  3657f2:	701a      	strb	r2, [r3, #0]
  3657f4:	7801      	ldrb	r1, [r0, #0]
  3657f6:	404a      	eors	r2, r1
  3657f8:	7002      	strb	r2, [r0, #0]
  3657fa:	7819      	ldrb	r1, [r3, #0]
  3657fc:	3801      	subs	r0, #1
  3657fe:	404a      	eors	r2, r1
  365800:	701a      	strb	r2, [r3, #0]
  365802:	3301      	adds	r3, #1
  365804:	4283      	cmp	r3, r0
  365806:	d3f1      	bcc.n	3657ec <_ZN11ASpriteData4Anim4SwapEv+0x94>
  365808:	b003      	add	sp, #12
  36580a:	bd30      	pop	{r4, r5, pc}
