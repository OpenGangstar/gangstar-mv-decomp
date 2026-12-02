/* _ZN11ASpriteData6Module4SwapEv
 * ASpriteData::Module::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63623
 * Address: 0x00365599  Size: 0xea
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: ASpriteData.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63623
 * Status: analysis listing
 */

00365598 <_ZN11ASpriteData6Module4SwapEv>:
  365598:	b530      	push	{r4, r5, lr}
  36559a:	7803      	ldrb	r3, [r0, #0]
  36559c:	b083      	sub	sp, #12
  36559e:	2b00      	cmp	r3, #0
  3655a0:	d158      	bne.n	365654 <_ZN11ASpriteData6Module4SwapEv+0xbc>
  3655a2:	2301      	movs	r3, #1
  3655a4:	9301      	str	r3, [sp, #4]
  3655a6:	ac01      	add	r4, sp, #4
  3655a8:	7823      	ldrb	r3, [r4, #0]
  3655aa:	2b00      	cmp	r3, #0
  3655ac:	d10f      	bne.n	3655ce <_ZN11ASpriteData6Module4SwapEv+0x36>
  3655ae:	1c83      	adds	r3, r0, #2
  3655b0:	1cc2      	adds	r2, r0, #3
  3655b2:	7815      	ldrb	r5, [r2, #0]
  3655b4:	7819      	ldrb	r1, [r3, #0]
  3655b6:	4069      	eors	r1, r5
  3655b8:	7019      	strb	r1, [r3, #0]
  3655ba:	7815      	ldrb	r5, [r2, #0]
  3655bc:	4069      	eors	r1, r5
  3655be:	7011      	strb	r1, [r2, #0]
  3655c0:	781d      	ldrb	r5, [r3, #0]
  3655c2:	3a01      	subs	r2, #1
  3655c4:	4069      	eors	r1, r5
  3655c6:	7019      	strb	r1, [r3, #0]
  3655c8:	3301      	adds	r3, #1
  3655ca:	4293      	cmp	r3, r2
  3655cc:	d3f1      	bcc.n	3655b2 <_ZN11ASpriteData6Module4SwapEv+0x1a>
  3655ce:	2301      	movs	r3, #1
  3655d0:	9301      	str	r3, [sp, #4]
  3655d2:	7823      	ldrb	r3, [r4, #0]
  3655d4:	2b00      	cmp	r3, #0
  3655d6:	d02c      	beq.n	365632 <_ZN11ASpriteData6Module4SwapEv+0x9a>
  3655d8:	2301      	movs	r3, #1
  3655da:	9301      	str	r3, [sp, #4]
  3655dc:	7823      	ldrb	r3, [r4, #0]
  3655de:	2b00      	cmp	r3, #0
  3655e0:	d10f      	bne.n	365602 <_ZN11ASpriteData6Module4SwapEv+0x6a>
  3655e2:	1d83      	adds	r3, r0, #6
  3655e4:	1dc2      	adds	r2, r0, #7
  3655e6:	7815      	ldrb	r5, [r2, #0]
  3655e8:	7819      	ldrb	r1, [r3, #0]
  3655ea:	4069      	eors	r1, r5
  3655ec:	7019      	strb	r1, [r3, #0]
  3655ee:	7815      	ldrb	r5, [r2, #0]
  3655f0:	4069      	eors	r1, r5
  3655f2:	7011      	strb	r1, [r2, #0]
  3655f4:	781d      	ldrb	r5, [r3, #0]
  3655f6:	3a01      	subs	r2, #1
  3655f8:	4069      	eors	r1, r5
  3655fa:	7019      	strb	r1, [r3, #0]
  3655fc:	3301      	adds	r3, #1
  3655fe:	4293      	cmp	r3, r2
  365600:	d3f1      	bcc.n	3655e6 <_ZN11ASpriteData6Module4SwapEv+0x4e>
  365602:	2301      	movs	r3, #1
  365604:	9301      	str	r3, [sp, #4]
  365606:	7823      	ldrb	r3, [r4, #0]
  365608:	2b00      	cmp	r3, #0
  36560a:	d110      	bne.n	36562e <_ZN11ASpriteData6Module4SwapEv+0x96>
  36560c:	1c03      	adds	r3, r0, #0
  36560e:	3308      	adds	r3, #8
  365610:	3009      	adds	r0, #9
  365612:	7801      	ldrb	r1, [r0, #0]
  365614:	781a      	ldrb	r2, [r3, #0]
  365616:	404a      	eors	r2, r1
  365618:	701a      	strb	r2, [r3, #0]
  36561a:	7801      	ldrb	r1, [r0, #0]
  36561c:	404a      	eors	r2, r1
  36561e:	7002      	strb	r2, [r0, #0]
  365620:	7819      	ldrb	r1, [r3, #0]
  365622:	3801      	subs	r0, #1
  365624:	404a      	eors	r2, r1
  365626:	701a      	strb	r2, [r3, #0]
  365628:	3301      	adds	r3, #1
  36562a:	4283      	cmp	r3, r0
  36562c:	d3f1      	bcc.n	365612 <_ZN11ASpriteData6Module4SwapEv+0x7a>
  36562e:	b003      	add	sp, #12
  365630:	bd30      	pop	{r4, r5, pc}
  365632:	1d03      	adds	r3, r0, #4
  365634:	1d42      	adds	r2, r0, #5
  365636:	7815      	ldrb	r5, [r2, #0]
  365638:	7819      	ldrb	r1, [r3, #0]
  36563a:	4069      	eors	r1, r5
  36563c:	7019      	strb	r1, [r3, #0]
  36563e:	7815      	ldrb	r5, [r2, #0]
  365640:	4069      	eors	r1, r5
  365642:	7011      	strb	r1, [r2, #0]
  365644:	781d      	ldrb	r5, [r3, #0]
  365646:	3a01      	subs	r2, #1
  365648:	4069      	eors	r1, r5
  36564a:	7019      	strb	r1, [r3, #0]
  36564c:	3301      	adds	r3, #1
  36564e:	4293      	cmp	r3, r2
  365650:	d3f1      	bcc.n	365636 <_ZN11ASpriteData6Module4SwapEv+0x9e>
  365652:	e7c1      	b.n	3655d8 <_ZN11ASpriteData6Module4SwapEv+0x40>
  365654:	2301      	movs	r3, #1
  365656:	9301      	str	r3, [sp, #4]
  365658:	ac01      	add	r4, sp, #4
  36565a:	7823      	ldrb	r3, [r4, #0]
  36565c:	2b00      	cmp	r3, #0
  36565e:	d1bb      	bne.n	3655d8 <_ZN11ASpriteData6Module4SwapEv+0x40>
  365660:	1c43      	adds	r3, r0, #1
  365662:	1d02      	adds	r2, r0, #4
  365664:	7815      	ldrb	r5, [r2, #0]
  365666:	7819      	ldrb	r1, [r3, #0]
  365668:	4069      	eors	r1, r5
  36566a:	7019      	strb	r1, [r3, #0]
  36566c:	7815      	ldrb	r5, [r2, #0]
  36566e:	4069      	eors	r1, r5
  365670:	7011      	strb	r1, [r2, #0]
  365672:	781d      	ldrb	r5, [r3, #0]
  365674:	3a01      	subs	r2, #1
  365676:	4069      	eors	r1, r5
  365678:	7019      	strb	r1, [r3, #0]
  36567a:	3301      	adds	r3, #1
  36567c:	4293      	cmp	r3, r2
  36567e:	d3f1      	bcc.n	365664 <_ZN11ASpriteData6Module4SwapEv+0xcc>
  365680:	e7aa      	b.n	3655d8 <_ZN11ASpriteData6Module4SwapEv+0x40>
