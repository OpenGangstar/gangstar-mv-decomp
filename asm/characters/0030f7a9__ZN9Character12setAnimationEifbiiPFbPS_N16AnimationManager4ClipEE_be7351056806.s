/* _ZN9Character12setAnimationEifbiiPFbPS_N16AnimationManager4ClipEE
 * Character::setAnimation(int, float, bool, int, int, bool (*)(Character*, AnimationManager::Clip))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53512
 * Address: 0x0030f7a9  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53512
 * Status: analysis listing
 */

0030f7a8 <_ZN9Character12setAnimationEifbiiPFbPS_N16AnimationManager4ClipEE>:
  30f7a8:	b570      	push	{r4, r5, r6, lr}
  30f7aa:	1c04      	adds	r4, r0, #0
  30f7ac:	20c3      	movs	r0, #195
  30f7ae:	0080      	lsls	r0, r0, #2
  30f7b0:	5021      	str	r1, [r4, r0]
  30f7b2:	20c5      	movs	r0, #197
  30f7b4:	0080      	lsls	r0, r0, #2
  30f7b6:	5022      	str	r2, [r4, r0]
  30f7b8:	22c1      	movs	r2, #193
  30f7ba:	0092      	lsls	r2, r2, #2
  30f7bc:	54a3      	strb	r3, [r4, r2]
  30f7be:	9a04      	ldr	r2, [sp, #16]
  30f7c0:	23c2      	movs	r3, #194
  30f7c2:	009b      	lsls	r3, r3, #2
  30f7c4:	50e2      	str	r2, [r4, r3]
  30f7c6:	4a17      	ldr	r2, [pc, #92]	(30f824 <_ZN9Character12setAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x7c>)
  30f7c8:	2300      	movs	r3, #0
  30f7ca:	9d05      	ldr	r5, [sp, #20]
  30f7cc:	54a3      	strb	r3, [r4, r2]
  30f7ce:	3201      	adds	r2, #1
  30f7d0:	54a3      	strb	r3, [r4, r2]
  30f7d2:	23c4      	movs	r3, #196
  30f7d4:	009b      	lsls	r3, r3, #2
  30f7d6:	9a06      	ldr	r2, [sp, #24]
  30f7d8:	50e5      	str	r5, [r4, r3]
  30f7da:	23c8      	movs	r3, #200
  30f7dc:	009b      	lsls	r3, r3, #2
  30f7de:	50e2      	str	r2, [r4, r3]
  30f7e0:	2900      	cmp	r1, #0
  30f7e2:	db1b      	blt.n	30f81c <_ZN9Character12setAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x74>
  30f7e4:	23c7      	movs	r3, #199
  30f7e6:	009b      	lsls	r3, r3, #2
  30f7e8:	58e1      	ldr	r1, [r4, r3]
  30f7ea:	1c08      	adds	r0, r1, #0
  30f7ec:	f020 fada 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  30f7f0:	2800      	cmp	r0, #0
  30f7f2:	d10d      	bne.n	30f810 <_ZN9Character12setAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x68>
  30f7f4:	23db      	movs	r3, #219
  30f7f6:	2201      	movs	r2, #1
  30f7f8:	009b      	lsls	r3, r3, #2
  30f7fa:	4252      	negs	r2, r2
  30f7fc:	50e2      	str	r2, [r4, r3]
  30f7fe:	23c1      	movs	r3, #193
  30f800:	009b      	lsls	r3, r3, #2
  30f802:	1c20      	adds	r0, r4, #0
  30f804:	1c2a      	adds	r2, r5, #0
  30f806:	18e1      	adds	r1, r4, r3
  30f808:	302c      	adds	r0, #44
  30f80a:	f025 fec3 	bl	335594 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi>
  30f80e:	bd70      	pop	{r4, r5, r6, pc}
  30f810:	23e3      	movs	r3, #227
  30f812:	2201      	movs	r2, #1
  30f814:	009b      	lsls	r3, r3, #2
  30f816:	4252      	negs	r2, r2
  30f818:	50e2      	str	r2, [r4, r3]
  30f81a:	e7f0      	b.n	30f7fe <_ZN9Character12setAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x56>
  30f81c:	23c7      	movs	r3, #199
  30f81e:	009b      	lsls	r3, r3, #2
  30f820:	50e1      	str	r1, [r4, r3]
  30f822:	e7e2      	b.n	30f7ea <_ZN9Character12setAnimationEifbiiPFbPS_N16AnimationManager4ClipEE+0x42>
  30f824:	00000305 	.word	0x00000305
