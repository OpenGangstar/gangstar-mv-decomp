/* _ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi
 * CharacterAnimator::setSubAnimation(AnimationManager::Clip const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66477
 * Address: 0x00335365  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66477
 * Status: analysis listing
 */

00335364 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi>:
  335364:	b5f0      	push	{r4, r5, r6, r7, lr}
  335366:	4657      	mov	r7, sl
  335368:	464e      	mov	r6, r9
  33536a:	4645      	mov	r5, r8
  33536c:	b4e0      	push	{r5, r6, r7}
  33536e:	26c8      	movs	r6, #200
  335370:	1c04      	adds	r4, r0, #0
  335372:	00b6      	lsls	r6, r6, #2
  335374:	6888      	ldr	r0, [r1, #8]
  335376:	59a3      	ldr	r3, [r4, r6]
  335378:	b082      	sub	sp, #8
  33537a:	4680      	mov	r8, r0
  33537c:	1c0d      	adds	r5, r1, #0
  33537e:	1c17      	adds	r7, r2, #0
  335380:	4598      	cmp	r8, r3
  335382:	d100      	bne.n	335386 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x22>
  335384:	e086      	b.n	335494 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x130>
  335386:	23c1      	movs	r3, #193
  335388:	009b      	lsls	r3, r3, #2
  33538a:	58e3      	ldr	r3, [r4, r3]
  33538c:	1c01      	adds	r1, r0, #0
  33538e:	17da      	asrs	r2, r3, #31
  335390:	1ad3      	subs	r3, r2, r3
  335392:	17db      	asrs	r3, r3, #31
  335394:	401f      	ands	r7, r3
  335396:	3102      	adds	r1, #2
  335398:	d033      	beq.n	335402 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x9e>
  33539a:	23c0      	movs	r3, #192
  33539c:	009b      	lsls	r3, r3, #2
  33539e:	58e3      	ldr	r3, [r4, r3]
  3353a0:	3301      	adds	r3, #1
  3353a2:	d04a      	beq.n	33543a <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0xd6>
  3353a4:	22c6      	movs	r2, #198
  3353a6:	0092      	lsls	r2, r2, #2
  3353a8:	18a3      	adds	r3, r4, r2
  3353aa:	cd43      	ldmia	r5!, {r0, r1, r6}
  3353ac:	c343      	stmia	r3!, {r0, r1, r6}
  3353ae:	cd45      	ldmia	r5!, {r0, r2, r6}
  3353b0:	c345      	stmia	r3!, {r0, r2, r6}
  3353b2:	cd06      	ldmia	r5!, {r1, r2}
  3353b4:	c306      	stmia	r3!, {r1, r2}
  3353b6:	23b5      	movs	r3, #181
  3353b8:	009b      	lsls	r3, r3, #2
  3353ba:	58e3      	ldr	r3, [r4, r3]
  3353bc:	25ae      	movs	r5, #174
  3353be:	00ad      	lsls	r5, r5, #2
  3353c0:	5960      	ldr	r0, [r4, r5]
  3353c2:	469a      	mov	sl, r3
  3353c4:	f7d8 fa54 	bl	30d870 <_ZN9Character22getAnimationDataBaseIDEv>
  3353c8:	4681      	mov	r9, r0
  3353ca:	20c6      	movs	r0, #198
  3353cc:	0080      	lsls	r0, r0, #2
  3353ce:	1826      	adds	r6, r4, r0
  3353d0:	23be      	movs	r3, #190
  3353d2:	5960      	ldr	r0, [r4, r5]
  3353d4:	009b      	lsls	r3, r3, #2
  3353d6:	191b      	adds	r3, r3, r4
  3353d8:	1c19      	adds	r1, r3, #0
  3353da:	1c32      	adds	r2, r6, #0
  3353dc:	302c      	adds	r0, #44
  3353de:	4698      	mov	r8, r3
  3353e0:	f7fa fed2 	bl	330188 <_ZN16AnimationManager9getFilterERKN4Data12AnimationSetERKNS_4ClipES6_>
  3353e4:	4649      	mov	r1, r9
  3353e6:	9001      	str	r0, [sp, #4]
  3353e8:	4642      	mov	r2, r8
  3353ea:	4650      	mov	r0, sl
  3353ec:	1c3b      	adds	r3, r7, #0
  3353ee:	9600      	str	r6, [sp, #0]
  3353f0:	f7fe f8ca 	bl	333588 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i>
  3353f4:	2001      	movs	r0, #1
  3353f6:	b002      	add	sp, #8
  3353f8:	bc1c      	pop	{r2, r3, r4}
  3353fa:	4690      	mov	r8, r2
  3353fc:	4699      	mov	r9, r3
  3353fe:	46a2      	mov	sl, r4
  335400:	bdf0      	pop	{r4, r5, r6, r7, pc}
  335402:	23c0      	movs	r3, #192
  335404:	009b      	lsls	r3, r3, #2
  335406:	58e3      	ldr	r3, [r4, r3]
  335408:	3301      	adds	r3, #1
  33540a:	d0cb      	beq.n	3353a4 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x40>
  33540c:	23b5      	movs	r3, #181
  33540e:	009b      	lsls	r3, r3, #2
  335410:	58e5      	ldr	r5, [r4, r3]
  335412:	23ae      	movs	r3, #174
  335414:	009b      	lsls	r3, r3, #2
  335416:	58e0      	ldr	r0, [r4, r3]
  335418:	f7d8 fa2a 	bl	30d870 <_ZN9Character22getAnimationDataBaseIDEv>
  33541c:	23be      	movs	r3, #190
  33541e:	009b      	lsls	r3, r3, #2
  335420:	18e2      	adds	r2, r4, r3
  335422:	2300      	movs	r3, #0
  335424:	1c01      	adds	r1, r0, #0
  335426:	9300      	str	r3, [sp, #0]
  335428:	9301      	str	r3, [sp, #4]
  33542a:	1c28      	adds	r0, r5, #0
  33542c:	1c3b      	adds	r3, r7, #0
  33542e:	f7fe f8ab 	bl	333588 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i>
  335432:	4640      	mov	r0, r8
  335434:	51a0      	str	r0, [r4, r6]
  335436:	2001      	movs	r0, #1
  335438:	e7dd      	b.n	3353f6 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x92>
  33543a:	21be      	movs	r1, #190
  33543c:	0089      	lsls	r1, r1, #2
  33543e:	1909      	adds	r1, r1, r4
  335440:	1c0b      	adds	r3, r1, #0
  335442:	1c2a      	adds	r2, r5, #0
  335444:	4688      	mov	r8, r1
  335446:	ca43      	ldmia	r2!, {r0, r1, r6}
  335448:	c343      	stmia	r3!, {r0, r1, r6}
  33544a:	ca43      	ldmia	r2!, {r0, r1, r6}
  33544c:	c343      	stmia	r3!, {r0, r1, r6}
  33544e:	ca41      	ldmia	r2!, {r0, r6}
  335450:	c341      	stmia	r3!, {r0, r6}
  335452:	69a8      	ldr	r0, [r5, #24]
  335454:	f7fa fca6 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  335458:	2800      	cmp	r0, #0
  33545a:	d008      	beq.n	33546e <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x10a>
  33545c:	21c6      	movs	r1, #198
  33545e:	0089      	lsls	r1, r1, #2
  335460:	1863      	adds	r3, r4, r1
  335462:	cd45      	ldmia	r5!, {r0, r2, r6}
  335464:	c345      	stmia	r3!, {r0, r2, r6}
  335466:	cd46      	ldmia	r5!, {r1, r2, r6}
  335468:	c346      	stmia	r3!, {r1, r2, r6}
  33546a:	cd03      	ldmia	r5!, {r0, r1}
  33546c:	c303      	stmia	r3!, {r0, r1}
  33546e:	23b5      	movs	r3, #181
  335470:	009b      	lsls	r3, r3, #2
  335472:	58e5      	ldr	r5, [r4, r3]
  335474:	23ae      	movs	r3, #174
  335476:	009b      	lsls	r3, r3, #2
  335478:	58e0      	ldr	r0, [r4, r3]
  33547a:	f7d8 f9f9 	bl	30d870 <_ZN9Character22getAnimationDataBaseIDEv>
  33547e:	2300      	movs	r3, #0
  335480:	1c01      	adds	r1, r0, #0
  335482:	9300      	str	r3, [sp, #0]
  335484:	9301      	str	r3, [sp, #4]
  335486:	1c28      	adds	r0, r5, #0
  335488:	4642      	mov	r2, r8
  33548a:	1c3b      	adds	r3, r7, #0
  33548c:	f7fe f87c 	bl	333588 <_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i>
  335490:	2001      	movs	r0, #1
  335492:	e7b0      	b.n	3353f6 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x92>
  335494:	690a      	ldr	r2, [r1, #16]
  335496:	23ca      	movs	r3, #202
  335498:	009b      	lsls	r3, r3, #2
  33549a:	50e2      	str	r2, [r4, r3]
  33549c:	23b5      	movs	r3, #181
  33549e:	009b      	lsls	r3, r3, #2
  3354a0:	58e0      	ldr	r0, [r4, r3]
  3354a2:	6909      	ldr	r1, [r1, #16]
  3354a4:	f7fd fbca 	bl	332c3c <_ZN20AnimatorTreeSelector11setSubScaleEf>
  3354a8:	2000      	movs	r0, #0
  3354aa:	e7a4      	b.n	3353f6 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x92>
