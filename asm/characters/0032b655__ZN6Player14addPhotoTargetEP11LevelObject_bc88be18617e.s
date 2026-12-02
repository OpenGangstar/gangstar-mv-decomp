/* _ZN6Player14addPhotoTargetEP11LevelObject
 * Player::addPhotoTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72244
 * Address: 0x0032b655  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72244
 * Status: analysis listing
 */

0032b654 <_ZN6Player14addPhotoTargetEP11LevelObject>:
  32b654:	b5f0      	push	{r4, r5, r6, r7, lr}
  32b656:	4647      	mov	r7, r8
  32b658:	b480      	push	{r7}
  32b65a:	4a1c      	ldr	r2, [pc, #112]	(32b6cc <_ZN6Player14addPhotoTargetEP11LevelObject+0x78>)
  32b65c:	23fc      	movs	r3, #252
  32b65e:	00db      	lsls	r3, r3, #3
  32b660:	58c5      	ldr	r5, [r0, r3]
  32b662:	5882      	ldr	r2, [r0, r2]
  32b664:	1c04      	adds	r4, r0, #0
  32b666:	1c0e      	adds	r6, r1, #0
  32b668:	4295      	cmp	r5, r2
  32b66a:	d006      	beq.n	32b67a <_ZN6Player14addPhotoTargetEP11LevelObject+0x26>
  32b66c:	6029      	str	r1, [r5, #0]
  32b66e:	58c2      	ldr	r2, [r0, r3]
  32b670:	3204      	adds	r2, #4
  32b672:	50c2      	str	r2, [r0, r3]
  32b674:	bc04      	pop	{r2}
  32b676:	4690      	mov	r8, r2
  32b678:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32b67a:	4b15      	ldr	r3, [pc, #84]	(32b6d0 <_ZN6Player14addPhotoTargetEP11LevelObject+0x7c>)
  32b67c:	2201      	movs	r2, #1
  32b67e:	58c3      	ldr	r3, [r0, r3]
  32b680:	1aeb      	subs	r3, r5, r3
  32b682:	109b      	asrs	r3, r3, #2
  32b684:	2b00      	cmp	r3, #0
  32b686:	d000      	beq.n	32b68a <_ZN6Player14addPhotoTargetEP11LevelObject+0x36>
  32b688:	1c1a      	adds	r2, r3, #0
  32b68a:	18d3      	adds	r3, r2, r3
  32b68c:	009b      	lsls	r3, r3, #2
  32b68e:	1c18      	adds	r0, r3, #0
  32b690:	4698      	mov	r8, r3
  32b692:	f756 f809 	bl	2816a8 <_Z11CustomAllocj>
  32b696:	4b0e      	ldr	r3, [pc, #56]	(32b6d0 <_ZN6Player14addPhotoTargetEP11LevelObject+0x7c>)
  32b698:	1c07      	adds	r7, r0, #0
  32b69a:	58e1      	ldr	r1, [r4, r3]
  32b69c:	1a6d      	subs	r5, r5, r1
  32b69e:	2d00      	cmp	r5, #0
  32b6a0:	d10e      	bne.n	32b6c0 <_ZN6Player14addPhotoTargetEP11LevelObject+0x6c>
  32b6a2:	1c05      	adds	r5, r0, #0
  32b6a4:	c540      	stmia	r5!, {r6}
  32b6a6:	4e0a      	ldr	r6, [pc, #40]	(32b6d0 <_ZN6Player14addPhotoTargetEP11LevelObject+0x7c>)
  32b6a8:	2100      	movs	r1, #0
  32b6aa:	59a0      	ldr	r0, [r4, r6]
  32b6ac:	f755 fe84 	bl	2813b8 <_Z10CustomFreePvi>
  32b6b0:	23fc      	movs	r3, #252
  32b6b2:	00db      	lsls	r3, r3, #3
  32b6b4:	50e5      	str	r5, [r4, r3]
  32b6b6:	4b05      	ldr	r3, [pc, #20]	(32b6cc <_ZN6Player14addPhotoTargetEP11LevelObject+0x78>)
  32b6b8:	51a7      	str	r7, [r4, r6]
  32b6ba:	4447      	add	r7, r8
  32b6bc:	50e7      	str	r7, [r4, r3]
  32b6be:	e7d9      	b.n	32b674 <_ZN6Player14addPhotoTargetEP11LevelObject+0x20>
  32b6c0:	1c2a      	adds	r2, r5, #0
  32b6c2:	f752 ef3a 	blx	27e538 <_stack+0x1fe538>
  32b6c6:	1940      	adds	r0, r0, r5
  32b6c8:	e7eb      	b.n	32b6a2 <_ZN6Player14addPhotoTargetEP11LevelObject+0x4e>
  32b6ca:	46c0      	nop			(mov r8, r8)
  32b6cc:	000007e4 	.word	0x000007e4
  32b6d0:	000007dc 	.word	0x000007dc
