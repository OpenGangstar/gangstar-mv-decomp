/* _ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE
 * Character::setAnimation2(int, float, bool, int, int, bool (*)(Character*, AnimationManager::Clip))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47948
 * Address: 0x0030f829  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47948
 * Status: analysis listing
 */

0030f828 <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE>:
  30f828:	b5f0      	push	{r4, r5, r6, r7, lr}
  30f82a:	4647      	mov	r7, r8
  30f82c:	b480      	push	{r7}
  30f82e:	1c17      	adds	r7, r2, #0
  30f830:	4a3b      	ldr	r2, [pc, #236]	(30f920 <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0xf8>)
  30f832:	1c0d      	adds	r5, r1, #0
  30f834:	b084      	sub	sp, #16
  30f836:	5c81      	ldrb	r1, [r0, r2]
  30f838:	1c04      	adds	r4, r0, #0
  30f83a:	2900      	cmp	r1, #0
  30f83c:	d005      	beq.n	30f84a <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x22>
  30f83e:	21cc      	movs	r1, #204
  30f840:	0089      	lsls	r1, r1, #2
  30f842:	207d      	movs	r0, #125
  30f844:	5060      	str	r0, [r4, r1]
  30f846:	2100      	movs	r1, #0
  30f848:	54a1      	strb	r1, [r4, r2]
  30f84a:	22c6      	movs	r2, #198
  30f84c:	0092      	lsls	r2, r2, #2
  30f84e:	50a5      	str	r5, [r4, r2]
  30f850:	2d00      	cmp	r5, #0
  30f852:	db46      	blt.n	30f8e2 <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0xba>
  30f854:	f78f fcfa 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f858:	222c      	movs	r2, #44
  30f85a:	1912      	adds	r2, r2, r4
  30f85c:	1c11      	adds	r1, r2, #0
  30f85e:	4690      	mov	r8, r2
  30f860:	1c2a      	adds	r2, r5, #0
  30f862:	f020 facd 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30f866:	25c7      	movs	r5, #199
  30f868:	00ad      	lsls	r5, r5, #2
  30f86a:	5160      	str	r0, [r4, r5]
  30f86c:	f020 fa74 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  30f870:	1c06      	adds	r6, r0, #0
  30f872:	f7f9 fa89 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  30f876:	f7f7 fa6f 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  30f87a:	2800      	cmp	r0, #0
  30f87c:	d012      	beq.n	30f8a4 <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x7c>
  30f87e:	6935      	ldr	r5, [r6, #16]
  30f880:	6871      	ldr	r1, [r6, #4]
  30f882:	7b33      	ldrb	r3, [r6, #12]
  30f884:	9500      	str	r5, [sp, #0]
  30f886:	9d0b      	ldr	r5, [sp, #44]
  30f888:	6820      	ldr	r0, [r4, #0]
  30f88a:	22c2      	movs	r2, #194
  30f88c:	9501      	str	r5, [sp, #4]
  30f88e:	9d0c      	ldr	r5, [sp, #48]
  30f890:	0052      	lsls	r2, r2, #1
  30f892:	9502      	str	r5, [sp, #8]
  30f894:	5885      	ldr	r5, [r0, r2]
  30f896:	1c20      	adds	r0, r4, #0
  30f898:	1c3a      	adds	r2, r7, #0
  30f89a:	47a8      	blx	r5
  30f89c:	b004      	add	sp, #16
  30f89e:	bc04      	pop	{r2}
  30f8a0:	4690      	mov	r8, r2
  30f8a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30f8a4:	5960      	ldr	r0, [r4, r5]
  30f8a6:	f020 fa7d 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  30f8aa:	2800      	cmp	r0, #0
  30f8ac:	d004      	beq.n	30f8b8 <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x90>
  30f8ae:	4640      	mov	r0, r8
  30f8b0:	f025 f990 	bl	334bd4 <_ZNK17CharacterAnimator19isSubAnimationEndedEv>
  30f8b4:	2800      	cmp	r0, #0
  30f8b6:	d023      	beq.n	30f900 <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0xd8>
  30f8b8:	23c7      	movs	r3, #199
  30f8ba:	009b      	lsls	r3, r3, #2
  30f8bc:	58e0      	ldr	r0, [r4, r3]
  30f8be:	f020 fa71 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  30f8c2:	2800      	cmp	r0, #0
  30f8c4:	d1db      	bne.n	30f87e <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x56>
  30f8c6:	4640      	mov	r0, r8
  30f8c8:	f025 f97e 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  30f8cc:	2800      	cmp	r0, #0
  30f8ce:	d1d6      	bne.n	30f87e <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x56>
  30f8d0:	23ce      	movs	r3, #206
  30f8d2:	009b      	lsls	r3, r3, #2
  30f8d4:	58e0      	ldr	r0, [r4, r3]
  30f8d6:	f020 fb69 	bl	32ffac <_ZN16AnimationManager16canBeInterruptedEi>
  30f8da:	2800      	cmp	r0, #0
  30f8dc:	d1cf      	bne.n	30f87e <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x56>
  30f8de:	2000      	movs	r0, #0
  30f8e0:	e7dc      	b.n	30f89c <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x74>
  30f8e2:	980a      	ldr	r0, [sp, #40]
  30f8e4:	6821      	ldr	r1, [r4, #0]
  30f8e6:	22c2      	movs	r2, #194
  30f8e8:	9000      	str	r0, [sp, #0]
  30f8ea:	980b      	ldr	r0, [sp, #44]
  30f8ec:	0052      	lsls	r2, r2, #1
  30f8ee:	9001      	str	r0, [sp, #4]
  30f8f0:	980c      	ldr	r0, [sp, #48]
  30f8f2:	9002      	str	r0, [sp, #8]
  30f8f4:	588e      	ldr	r6, [r1, r2]
  30f8f6:	1c20      	adds	r0, r4, #0
  30f8f8:	1c29      	adds	r1, r5, #0
  30f8fa:	1c3a      	adds	r2, r7, #0
  30f8fc:	47b0      	blx	r6
  30f8fe:	e7cd      	b.n	30f89c <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x74>
  30f900:	23cf      	movs	r3, #207
  30f902:	009b      	lsls	r3, r3, #2
  30f904:	58e0      	ldr	r0, [r4, r3]
  30f906:	f020 fa5d 	bl	32fdc4 <_ZN16AnimationManager15isFullAnimationEi>
  30f90a:	2800      	cmp	r0, #0
  30f90c:	d1e7      	bne.n	30f8de <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0xb6>
  30f90e:	23d6      	movs	r3, #214
  30f910:	009b      	lsls	r3, r3, #2
  30f912:	58e0      	ldr	r0, [r4, r3]
  30f914:	f020 fb4a 	bl	32ffac <_ZN16AnimationManager16canBeInterruptedEi>
  30f918:	2800      	cmp	r0, #0
  30f91a:	d1cd      	bne.n	30f8b8 <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x90>
  30f91c:	2000      	movs	r0, #0
  30f91e:	e7bd      	b.n	30f89c <_ZN9Character13setAnimation2EifbiiPFbPS_N16AnimationManager4ClipEE+0x74>
  30f920:	000003a9 	.word	0x000003a9
