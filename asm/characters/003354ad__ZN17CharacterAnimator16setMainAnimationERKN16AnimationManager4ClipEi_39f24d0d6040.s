/* _ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi
 * CharacterAnimator::setMainAnimation(AnimationManager::Clip const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59709
 * Address: 0x003354ad  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59709
 * Status: analysis listing
 */

003354ac <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi>:
  3354ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  3354ae:	4657      	mov	r7, sl
  3354b0:	464e      	mov	r6, r9
  3354b2:	4645      	mov	r5, r8
  3354b4:	b4e0      	push	{r5, r6, r7}
  3354b6:	23c0      	movs	r3, #192
  3354b8:	009b      	lsls	r3, r3, #2
  3354ba:	1c16      	adds	r6, r2, #0
  3354bc:	58c3      	ldr	r3, [r0, r3]
  3354be:	688a      	ldr	r2, [r1, #8]
  3354c0:	b082      	sub	sp, #8
  3354c2:	1c04      	adds	r4, r0, #0
  3354c4:	429a      	cmp	r2, r3
  3354c6:	d059      	beq.n	33557c <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0xd0>
  3354c8:	23bf      	movs	r3, #191
  3354ca:	009b      	lsls	r3, r3, #2
  3354cc:	58c3      	ldr	r3, [r0, r3]
  3354ce:	20be      	movs	r0, #190
  3354d0:	0080      	lsls	r0, r0, #2
  3354d2:	3b08      	subs	r3, #8
  3354d4:	1e5a      	subs	r2, r3, #1
  3354d6:	4193      	sbcs	r3, r2
  3354d8:	1825      	adds	r5, r4, r0
  3354da:	425b      	negs	r3, r3
  3354dc:	401e      	ands	r6, r3
  3354de:	1c2b      	adds	r3, r5, #0
  3354e0:	c985      	ldmia	r1!, {r0, r2, r7}
  3354e2:	c385      	stmia	r3!, {r0, r2, r7}
  3354e4:	c985      	ldmia	r1!, {r0, r2, r7}
  3354e6:	c385      	stmia	r3!, {r0, r2, r7}
  3354e8:	c984      	ldmia	r1!, {r2, r7}
  3354ea:	c384      	stmia	r3!, {r2, r7}
  3354ec:	23c4      	movs	r3, #196
  3354ee:	009b      	lsls	r3, r3, #2
  3354f0:	58e0      	ldr	r0, [r4, r3]
  3354f2:	f7fa fc67 	bl	32fdc4 <_ZN16AnimationManager15isFullAnimationEi>
  3354f6:	2800      	cmp	r0, #0
  3354f8:	d128      	bne.n	33554c <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0xa0>
  3354fa:	23c8      	movs	r3, #200
  3354fc:	009b      	lsls	r3, r3, #2
  3354fe:	58e3      	ldr	r3, [r4, r3]
  335500:	3302      	adds	r3, #2
  335502:	d023      	beq.n	33554c <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0xa0>
  335504:	23b5      	movs	r3, #181
  335506:	009b      	lsls	r3, r3, #2
  335508:	58e3      	ldr	r3, [r4, r3]
  33550a:	27ae      	movs	r7, #174
  33550c:	00bf      	lsls	r7, r7, #2
  33550e:	59e0      	ldr	r0, [r4, r7]
  335510:	469a      	mov	sl, r3
  335512:	f7d8 f9ad 	bl	30d870 <_ZN9Character22getAnimationDataBaseIDEv>
  335516:	4681      	mov	r9, r0
  335518:	20c6      	movs	r0, #198
  33551a:	0080      	lsls	r0, r0, #2
  33551c:	1900      	adds	r0, r0, r4
  33551e:	4680      	mov	r8, r0
  335520:	59e0      	ldr	r0, [r4, r7]
  335522:	1c29      	adds	r1, r5, #0
  335524:	4642      	mov	r2, r8
  335526:	302c      	adds	r0, #44
  335528:	f7fa fe2e 	bl	330188 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_>
  33552c:	4642      	mov	r2, r8
  33552e:	9200      	str	r2, [sp, #0]
  335530:	9001      	str	r0, [sp, #4]
  335532:	4649      	mov	r1, r9
  335534:	4650      	mov	r0, sl
  335536:	1c2a      	adds	r2, r5, #0
  335538:	1c33      	adds	r3, r6, #0
  33553a:	f7fe f825 	bl	333588 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i>
  33553e:	2001      	movs	r0, #1
  335540:	b002      	add	sp, #8
  335542:	bc1c      	pop	{r2, r3, r4}
  335544:	4690      	mov	r8, r2
  335546:	4699      	mov	r9, r3
  335548:	46a2      	mov	sl, r4
  33554a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33554c:	23c8      	movs	r3, #200
  33554e:	2202      	movs	r2, #2
  335550:	4252      	negs	r2, r2
  335552:	009b      	lsls	r3, r3, #2
  335554:	50e2      	str	r2, [r4, r3]
  335556:	23b5      	movs	r3, #181
  335558:	009b      	lsls	r3, r3, #2
  33555a:	58e7      	ldr	r7, [r4, r3]
  33555c:	23ae      	movs	r3, #174
  33555e:	009b      	lsls	r3, r3, #2
  335560:	58e0      	ldr	r0, [r4, r3]
  335562:	f7d8 f985 	bl	30d870 <_ZN9Character22getAnimationDataBaseIDEv>
  335566:	2300      	movs	r3, #0
  335568:	1c01      	adds	r1, r0, #0
  33556a:	9300      	str	r3, [sp, #0]
  33556c:	9301      	str	r3, [sp, #4]
  33556e:	1c38      	adds	r0, r7, #0
  335570:	1c2a      	adds	r2, r5, #0
  335572:	1c33      	adds	r3, r6, #0
  335574:	f7fe f808 	bl	333588 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i>
  335578:	2001      	movs	r0, #1
  33557a:	e7e1      	b.n	335540 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x94>
  33557c:	690a      	ldr	r2, [r1, #16]
  33557e:	23c2      	movs	r3, #194
  335580:	009b      	lsls	r3, r3, #2
  335582:	50c2      	str	r2, [r0, r3]
  335584:	23b5      	movs	r3, #181
  335586:	009b      	lsls	r3, r3, #2
  335588:	58c0      	ldr	r0, [r0, r3]
  33558a:	6909      	ldr	r1, [r1, #16]
  33558c:	f7fd fb48 	bl	332c20 <_ZN20AnimatorTreeSelector12setMainScaleEf>
  335590:	2000      	movs	r0, #0
  335592:	e7d5      	b.n	335540 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x94>
