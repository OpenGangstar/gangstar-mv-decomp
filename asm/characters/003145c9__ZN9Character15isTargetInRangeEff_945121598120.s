/* _ZN9Character15isTargetInRangeEff
 * Character::isTargetInRange(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67876
 * Address: 0x003145c9  Size: 0x150
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67876
 * Status: analysis listing
 */

003145c8 <_ZN9Character15isTargetInRangeEff>:
  3145c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3145ca:	4657      	mov	r7, sl
  3145cc:	464e      	mov	r6, r9
  3145ce:	4645      	mov	r5, r8
  3145d0:	b4e0      	push	{r5, r6, r7}
  3145d2:	4b4e      	ldr	r3, [pc, #312]	(31470c <_ZN9Character15isTargetInRangeEff+0x144>)
  3145d4:	468a      	mov	sl, r1
  3145d6:	b08c      	sub	sp, #48
  3145d8:	58c1      	ldr	r1, [r0, r3]
  3145da:	1c04      	adds	r4, r0, #0
  3145dc:	4691      	mov	r9, r2
  3145de:	2900      	cmp	r1, #0
  3145e0:	d040      	beq.n	314664 <_ZN9Character15isTargetInRangeEff+0x9c>
  3145e2:	680b      	ldr	r3, [r1, #0]
  3145e4:	ae06      	add	r6, sp, #24
  3145e6:	1c30      	adds	r0, r6, #0
  3145e8:	6ddb      	ldr	r3, [r3, #92]
  3145ea:	4798      	blx	r3
  3145ec:	6823      	ldr	r3, [r4, #0]
  3145ee:	ad03      	add	r5, sp, #12
  3145f0:	1c28      	adds	r0, r5, #0
  3145f2:	6ddb      	ldr	r3, [r3, #92]
  3145f4:	1c21      	adds	r1, r4, #0
  3145f6:	4798      	blx	r3
  3145f8:	9903      	ldr	r1, [sp, #12]
  3145fa:	9806      	ldr	r0, [sp, #24]
  3145fc:	f76a e952 	blx	27e8a4 <_stack+0x1fe8a4>
  314600:	6869      	ldr	r1, [r5, #4]
  314602:	1c07      	adds	r7, r0, #0
  314604:	6870      	ldr	r0, [r6, #4]
  314606:	f76a e94e 	blx	27e8a4 <_stack+0x1fe8a4>
  31460a:	68a9      	ldr	r1, [r5, #8]
  31460c:	4680      	mov	r8, r0
  31460e:	68b0      	ldr	r0, [r6, #8]
  314610:	f76a e948 	blx	27e8a4 <_stack+0x1fe8a4>
  314614:	ae09      	add	r6, sp, #36
  314616:	4643      	mov	r3, r8
  314618:	1c05      	adds	r5, r0, #0
  31461a:	1c39      	adds	r1, r7, #0
  31461c:	60b0      	str	r0, [r6, #8]
  31461e:	1c38      	adds	r0, r7, #0
  314620:	6073      	str	r3, [r6, #4]
  314622:	9709      	str	r7, [sp, #36]
  314624:	f76a edb2 	blx	27f18c <_stack+0x1ff18c>
  314628:	4641      	mov	r1, r8
  31462a:	1c07      	adds	r7, r0, #0
  31462c:	4640      	mov	r0, r8
  31462e:	f76a edae 	blx	27f18c <_stack+0x1ff18c>
  314632:	1c01      	adds	r1, r0, #0
  314634:	1c38      	adds	r0, r7, #0
  314636:	f76a ecd2 	blx	27efdc <_stack+0x1fefdc>
  31463a:	1c29      	adds	r1, r5, #0
  31463c:	1c07      	adds	r7, r0, #0
  31463e:	1c28      	adds	r0, r5, #0
  314640:	f76a eda4 	blx	27f18c <_stack+0x1ff18c>
  314644:	1c01      	adds	r1, r0, #0
  314646:	1c38      	adds	r0, r7, #0
  314648:	f76a ecc8 	blx	27efdc <_stack+0x1fefdc>
  31464c:	f76a eb46 	blx	27ecdc <_stack+0x1fecdc>
  314650:	f76a e86e 	blx	27e730 <_stack+0x1fe730>
  314654:	f76a eaa6 	blx	27eba4 <_stack+0x1feba4>
  314658:	1c01      	adds	r1, r0, #0
  31465a:	4650      	mov	r0, sl
  31465c:	f76a e98e 	blx	27e97c <_stack+0x1fe97c>
  314660:	2800      	cmp	r0, #0
  314662:	d106      	bne.n	314672 <_ZN9Character15isTargetInRangeEff+0xaa>
  314664:	2000      	movs	r0, #0
  314666:	b00c      	add	sp, #48
  314668:	bc1c      	pop	{r2, r3, r4}
  31466a:	4690      	mov	r8, r2
  31466c:	4699      	mov	r9, r3
  31466e:	46a2      	mov	sl, r4
  314670:	bdf0      	pop	{r4, r5, r6, r7, pc}
  314672:	1c30      	adds	r0, r6, #0
  314674:	f77b fc00 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  314678:	6823      	ldr	r3, [r4, #0]
  31467a:	1c21      	adds	r1, r4, #0
  31467c:	4668      	mov	r0, sp
  31467e:	6e9b      	ldr	r3, [r3, #104]
  314680:	4798      	blx	r3
  314682:	68b4      	ldr	r4, [r6, #8]
  314684:	466d      	mov	r5, sp
  314686:	9900      	ldr	r1, [sp, #0]
  314688:	60ac      	str	r4, [r5, #8]
  31468a:	9809      	ldr	r0, [sp, #36]
  31468c:	f76a ed7e 	blx	27f18c <_stack+0x1ff18c>
  314690:	6869      	ldr	r1, [r5, #4]
  314692:	1c07      	adds	r7, r0, #0
  314694:	6870      	ldr	r0, [r6, #4]
  314696:	f76a ed7a 	blx	27f18c <_stack+0x1ff18c>
  31469a:	1c01      	adds	r1, r0, #0
  31469c:	1c38      	adds	r0, r7, #0
  31469e:	f76a ec9e 	blx	27efdc <_stack+0x1fefdc>
  3146a2:	1c21      	adds	r1, r4, #0
  3146a4:	1c05      	adds	r5, r0, #0
  3146a6:	1c20      	adds	r0, r4, #0
  3146a8:	f76a ed70 	blx	27f18c <_stack+0x1ff18c>
  3146ac:	1c01      	adds	r1, r0, #0
  3146ae:	1c28      	adds	r0, r5, #0
  3146b0:	f76a ec94 	blx	27efdc <_stack+0x1fefdc>
  3146b4:	4916      	ldr	r1, [pc, #88]	(314710 <_ZN9Character15isTargetInRangeEff+0x148>)
  3146b6:	1c04      	adds	r4, r0, #0
  3146b8:	f76a ea92 	blx	27ebe0 <_stack+0x1febe0>
  3146bc:	2800      	cmp	r0, #0
  3146be:	d01a      	beq.n	3146f6 <_ZN9Character15isTargetInRangeEff+0x12e>
  3146c0:	4c13      	ldr	r4, [pc, #76]	(314710 <_ZN9Character15isTargetInRangeEff+0x148>)
  3146c2:	1c20      	adds	r0, r4, #0
  3146c4:	f76a e906 	blx	27e8d4 <_stack+0x1fe8d4>
  3146c8:	4912      	ldr	r1, [pc, #72]	(314714 <_ZN9Character15isTargetInRangeEff+0x14c>)
  3146ca:	f76a ed60 	blx	27f18c <_stack+0x1ff18c>
  3146ce:	4649      	mov	r1, r9
  3146d0:	1c04      	adds	r4, r0, #0
  3146d2:	f76a ea86 	blx	27ebe0 <_stack+0x1febe0>
  3146d6:	2800      	cmp	r0, #0
  3146d8:	d0c4      	beq.n	314664 <_ZN9Character15isTargetInRangeEff+0x9c>
  3146da:	2380      	movs	r3, #128
  3146dc:	061b      	lsls	r3, r3, #24
  3146de:	1c18      	adds	r0, r3, #0
  3146e0:	4448      	add	r0, r9
  3146e2:	1c21      	adds	r1, r4, #0
  3146e4:	2500      	movs	r5, #0
  3146e6:	f76a ea7c 	blx	27ebe0 <_stack+0x1febe0>
  3146ea:	2800      	cmp	r0, #0
  3146ec:	d000      	beq.n	3146f0 <_ZN9Character15isTargetInRangeEff+0x128>
  3146ee:	2501      	movs	r5, #1
  3146f0:	062d      	lsls	r5, r5, #24
  3146f2:	0e28      	lsrs	r0, r5, #24
  3146f4:	e7b7      	b.n	314666 <_ZN9Character15isTargetInRangeEff+0x9e>
  3146f6:	21fe      	movs	r1, #254
  3146f8:	1c20      	adds	r0, r4, #0
  3146fa:	0589      	lsls	r1, r1, #22
  3146fc:	f76a ea70 	blx	27ebe0 <_stack+0x1febe0>
  314700:	2800      	cmp	r0, #0
  314702:	d1de      	bne.n	3146c2 <_ZN9Character15isTargetInRangeEff+0xfa>
  314704:	24fe      	movs	r4, #254
  314706:	05a4      	lsls	r4, r4, #22
  314708:	e7db      	b.n	3146c2 <_ZN9Character15isTargetInRangeEff+0xfa>
  31470a:	46c0      	nop			(mov r8, r8)
  31470c:	0000064c 	.word	0x0000064c
  314710:	bf800000 	.word	0xbf800000
  314714:	42652ee0 	.word	0x42652ee0
