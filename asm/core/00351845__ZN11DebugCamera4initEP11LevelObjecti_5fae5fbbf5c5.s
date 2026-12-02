/* _ZN11DebugCamera4initEP11LevelObjecti
 * DebugCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65115
 * Address: 0x00351845  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65115
 * Status: analysis listing
 */

00351844 <_ZN11DebugCamera4initEP11LevelObjecti>:
  351844:	b5f0      	push	{r4, r5, r6, r7, lr}
  351846:	4657      	mov	r7, sl
  351848:	4646      	mov	r6, r8
  35184a:	b4c0      	push	{r6, r7}
  35184c:	1c04      	adds	r4, r0, #0
  35184e:	b091      	sub	sp, #68
  351850:	2200      	movs	r2, #0
  351852:	4d39      	ldr	r5, [pc, #228]	(351938 <_ZN11DebugCamera4initEP11LevelObjecti+0xf4>)
  351854:	f7fe fc0e 	bl	350074 <_ZN6Camera4initEP11LevelObjecti>
  351858:	6863      	ldr	r3, [r4, #4]
  35185a:	447d      	add	r5, pc
  35185c:	2b00      	cmp	r3, #0
  35185e:	d062      	beq.n	351926 <_ZN11DebugCamera4initEP11LevelObjecti+0xe2>
  351860:	4b36      	ldr	r3, [pc, #216]	(35193c <_ZN11DebugCamera4initEP11LevelObjecti+0xf8>)
  351862:	af0a      	add	r7, sp, #40
  351864:	ae07      	add	r6, sp, #28
  351866:	58eb      	ldr	r3, [r5, r3]
  351868:	6818      	ldr	r0, [r3, #0]
  35186a:	f763 ff43 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  35186e:	6862      	ldr	r2, [r4, #4]
  351870:	23bd      	movs	r3, #189
  351872:	009b      	lsls	r3, r3, #2
  351874:	58d1      	ldr	r1, [r2, r3]
  351876:	1c38      	adds	r0, r7, #0
  351878:	f097 fe92 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  35187c:	6861      	ldr	r1, [r4, #4]
  35187e:	1c30      	adds	r0, r6, #0
  351880:	680b      	ldr	r3, [r1, #0]
  351882:	6e9b      	ldr	r3, [r3, #104]
  351884:	4798      	blx	r3
  351886:	6870      	ldr	r0, [r6, #4]
  351888:	492d      	ldr	r1, [pc, #180]	(351940 <_ZN11DebugCamera4initEP11LevelObjecti+0xfc>)
  35188a:	f72d ec80 	blx	27f18c <_stack+0x1ff18c>
  35188e:	1c01      	adds	r1, r0, #0
  351890:	6878      	ldr	r0, [r7, #4]
  351892:	f72d e808 	blx	27e8a4 <_stack+0x1fe8a4>
  351896:	492a      	ldr	r1, [pc, #168]	(351940 <_ZN11DebugCamera4initEP11LevelObjecti+0xfc>)
  351898:	4680      	mov	r8, r0
  35189a:	68b0      	ldr	r0, [r6, #8]
  35189c:	f72d ec76 	blx	27f18c <_stack+0x1ff18c>
  3518a0:	1c01      	adds	r1, r0, #0
  3518a2:	68b8      	ldr	r0, [r7, #8]
  3518a4:	f72c effe 	blx	27e8a4 <_stack+0x1fe8a4>
  3518a8:	4925      	ldr	r1, [pc, #148]	(351940 <_ZN11DebugCamera4initEP11LevelObjecti+0xfc>)
  3518aa:	1c07      	adds	r7, r0, #0
  3518ac:	9807      	ldr	r0, [sp, #28]
  3518ae:	f72d ec6e 	blx	27f18c <_stack+0x1ff18c>
  3518b2:	1c01      	adds	r1, r0, #0
  3518b4:	980a      	ldr	r0, [sp, #40]
  3518b6:	f72c eff6 	blx	27e8a4 <_stack+0x1fe8a4>
  3518ba:	6861      	ldr	r1, [r4, #4]
  3518bc:	ae0d      	add	r6, sp, #52
  3518be:	4643      	mov	r3, r8
  3518c0:	900d      	str	r0, [sp, #52]
  3518c2:	60b7      	str	r7, [r6, #8]
  3518c4:	6073      	str	r3, [r6, #4]
  3518c6:	680b      	ldr	r3, [r1, #0]
  3518c8:	af01      	add	r7, sp, #4
  3518ca:	1c38      	adds	r0, r7, #0
  3518cc:	6e9b      	ldr	r3, [r3, #104]
  3518ce:	4798      	blx	r3
  3518d0:	6878      	ldr	r0, [r7, #4]
  3518d2:	491c      	ldr	r1, [pc, #112]	(351944 <_ZN11DebugCamera4initEP11LevelObjecti+0x100>)
  3518d4:	f72d ec5a 	blx	27f18c <_stack+0x1ff18c>
  3518d8:	6871      	ldr	r1, [r6, #4]
  3518da:	f72d eb80 	blx	27efdc <_stack+0x1fefdc>
  3518de:	4919      	ldr	r1, [pc, #100]	(351944 <_ZN11DebugCamera4initEP11LevelObjecti+0x100>)
  3518e0:	4682      	mov	sl, r0
  3518e2:	68b8      	ldr	r0, [r7, #8]
  3518e4:	f72d ec52 	blx	27f18c <_stack+0x1ff18c>
  3518e8:	68b1      	ldr	r1, [r6, #8]
  3518ea:	f72d eb78 	blx	27efdc <_stack+0x1fefdc>
  3518ee:	4915      	ldr	r1, [pc, #84]	(351944 <_ZN11DebugCamera4initEP11LevelObjecti+0x100>)
  3518f0:	4680      	mov	r8, r0
  3518f2:	9801      	ldr	r0, [sp, #4]
  3518f4:	f72d ec4a 	blx	27f18c <_stack+0x1ff18c>
  3518f8:	990d      	ldr	r1, [sp, #52]
  3518fa:	f72d eb70 	blx	27efdc <_stack+0x1fefdc>
  3518fe:	af04      	add	r7, sp, #16
  351900:	4653      	mov	r3, sl
  351902:	607b      	str	r3, [r7, #4]
  351904:	4643      	mov	r3, r8
  351906:	60bb      	str	r3, [r7, #8]
  351908:	9004      	str	r0, [sp, #16]
  35190a:	1c31      	adds	r1, r6, #0
  35190c:	1c20      	adds	r0, r4, #0
  35190e:	f7fe fb33 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  351912:	1c20      	adds	r0, r4, #0
  351914:	1c39      	adds	r1, r7, #0
  351916:	f7fe fb37 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  35191a:	4b0b      	ldr	r3, [pc, #44]	(351948 <_ZN11DebugCamera4initEP11LevelObjecti+0x104>)
  35191c:	58eb      	ldr	r3, [r5, r3]
  35191e:	6818      	ldr	r0, [r3, #0]
  351920:	6803      	ldr	r3, [r0, #0]
  351922:	6b9b      	ldr	r3, [r3, #56]
  351924:	4798      	blx	r3
  351926:	2200      	movs	r2, #0
  351928:	2320      	movs	r3, #32
  35192a:	b011      	add	sp, #68
  35192c:	54e2      	strb	r2, [r4, r3]
  35192e:	bc0c      	pop	{r2, r3}
  351930:	4690      	mov	r8, r2
  351932:	469a      	mov	sl, r3
  351934:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351936:	46c0      	nop			(mov r8, r8)
  351938:	0032232a 	.word	0x0032232a
  35193c:	000034a4 	.word	0x000034a4
  351940:	42c80000 	.word	0x42c80000
  351944:	43960000 	.word	0x43960000
  351948:	00002844 	.word	0x00002844
