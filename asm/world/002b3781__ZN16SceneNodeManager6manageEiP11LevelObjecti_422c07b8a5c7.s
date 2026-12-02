/* _ZN16SceneNodeManager6manageEiP11LevelObjecti
 * SceneNodeManager::manage(int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51076
 * Address: 0x002b3781  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51076
 * Status: analysis listing
 */

002b3780 <_ZN16SceneNodeManager6manageEiP11LevelObjecti>:
  2b3780:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b3782:	465f      	mov	r7, fp
  2b3784:	4656      	mov	r6, sl
  2b3786:	464d      	mov	r5, r9
  2b3788:	4644      	mov	r4, r8
  2b378a:	b4f0      	push	{r4, r5, r6, r7}
  2b378c:	b083      	sub	sp, #12
  2b378e:	4688      	mov	r8, r1
  2b3790:	4691      	mov	r9, r2
  2b3792:	469b      	mov	fp, r3
  2b3794:	2900      	cmp	r1, #0
  2b3796:	db21      	blt.n	2b37dc <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x5c>
  2b3798:	6983      	ldr	r3, [r0, #24]
  2b379a:	69c2      	ldr	r2, [r0, #28]
  2b379c:	1ad2      	subs	r2, r2, r3
  2b379e:	1092      	asrs	r2, r2, #2
  2b37a0:	4590      	cmp	r8, r2
  2b37a2:	d21b      	bcs.n	2b37dc <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x5c>
  2b37a4:	4648      	mov	r0, r9
  2b37a6:	2800      	cmp	r0, #0
  2b37a8:	d018      	beq.n	2b37dc <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x5c>
  2b37aa:	465a      	mov	r2, fp
  2b37ac:	2a00      	cmp	r2, #0
  2b37ae:	dd13      	ble.n	2b37d8 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x58>
  2b37b0:	4641      	mov	r1, r8
  2b37b2:	008a      	lsls	r2, r1, #2
  2b37b4:	58d6      	ldr	r6, [r2, r3]
  2b37b6:	69b3      	ldr	r3, [r6, #24]
  2b37b8:	69f7      	ldr	r7, [r6, #28]
  2b37ba:	1aff      	subs	r7, r7, r3
  2b37bc:	10bf      	asrs	r7, r7, #2
  2b37be:	2f00      	cmp	r7, #0
  2b37c0:	dd0a      	ble.n	2b37d8 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x58>
  2b37c2:	2400      	movs	r4, #0
  2b37c4:	e000      	b.n	2b37c8 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x48>
  2b37c6:	69b3      	ldr	r3, [r6, #24]
  2b37c8:	00a5      	lsls	r5, r4, #2
  2b37ca:	5958      	ldr	r0, [r3, r5]
  2b37cc:	6883      	ldr	r3, [r0, #8]
  2b37ce:	2b00      	cmp	r3, #0
  2b37d0:	d00c      	beq.n	2b37ec <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x6c>
  2b37d2:	3401      	adds	r4, #1
  2b37d4:	42bc      	cmp	r4, r7
  2b37d6:	dbf6      	blt.n	2b37c6 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x46>
  2b37d8:	2001      	movs	r0, #1
  2b37da:	e000      	b.n	2b37de <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x5e>
  2b37dc:	2000      	movs	r0, #0
  2b37de:	b003      	add	sp, #12
  2b37e0:	bc3c      	pop	{r2, r3, r4, r5}
  2b37e2:	4690      	mov	r8, r2
  2b37e4:	4699      	mov	r9, r3
  2b37e6:	46a2      	mov	sl, r4
  2b37e8:	46ab      	mov	fp, r5
  2b37ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b37ec:	4659      	mov	r1, fp
  2b37ee:	f7ff ffab 	bl	2b3748 <_ZN4Node14setupUnmanagedEi>
  2b37f2:	69b3      	ldr	r3, [r6, #24]
  2b37f4:	464a      	mov	r2, r9
  2b37f6:	595b      	ldr	r3, [r3, r5]
  2b37f8:	469a      	mov	sl, r3
  2b37fa:	4650      	mov	r0, sl
  2b37fc:	6881      	ldr	r1, [r0, #8]
  2b37fe:	6813      	ldr	r3, [r2, #0]
  2b3800:	6842      	ldr	r2, [r0, #4]
  2b3802:	9100      	str	r1, [sp, #0]
  2b3804:	689d      	ldr	r5, [r3, #8]
  2b3806:	4641      	mov	r1, r8
  2b3808:	4648      	mov	r0, r9
  2b380a:	465b      	mov	r3, fp
  2b380c:	47a8      	blx	r5
  2b380e:	4651      	mov	r1, sl
  2b3810:	6108      	str	r0, [r1, #16]
  2b3812:	e7de      	b.n	2b37d2 <_ZN16SceneNodeManager6manageEiP11LevelObjecti+0x52>
