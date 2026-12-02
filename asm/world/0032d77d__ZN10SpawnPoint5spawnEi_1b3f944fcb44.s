/* _ZN10SpawnPoint5spawnEi
 * SpawnPoint::spawn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50099
 * Address: 0x0032d77d  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50099
 * Status: analysis listing
 */

0032d77c <_ZN10SpawnPoint5spawnEi>:
  32d77c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32d77e:	465f      	mov	r7, fp
  32d780:	4656      	mov	r6, sl
  32d782:	464d      	mov	r5, r9
  32d784:	4644      	mov	r4, r8
  32d786:	b4f0      	push	{r4, r5, r6, r7}
  32d788:	4c39      	ldr	r4, [pc, #228]	(32d870 <_ZN10SpawnPoint5spawnEi+0xf4>)
  32d78a:	4b3a      	ldr	r3, [pc, #232]	(32d874 <_ZN10SpawnPoint5spawnEi+0xf8>)
  32d78c:	b08f      	sub	sp, #60
  32d78e:	447c      	add	r4, pc
  32d790:	58e3      	ldr	r3, [r4, r3]
  32d792:	4680      	mov	r8, r0
  32d794:	ae0b      	add	r6, sp, #44
  32d796:	681d      	ldr	r5, [r3, #0]
  32d798:	686b      	ldr	r3, [r5, #4]
  32d79a:	1d28      	adds	r0, r5, #4
  32d79c:	4681      	mov	r9, r0
  32d79e:	4649      	mov	r1, r9
  32d7a0:	1c30      	adds	r0, r6, #0
  32d7a2:	6ddb      	ldr	r3, [r3, #92]
  32d7a4:	4798      	blx	r3
  32d7a6:	686b      	ldr	r3, [r5, #4]
  32d7a8:	4648      	mov	r0, r9
  32d7aa:	6e1b      	ldr	r3, [r3, #96]
  32d7ac:	4798      	blx	r3
  32d7ae:	a901      	add	r1, sp, #4
  32d7b0:	1c0b      	adds	r3, r1, #0
  32d7b2:	1c02      	adds	r2, r0, #0
  32d7b4:	468a      	mov	sl, r1
  32d7b6:	ca83      	ldmia	r2!, {r0, r1, r7}
  32d7b8:	c383      	stmia	r3!, {r0, r1, r7}
  32d7ba:	6812      	ldr	r2, [r2, #0]
  32d7bc:	4648      	mov	r0, r9
  32d7be:	601a      	str	r2, [r3, #0]
  32d7c0:	686b      	ldr	r3, [r5, #4]
  32d7c2:	6d5b      	ldr	r3, [r3, #84]
  32d7c4:	4798      	blx	r3
  32d7c6:	686b      	ldr	r3, [r5, #4]
  32d7c8:	4683      	mov	fp, r0
  32d7ca:	4648      	mov	r0, r9
  32d7cc:	6d9b      	ldr	r3, [r3, #88]
  32d7ce:	4798      	blx	r3
  32d7d0:	9b0b      	ldr	r3, [sp, #44]
  32d7d2:	ad08      	add	r5, sp, #32
  32d7d4:	4681      	mov	r9, r0
  32d7d6:	9308      	str	r3, [sp, #32]
  32d7d8:	6873      	ldr	r3, [r6, #4]
  32d7da:	4641      	mov	r1, r8
  32d7dc:	606b      	str	r3, [r5, #4]
  32d7de:	68b3      	ldr	r3, [r6, #8]
  32d7e0:	60ab      	str	r3, [r5, #8]
  32d7e2:	4b25      	ldr	r3, [pc, #148]	(32d878 <_ZN10SpawnPoint5spawnEi+0xfc>)
  32d7e4:	58e3      	ldr	r3, [r4, r3]
  32d7e6:	681f      	ldr	r7, [r3, #0]
  32d7e8:	1c38      	adds	r0, r7, #0
  32d7ea:	f771 fb31 	bl	29ee50 <_ZN17GameObjectManager15SpawnGameObjectEi>
  32d7ee:	1e06      	subs	r6, r0, #0
  32d7f0:	d035      	beq.n	32d85e <_ZN10SpawnPoint5spawnEi+0xe2>
  32d7f2:	4b22      	ldr	r3, [pc, #136]	(32d87c <_ZN10SpawnPoint5spawnEi+0x100>)
  32d7f4:	1c38      	adds	r0, r7, #0
  32d7f6:	58e3      	ldr	r3, [r4, r3]
  32d7f8:	2424      	movs	r4, #36
  32d7fa:	4698      	mov	r8, r3
  32d7fc:	5d33      	ldrb	r3, [r6, r4]
  32d7fe:	4642      	mov	r2, r8
  32d800:	4647      	mov	r7, r8
  32d802:	56d1      	ldrsb	r1, [r2, r3]
  32d804:	f770 f850 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  32d808:	5d32      	ldrb	r2, [r6, r4]
  32d80a:	6833      	ldr	r3, [r6, #0]
  32d80c:	1c30      	adds	r0, r6, #0
  32d80e:	56b9      	ldrsb	r1, [r7, r2]
  32d810:	6cdb      	ldr	r3, [r3, #76]
  32d812:	4798      	blx	r3
  32d814:	6833      	ldr	r3, [r6, #0]
  32d816:	1c30      	adds	r0, r6, #0
  32d818:	ac05      	add	r4, sp, #20
  32d81a:	6c5b      	ldr	r3, [r3, #68]
  32d81c:	4798      	blx	r3
  32d81e:	6833      	ldr	r3, [r6, #0]
  32d820:	1c30      	adds	r0, r6, #0
  32d822:	4651      	mov	r1, sl
  32d824:	6f5b      	ldr	r3, [r3, #116]
  32d826:	4798      	blx	r3
  32d828:	6833      	ldr	r3, [r6, #0]
  32d82a:	1c29      	adds	r1, r5, #0
  32d82c:	1c30      	adds	r0, r6, #0
  32d82e:	6edb      	ldr	r3, [r3, #108]
  32d830:	4798      	blx	r3
  32d832:	6833      	ldr	r3, [r6, #0]
  32d834:	69b5      	ldr	r5, [r6, #24]
  32d836:	1c20      	adds	r0, r4, #0
  32d838:	6ddb      	ldr	r3, [r3, #92]
  32d83a:	1c31      	adds	r1, r6, #0
  32d83c:	4798      	blx	r3
  32d83e:	1c28      	adds	r0, r5, #0
  32d840:	4659      	mov	r1, fp
  32d842:	464a      	mov	r2, r9
  32d844:	1c23      	adds	r3, r4, #0
  32d846:	f782 f96d 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  32d84a:	1c30      	adds	r0, r6, #0
  32d84c:	f774 fa28 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32d850:	69f0      	ldr	r0, [r6, #28]
  32d852:	2800      	cmp	r0, #0
  32d854:	d001      	beq.n	32d85a <_ZN10SpawnPoint5spawnEi+0xde>
  32d856:	f753 fddf 	bl	281418 <_ZdaPv>
  32d85a:	2300      	movs	r3, #0
  32d85c:	61f3      	str	r3, [r6, #28]
  32d85e:	b00f      	add	sp, #60
  32d860:	1c30      	adds	r0, r6, #0
  32d862:	bc3c      	pop	{r2, r3, r4, r5}
  32d864:	4690      	mov	r8, r2
  32d866:	4699      	mov	r9, r3
  32d868:	46a2      	mov	sl, r4
  32d86a:	46ab      	mov	fp, r5
  32d86c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32d86e:	46c0      	nop			(mov r8, r8)
  32d870:	003463f6 	.word	0x003463f6
  32d874:	00002844 	.word	0x00002844
  32d878:	000021ac 	.word	0x000021ac
  32d87c:	000005a4 	.word	0x000005a4
