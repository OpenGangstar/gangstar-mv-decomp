/* _ZN11ASpriteData6AFrame4SwapEv
 * ASpriteData::AFrame::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71399
 * Address: 0x003654e5  Size: 0xb2
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: ASpriteData.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71399
 * Status: analysis listing
 */

003654e4 <_ZN11ASpriteData6AFrame4SwapEv>:
  3654e4:	b530      	push	{r4, r5, lr}
  3654e6:	b083      	sub	sp, #12
  3654e8:	2301      	movs	r3, #1
  3654ea:	9301      	str	r3, [sp, #4]
  3654ec:	ac01      	add	r4, sp, #4
  3654ee:	7823      	ldrb	r3, [r4, #0]
  3654f0:	2b00      	cmp	r3, #0
  3654f2:	d10f      	bne.n	365514 <_ZN11ASpriteData6AFrame4SwapEv+0x30>
  3654f4:	1c03      	adds	r3, r0, #0
  3654f6:	1c42      	adds	r2, r0, #1
  3654f8:	7815      	ldrb	r5, [r2, #0]
  3654fa:	7819      	ldrb	r1, [r3, #0]
  3654fc:	4069      	eors	r1, r5
  3654fe:	7019      	strb	r1, [r3, #0]
  365500:	7815      	ldrb	r5, [r2, #0]
  365502:	4069      	eors	r1, r5
  365504:	7011      	strb	r1, [r2, #0]
  365506:	781d      	ldrb	r5, [r3, #0]
  365508:	3a01      	subs	r2, #1
  36550a:	4069      	eors	r1, r5
  36550c:	7019      	strb	r1, [r3, #0]
  36550e:	3301      	adds	r3, #1
  365510:	4293      	cmp	r3, r2
  365512:	d3f1      	bcc.n	3654f8 <_ZN11ASpriteData6AFrame4SwapEv+0x14>
  365514:	2301      	movs	r3, #1
  365516:	9301      	str	r3, [sp, #4]
  365518:	7823      	ldrb	r3, [r4, #0]
  36551a:	2b00      	cmp	r3, #0
  36551c:	d10f      	bne.n	36553e <_ZN11ASpriteData6AFrame4SwapEv+0x5a>
  36551e:	1c83      	adds	r3, r0, #2
  365520:	1cc2      	adds	r2, r0, #3
  365522:	7815      	ldrb	r5, [r2, #0]
  365524:	7819      	ldrb	r1, [r3, #0]
  365526:	4069      	eors	r1, r5
  365528:	7019      	strb	r1, [r3, #0]
  36552a:	7815      	ldrb	r5, [r2, #0]
  36552c:	4069      	eors	r1, r5
  36552e:	7011      	strb	r1, [r2, #0]
  365530:	781d      	ldrb	r5, [r3, #0]
  365532:	3a01      	subs	r2, #1
  365534:	4069      	eors	r1, r5
  365536:	7019      	strb	r1, [r3, #0]
  365538:	3301      	adds	r3, #1
  36553a:	4293      	cmp	r3, r2
  36553c:	d3f1      	bcc.n	365522 <_ZN11ASpriteData6AFrame4SwapEv+0x3e>
  36553e:	2301      	movs	r3, #1
  365540:	9301      	str	r3, [sp, #4]
  365542:	7823      	ldrb	r3, [r4, #0]
  365544:	2b00      	cmp	r3, #0
  365546:	d10f      	bne.n	365568 <_ZN11ASpriteData6AFrame4SwapEv+0x84>
  365548:	1d03      	adds	r3, r0, #4
  36554a:	1d42      	adds	r2, r0, #5
  36554c:	7815      	ldrb	r5, [r2, #0]
  36554e:	7819      	ldrb	r1, [r3, #0]
  365550:	4069      	eors	r1, r5
  365552:	7019      	strb	r1, [r3, #0]
  365554:	7815      	ldrb	r5, [r2, #0]
  365556:	4069      	eors	r1, r5
  365558:	7011      	strb	r1, [r2, #0]
  36555a:	781d      	ldrb	r5, [r3, #0]
  36555c:	3a01      	subs	r2, #1
  36555e:	4069      	eors	r1, r5
  365560:	7019      	strb	r1, [r3, #0]
  365562:	3301      	adds	r3, #1
  365564:	4293      	cmp	r3, r2
  365566:	d3f1      	bcc.n	36554c <_ZN11ASpriteData6AFrame4SwapEv+0x68>
  365568:	2301      	movs	r3, #1
  36556a:	9301      	str	r3, [sp, #4]
  36556c:	7823      	ldrb	r3, [r4, #0]
  36556e:	2b00      	cmp	r3, #0
  365570:	d10f      	bne.n	365592 <_ZN11ASpriteData6AFrame4SwapEv+0xae>
  365572:	1d83      	adds	r3, r0, #6
  365574:	3007      	adds	r0, #7
  365576:	7801      	ldrb	r1, [r0, #0]
  365578:	781a      	ldrb	r2, [r3, #0]
  36557a:	404a      	eors	r2, r1
  36557c:	701a      	strb	r2, [r3, #0]
  36557e:	7801      	ldrb	r1, [r0, #0]
  365580:	404a      	eors	r2, r1
  365582:	7002      	strb	r2, [r0, #0]
  365584:	7819      	ldrb	r1, [r3, #0]
  365586:	3801      	subs	r0, #1
  365588:	404a      	eors	r2, r1
  36558a:	701a      	strb	r2, [r3, #0]
  36558c:	3301      	adds	r3, #1
  36558e:	4283      	cmp	r3, r0
  365590:	d3f1      	bcc.n	365576 <_ZN11ASpriteData6AFrame4SwapEv+0x92>
  365592:	b003      	add	sp, #12
  365594:	bd30      	pop	{r4, r5, pc}
