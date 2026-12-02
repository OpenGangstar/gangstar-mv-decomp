/* _ZN11ASpriteData5Image4SwapEv
 * ASpriteData::Image::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59654
 * Address: 0x003656a1  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: ASpriteData.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59654
 * Status: analysis listing
 */

003656a0 <_ZN11ASpriteData5Image4SwapEv>:
  3656a0:	b530      	push	{r4, r5, lr}
  3656a2:	b083      	sub	sp, #12
  3656a4:	2301      	movs	r3, #1
  3656a6:	9301      	str	r3, [sp, #4]
  3656a8:	ac01      	add	r4, sp, #4
  3656aa:	7823      	ldrb	r3, [r4, #0]
  3656ac:	2b00      	cmp	r3, #0
  3656ae:	d10f      	bne.n	3656d0 <_ZN11ASpriteData5Image4SwapEv+0x30>
  3656b0:	1c03      	adds	r3, r0, #0
  3656b2:	1cc2      	adds	r2, r0, #3
  3656b4:	7815      	ldrb	r5, [r2, #0]
  3656b6:	7819      	ldrb	r1, [r3, #0]
  3656b8:	4069      	eors	r1, r5
  3656ba:	7019      	strb	r1, [r3, #0]
  3656bc:	7815      	ldrb	r5, [r2, #0]
  3656be:	4069      	eors	r1, r5
  3656c0:	7011      	strb	r1, [r2, #0]
  3656c2:	781d      	ldrb	r5, [r3, #0]
  3656c4:	3a01      	subs	r2, #1
  3656c6:	4069      	eors	r1, r5
  3656c8:	7019      	strb	r1, [r3, #0]
  3656ca:	3301      	adds	r3, #1
  3656cc:	4293      	cmp	r3, r2
  3656ce:	d3f1      	bcc.n	3656b4 <_ZN11ASpriteData5Image4SwapEv+0x14>
  3656d0:	2301      	movs	r3, #1
  3656d2:	9301      	str	r3, [sp, #4]
  3656d4:	7823      	ldrb	r3, [r4, #0]
  3656d6:	2b00      	cmp	r3, #0
  3656d8:	d10f      	bne.n	3656fa <_ZN11ASpriteData5Image4SwapEv+0x5a>
  3656da:	1d03      	adds	r3, r0, #4
  3656dc:	1dc2      	adds	r2, r0, #7
  3656de:	7815      	ldrb	r5, [r2, #0]
  3656e0:	7819      	ldrb	r1, [r3, #0]
  3656e2:	4069      	eors	r1, r5
  3656e4:	7019      	strb	r1, [r3, #0]
  3656e6:	7815      	ldrb	r5, [r2, #0]
  3656e8:	4069      	eors	r1, r5
  3656ea:	7011      	strb	r1, [r2, #0]
  3656ec:	781d      	ldrb	r5, [r3, #0]
  3656ee:	3a01      	subs	r2, #1
  3656f0:	4069      	eors	r1, r5
  3656f2:	7019      	strb	r1, [r3, #0]
  3656f4:	3301      	adds	r3, #1
  3656f6:	4293      	cmp	r3, r2
  3656f8:	d3f1      	bcc.n	3656de <_ZN11ASpriteData5Image4SwapEv+0x3e>
  3656fa:	2301      	movs	r3, #1
  3656fc:	9301      	str	r3, [sp, #4]
  3656fe:	7823      	ldrb	r3, [r4, #0]
  365700:	2b00      	cmp	r3, #0
  365702:	d111      	bne.n	365728 <_ZN11ASpriteData5Image4SwapEv+0x88>
  365704:	1c03      	adds	r3, r0, #0
  365706:	1c02      	adds	r2, r0, #0
  365708:	3308      	adds	r3, #8
  36570a:	320b      	adds	r2, #11
  36570c:	7815      	ldrb	r5, [r2, #0]
  36570e:	7819      	ldrb	r1, [r3, #0]
  365710:	4069      	eors	r1, r5
  365712:	7019      	strb	r1, [r3, #0]
  365714:	7815      	ldrb	r5, [r2, #0]
  365716:	4069      	eors	r1, r5
  365718:	7011      	strb	r1, [r2, #0]
  36571a:	781d      	ldrb	r5, [r3, #0]
  36571c:	3a01      	subs	r2, #1
  36571e:	4069      	eors	r1, r5
  365720:	7019      	strb	r1, [r3, #0]
  365722:	3301      	adds	r3, #1
  365724:	4293      	cmp	r3, r2
  365726:	d3f1      	bcc.n	36570c <_ZN11ASpriteData5Image4SwapEv+0x6c>
  365728:	2301      	movs	r3, #1
  36572a:	9301      	str	r3, [sp, #4]
  36572c:	7823      	ldrb	r3, [r4, #0]
  36572e:	2b00      	cmp	r3, #0
  365730:	d110      	bne.n	365754 <_ZN11ASpriteData5Image4SwapEv+0xb4>
  365732:	1c03      	adds	r3, r0, #0
  365734:	330c      	adds	r3, #12
  365736:	300f      	adds	r0, #15
  365738:	7801      	ldrb	r1, [r0, #0]
  36573a:	781a      	ldrb	r2, [r3, #0]
  36573c:	404a      	eors	r2, r1
  36573e:	701a      	strb	r2, [r3, #0]
  365740:	7801      	ldrb	r1, [r0, #0]
  365742:	404a      	eors	r2, r1
  365744:	7002      	strb	r2, [r0, #0]
  365746:	7819      	ldrb	r1, [r3, #0]
  365748:	3801      	subs	r0, #1
  36574a:	404a      	eors	r2, r1
  36574c:	701a      	strb	r2, [r3, #0]
  36574e:	3301      	adds	r3, #1
  365750:	4283      	cmp	r3, r0
  365752:	d3f1      	bcc.n	365738 <_ZN11ASpriteData5Image4SwapEv+0x98>
  365754:	b003      	add	sp, #12
  365756:	bd30      	pop	{r4, r5, pc}
