/* _ZN9Character9takeCoverEv
 * Character::takeCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56666
 * Address: 0x0030f611  Size: 0x198
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56666
 * Status: analysis listing
 */

0030f610 <_ZN9Character9takeCoverEv>:
  30f610:	b5f0      	push	{r4, r5, r6, r7, lr}
  30f612:	4b5c      	ldr	r3, [pc, #368]	(30f784 <_ZN9Character9takeCoverEv+0x174>)
  30f614:	b085      	sub	sp, #20
  30f616:	1c04      	adds	r4, r0, #0
  30f618:	5cc3      	ldrb	r3, [r0, r3]
  30f61a:	2b00      	cmp	r3, #0
  30f61c:	d001      	beq.n	30f622 <_ZN9Character9takeCoverEv+0x12>
  30f61e:	b005      	add	sp, #20
  30f620:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30f622:	6802      	ldr	r2, [r0, #0]
  30f624:	23ba      	movs	r3, #186
  30f626:	005b      	lsls	r3, r3, #1
  30f628:	58d3      	ldr	r3, [r2, r3]
  30f62a:	4798      	blx	r3
  30f62c:	2800      	cmp	r0, #0
  30f62e:	d1f6      	bne.n	30f61e <_ZN9Character9takeCoverEv+0xe>
  30f630:	4a55      	ldr	r2, [pc, #340]	(30f788 <_ZN9Character9takeCoverEv+0x178>)
  30f632:	58a3      	ldr	r3, [r4, r2]
  30f634:	2b02      	cmp	r3, #2
  30f636:	d02e      	beq.n	30f696 <_ZN9Character9takeCoverEv+0x86>
  30f638:	4b54      	ldr	r3, [pc, #336]	(30f78c <_ZN9Character9takeCoverEv+0x17c>)
  30f63a:	2501      	movs	r5, #1
  30f63c:	54e0      	strb	r0, [r4, r3]
  30f63e:	3301      	adds	r3, #1
  30f640:	54e0      	strb	r0, [r4, r3]
  30f642:	238b      	movs	r3, #139
  30f644:	00db      	lsls	r3, r3, #3
  30f646:	54e0      	strb	r0, [r4, r3]
  30f648:	4b51      	ldr	r3, [pc, #324]	(30f790 <_ZN9Character9takeCoverEv+0x180>)
  30f64a:	54e0      	strb	r0, [r4, r3]
  30f64c:	2302      	movs	r3, #2
  30f64e:	50a3      	str	r3, [r4, r2]
  30f650:	23f5      	movs	r3, #245
  30f652:	009b      	lsls	r3, r3, #2
  30f654:	54e5      	strb	r5, [r4, r3]
  30f656:	2201      	movs	r2, #1
  30f658:	23f8      	movs	r3, #248
  30f65a:	4252      	negs	r2, r2
  30f65c:	009b      	lsls	r3, r3, #2
  30f65e:	50e2      	str	r2, [r4, r3]
  30f660:	4b4c      	ldr	r3, [pc, #304]	(30f794 <_ZN9Character9takeCoverEv+0x184>)
  30f662:	54e5      	strb	r5, [r4, r3]
  30f664:	f78f fdf2 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f668:	6822      	ldr	r2, [r4, #0]
  30f66a:	239e      	movs	r3, #158
  30f66c:	005b      	lsls	r3, r3, #1
  30f66e:	58d3      	ldr	r3, [r2, r3]
  30f670:	1c06      	adds	r6, r0, #0
  30f672:	1c20      	adds	r0, r4, #0
  30f674:	4798      	blx	r3
  30f676:	1c21      	adds	r1, r4, #0
  30f678:	1c02      	adds	r2, r0, #0
  30f67a:	1c30      	adds	r0, r6, #0
  30f67c:	f020 fc2e 	bl	32fedc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  30f680:	2201      	movs	r2, #1
  30f682:	1c20      	adds	r0, r4, #0
  30f684:	2100      	movs	r1, #0
  30f686:	f7ff fbf3 	bl	30ee70 <_ZN9Character16setMoveAnimationEfb>
  30f68a:	4b43      	ldr	r3, [pc, #268]	(30f798 <_ZN9Character9takeCoverEv+0x188>)
  30f68c:	58e3      	ldr	r3, [r4, r3]
  30f68e:	68da      	ldr	r2, [r3, #12]
  30f690:	2390      	movs	r3, #144
  30f692:	58d3      	ldr	r3, [r2, r3]
  30f694:	751d      	strb	r5, [r3, #20]
  30f696:	1c20      	adds	r0, r4, #0
  30f698:	f7fe f992 	bl	30d9c0 <_ZNK9Character13isBehindCoverEv>
  30f69c:	2800      	cmp	r0, #0
  30f69e:	d1be      	bne.n	30f61e <_ZN9Character9takeCoverEv+0xe>
  30f6a0:	1c20      	adds	r0, r4, #0
  30f6a2:	f7fe f97d 	bl	30d9a0 <_ZNK9Character18isGoingBehindCoverEv>
  30f6a6:	1e06      	subs	r6, r0, #0
  30f6a8:	d1b9      	bne.n	30f61e <_ZN9Character9takeCoverEv+0xe>
  30f6aa:	4b3c      	ldr	r3, [pc, #240]	(30f79c <_ZN9Character9takeCoverEv+0x18c>)
  30f6ac:	2701      	movs	r7, #1
  30f6ae:	54e7      	strb	r7, [r4, r3]
  30f6b0:	4b3b      	ldr	r3, [pc, #236]	(30f7a0 <_ZN9Character9takeCoverEv+0x190>)
  30f6b2:	54e7      	strb	r7, [r4, r3]
  30f6b4:	4b3b      	ldr	r3, [pc, #236]	(30f7a4 <_ZN9Character9takeCoverEv+0x194>)
  30f6b6:	5ce5      	ldrb	r5, [r4, r3]
  30f6b8:	2d00      	cmp	r5, #0
  30f6ba:	d025      	beq.n	30f708 <_ZN9Character9takeCoverEv+0xf8>
  30f6bc:	1c25      	adds	r5, r4, #0
  30f6be:	352c      	adds	r5, #44
  30f6c0:	1c28      	adds	r0, r5, #0
  30f6c2:	217f      	movs	r1, #127
  30f6c4:	2201      	movs	r2, #1
  30f6c6:	f025 ffbf 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  30f6ca:	2800      	cmp	r0, #0
  30f6cc:	d144      	bne.n	30f758 <_ZN9Character9takeCoverEv+0x148>
  30f6ce:	23de      	movs	r3, #222
  30f6d0:	00db      	lsls	r3, r3, #3
  30f6d2:	5ce3      	ldrb	r3, [r4, r3]
  30f6d4:	2b00      	cmp	r3, #0
  30f6d6:	d1a2      	bne.n	30f61e <_ZN9Character9takeCoverEv+0xe>
  30f6d8:	6821      	ldr	r1, [r4, #0]
  30f6da:	2006      	movs	r0, #6
  30f6dc:	22c4      	movs	r2, #196
  30f6de:	257d      	movs	r5, #125
  30f6e0:	0052      	lsls	r2, r2, #1
  30f6e2:	9000      	str	r0, [sp, #0]
  30f6e4:	9501      	str	r5, [sp, #4]
  30f6e6:	9302      	str	r3, [sp, #8]
  30f6e8:	588e      	ldr	r6, [r1, r2]
  30f6ea:	22fe      	movs	r2, #254
  30f6ec:	1c20      	adds	r0, r4, #0
  30f6ee:	2180      	movs	r1, #128
  30f6f0:	0592      	lsls	r2, r2, #22
  30f6f2:	47b0      	blx	r6
  30f6f4:	22fe      	movs	r2, #254
  30f6f6:	1c20      	adds	r0, r4, #0
  30f6f8:	2154      	movs	r1, #84
  30f6fa:	0592      	lsls	r2, r2, #22
  30f6fc:	2301      	movs	r3, #1
  30f6fe:	9700      	str	r7, [sp, #0]
  30f700:	9501      	str	r5, [sp, #4]
  30f702:	f7ff fe97 	bl	30f434 <_ZN9Character17setNextAnimation2Eifbii>
  30f706:	e78a      	b.n	30f61e <_ZN9Character9takeCoverEv+0xe>
  30f708:	1c26      	adds	r6, r4, #0
  30f70a:	362c      	adds	r6, #44
  30f70c:	1c30      	adds	r0, r6, #0
  30f70e:	217f      	movs	r1, #127
  30f710:	2201      	movs	r2, #1
  30f712:	f025 ff99 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  30f716:	2800      	cmp	r0, #0
  30f718:	d00e      	beq.n	30f738 <_ZN9Character9takeCoverEv+0x128>
  30f71a:	1c30      	adds	r0, r6, #0
  30f71c:	f025 fa54 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  30f720:	2800      	cmp	r0, #0
  30f722:	d100      	bne.n	30f726 <_ZN9Character9takeCoverEv+0x116>
  30f724:	e77b      	b.n	30f61e <_ZN9Character9takeCoverEv+0xe>
  30f726:	2106      	movs	r1, #6
  30f728:	23c4      	movs	r3, #196
  30f72a:	9100      	str	r1, [sp, #0]
  30f72c:	217d      	movs	r1, #125
  30f72e:	6822      	ldr	r2, [r4, #0]
  30f730:	005b      	lsls	r3, r3, #1
  30f732:	9101      	str	r1, [sp, #4]
  30f734:	9502      	str	r5, [sp, #8]
  30f736:	e007      	b.n	30f748 <_ZN9Character9takeCoverEv+0x138>
  30f738:	2106      	movs	r1, #6
  30f73a:	6822      	ldr	r2, [r4, #0]
  30f73c:	23c4      	movs	r3, #196
  30f73e:	9100      	str	r1, [sp, #0]
  30f740:	217d      	movs	r1, #125
  30f742:	005b      	lsls	r3, r3, #1
  30f744:	9101      	str	r1, [sp, #4]
  30f746:	9002      	str	r0, [sp, #8]
  30f748:	58d5      	ldr	r5, [r2, r3]
  30f74a:	22fe      	movs	r2, #254
  30f74c:	1c20      	adds	r0, r4, #0
  30f74e:	2156      	movs	r1, #86
  30f750:	0592      	lsls	r2, r2, #22
  30f752:	2300      	movs	r3, #0
  30f754:	47a8      	blx	r5
  30f756:	e762      	b.n	30f61e <_ZN9Character9takeCoverEv+0xe>
  30f758:	1c28      	adds	r0, r5, #0
  30f75a:	f025 fa35 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  30f75e:	2800      	cmp	r0, #0
  30f760:	d100      	bne.n	30f764 <_ZN9Character9takeCoverEv+0x154>
  30f762:	e75c      	b.n	30f61e <_ZN9Character9takeCoverEv+0xe>
  30f764:	6822      	ldr	r2, [r4, #0]
  30f766:	2106      	movs	r1, #6
  30f768:	23c4      	movs	r3, #196
  30f76a:	257d      	movs	r5, #125
  30f76c:	005b      	lsls	r3, r3, #1
  30f76e:	9100      	str	r1, [sp, #0]
  30f770:	9501      	str	r5, [sp, #4]
  30f772:	9602      	str	r6, [sp, #8]
  30f774:	58d6      	ldr	r6, [r2, r3]
  30f776:	22fe      	movs	r2, #254
  30f778:	1c20      	adds	r0, r4, #0
  30f77a:	2180      	movs	r1, #128
  30f77c:	0592      	lsls	r2, r2, #22
  30f77e:	2300      	movs	r3, #0
  30f780:	e7b7      	b.n	30f6f2 <_ZN9Character9takeCoverEv+0xe2>
  30f782:	46c0      	nop			(mov r8, r8)
  30f784:	000006ab 	.word	0x000006ab
  30f788:	00000484 	.word	0x00000484
  30f78c:	00000456 	.word	0x00000456
  30f790:	00000459 	.word	0x00000459
  30f794:	000003d7 	.word	0x000003d7
  30f798:	0000042c 	.word	0x0000042c
  30f79c:	000003d5 	.word	0x000003d5
  30f7a0:	000006ad 	.word	0x000006ad
  30f7a4:	000003d6 	.word	0x000003d6
