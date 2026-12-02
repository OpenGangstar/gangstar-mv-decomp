/* _ZN11ASpriteData7FModule4SwapEv
 * ASpriteData::FModule::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47087
 * Address: 0x0036545d  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: ASpriteData.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47087
 * Status: analysis listing
 */

0036545c <_ZN11ASpriteData7FModule4SwapEv>:
  36545c:	b530      	push	{r4, r5, lr}
  36545e:	b083      	sub	sp, #12
  365460:	2301      	movs	r3, #1
  365462:	9301      	str	r3, [sp, #4]
  365464:	ad01      	add	r5, sp, #4
  365466:	782b      	ldrb	r3, [r5, #0]
  365468:	2b00      	cmp	r3, #0
  36546a:	d10f      	bne.n	36548c <_ZN11ASpriteData7FModule4SwapEv+0x30>
  36546c:	1c03      	adds	r3, r0, #0
  36546e:	1c42      	adds	r2, r0, #1
  365470:	7814      	ldrb	r4, [r2, #0]
  365472:	7819      	ldrb	r1, [r3, #0]
  365474:	4061      	eors	r1, r4
  365476:	7019      	strb	r1, [r3, #0]
  365478:	7814      	ldrb	r4, [r2, #0]
  36547a:	4061      	eors	r1, r4
  36547c:	7011      	strb	r1, [r2, #0]
  36547e:	781c      	ldrb	r4, [r3, #0]
  365480:	3a01      	subs	r2, #1
  365482:	4061      	eors	r1, r4
  365484:	7019      	strb	r1, [r3, #0]
  365486:	3301      	adds	r3, #1
  365488:	4293      	cmp	r3, r2
  36548a:	d3f1      	bcc.n	365470 <_ZN11ASpriteData7FModule4SwapEv+0x14>
  36548c:	2301      	movs	r3, #1
  36548e:	9301      	str	r3, [sp, #4]
  365490:	782b      	ldrb	r3, [r5, #0]
  365492:	2b00      	cmp	r3, #0
  365494:	d10f      	bne.n	3654b6 <_ZN11ASpriteData7FModule4SwapEv+0x5a>
  365496:	1c83      	adds	r3, r0, #2
  365498:	1cc2      	adds	r2, r0, #3
  36549a:	7814      	ldrb	r4, [r2, #0]
  36549c:	7819      	ldrb	r1, [r3, #0]
  36549e:	4061      	eors	r1, r4
  3654a0:	7019      	strb	r1, [r3, #0]
  3654a2:	7814      	ldrb	r4, [r2, #0]
  3654a4:	4061      	eors	r1, r4
  3654a6:	7011      	strb	r1, [r2, #0]
  3654a8:	781c      	ldrb	r4, [r3, #0]
  3654aa:	3a01      	subs	r2, #1
  3654ac:	4061      	eors	r1, r4
  3654ae:	7019      	strb	r1, [r3, #0]
  3654b0:	3301      	adds	r3, #1
  3654b2:	4293      	cmp	r3, r2
  3654b4:	d3f1      	bcc.n	36549a <_ZN11ASpriteData7FModule4SwapEv+0x3e>
  3654b6:	2301      	movs	r3, #1
  3654b8:	9301      	str	r3, [sp, #4]
  3654ba:	782b      	ldrb	r3, [r5, #0]
  3654bc:	2b00      	cmp	r3, #0
  3654be:	d10f      	bne.n	3654e0 <_ZN11ASpriteData7FModule4SwapEv+0x84>
  3654c0:	1d03      	adds	r3, r0, #4
  3654c2:	3005      	adds	r0, #5
  3654c4:	7801      	ldrb	r1, [r0, #0]
  3654c6:	781a      	ldrb	r2, [r3, #0]
  3654c8:	404a      	eors	r2, r1
  3654ca:	701a      	strb	r2, [r3, #0]
  3654cc:	7801      	ldrb	r1, [r0, #0]
  3654ce:	404a      	eors	r2, r1
  3654d0:	7002      	strb	r2, [r0, #0]
  3654d2:	7819      	ldrb	r1, [r3, #0]
  3654d4:	3801      	subs	r0, #1
  3654d6:	404a      	eors	r2, r1
  3654d8:	701a      	strb	r2, [r3, #0]
  3654da:	3301      	adds	r3, #1
  3654dc:	4283      	cmp	r3, r0
  3654de:	d3f1      	bcc.n	3654c4 <_ZN11ASpriteData7FModule4SwapEv+0x68>
  3654e0:	b003      	add	sp, #12
  3654e2:	bd30      	pop	{r4, r5, pc}
