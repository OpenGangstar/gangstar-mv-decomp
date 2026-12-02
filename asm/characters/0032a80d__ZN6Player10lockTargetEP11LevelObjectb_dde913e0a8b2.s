/* _ZN6Player10lockTargetEP11LevelObjectb
 * Player::lockTarget(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71534
 * Address: 0x0032a80d  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71534
 * Status: analysis listing
 */

0032a80c <_ZN6Player10lockTargetEP11LevelObjectb>:
  32a80c:	b570      	push	{r4, r5, r6, lr}
  32a80e:	1c04      	adds	r4, r0, #0
  32a810:	1c0d      	adds	r5, r1, #0
  32a812:	2a00      	cmp	r2, #0
  32a814:	d120      	bne.n	32a858 <_ZN6Player10lockTargetEP11LevelObjectb+0x4c>
  32a816:	23d1      	movs	r3, #209
  32a818:	00db      	lsls	r3, r3, #3
  32a81a:	58c3      	ldr	r3, [r0, r3]
  32a81c:	2b00      	cmp	r3, #0
  32a81e:	d00f      	beq.n	32a840 <_ZN6Player10lockTargetEP11LevelObjectb+0x34>
  32a820:	f757 fdf2 	bl	282408 <_ZN11Application11GetInstanceEv>
  32a824:	4b17      	ldr	r3, [pc, #92]	(32a884 <_ZN6Player10lockTargetEP11LevelObjectb+0x78>)
  32a826:	58c3      	ldr	r3, [r0, r3]
  32a828:	6a18      	ldr	r0, [r3, #32]
  32a82a:	6803      	ldr	r3, [r0, #0]
  32a82c:	691b      	ldr	r3, [r3, #16]
  32a82e:	4798      	blx	r3
  32a830:	23d3      	movs	r3, #211
  32a832:	00db      	lsls	r3, r3, #3
  32a834:	58e3      	ldr	r3, [r4, r3]
  32a836:	33f5      	adds	r3, #245
  32a838:	33ff      	adds	r3, #255
  32a83a:	4298      	cmp	r0, r3
  32a83c:	d210      	bcs.n	32a860 <_ZN6Player10lockTargetEP11LevelObjectb+0x54>
  32a83e:	bd70      	pop	{r4, r5, r6, pc}
  32a840:	6802      	ldr	r2, [r0, #0]
  32a842:	2388      	movs	r3, #136
  32a844:	58d3      	ldr	r3, [r2, r3]
  32a846:	4798      	blx	r3
  32a848:	2800      	cmp	r0, #0
  32a84a:	d1e9      	bne.n	32a820 <_ZN6Player10lockTargetEP11LevelObjectb+0x14>
  32a84c:	1d20      	adds	r0, r4, #4
  32a84e:	f7e1 fc69 	bl	30c124 <_ZNK9Character14wantToMeleeHitEv>
  32a852:	2800      	cmp	r0, #0
  32a854:	d0f3      	beq.n	32a83e <_ZN6Player10lockTargetEP11LevelObjectb+0x32>
  32a856:	e7e3      	b.n	32a820 <_ZN6Player10lockTargetEP11LevelObjectb+0x14>
  32a858:	2201      	movs	r2, #1
  32a85a:	f7ff f8e9 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  32a85e:	e7ee      	b.n	32a83e <_ZN6Player10lockTargetEP11LevelObjectb+0x32>
  32a860:	4b09      	ldr	r3, [pc, #36]	(32a888 <_ZN6Player10lockTargetEP11LevelObjectb+0x7c>)
  32a862:	2201      	movs	r2, #1
  32a864:	1d20      	adds	r0, r4, #4
  32a866:	54e2      	strb	r2, [r4, r3]
  32a868:	23ca      	movs	r3, #202
  32a86a:	00db      	lsls	r3, r3, #3
  32a86c:	50e5      	str	r5, [r4, r3]
  32a86e:	f7e1 fdff 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32a872:	2800      	cmp	r0, #0
  32a874:	d0e3      	beq.n	32a83e <_ZN6Player10lockTargetEP11LevelObjectb+0x32>
  32a876:	f7f8 fec5 	bl	323604 <_ZN4Lock11getInstanceEv>
  32a87a:	1c29      	adds	r1, r5, #0
  32a87c:	f7f8 fc5e 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  32a880:	e7dd      	b.n	32a83e <_ZN6Player10lockTargetEP11LevelObjectb+0x32>
  32a882:	46c0      	nop			(mov r8, r8)
  32a884:	000179bc 	.word	0x000179bc
  32a888:	00000679 	.word	0x00000679
