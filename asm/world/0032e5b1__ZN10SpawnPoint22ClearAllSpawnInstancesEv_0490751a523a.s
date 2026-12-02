/* _ZN10SpawnPoint22ClearAllSpawnInstancesEv
 * SpawnPoint::ClearAllSpawnInstances()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61501
 * Address: 0x0032e5b1  Size: 0x134
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61501
 * Status: analysis listing
 */

0032e5b0 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv>:
  32e5b0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32e5b2:	4657      	mov	r7, sl
  32e5b4:	4646      	mov	r6, r8
  32e5b6:	b4c0      	push	{r6, r7}
  32e5b8:	4f41      	ldr	r7, [pc, #260]	(32e6c0 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x110>)
  32e5ba:	4b42      	ldr	r3, [pc, #264]	(32e6c4 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x114>)
  32e5bc:	2600      	movs	r6, #0
  32e5be:	447f      	add	r7, pc
  32e5c0:	58fc      	ldr	r4, [r7, r3]
  32e5c2:	469a      	mov	sl, r3
  32e5c4:	2380      	movs	r3, #128
  32e5c6:	00db      	lsls	r3, r3, #3
  32e5c8:	18e5      	adds	r5, r4, r3
  32e5ca:	6820      	ldr	r0, [r4, #0]
  32e5cc:	2800      	cmp	r0, #0
  32e5ce:	d003      	beq.n	32e5d8 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x28>
  32e5d0:	6803      	ldr	r3, [r0, #0]
  32e5d2:	691b      	ldr	r3, [r3, #16]
  32e5d4:	4798      	blx	r3
  32e5d6:	6026      	str	r6, [r4, #0]
  32e5d8:	3404      	adds	r4, #4
  32e5da:	42ac      	cmp	r4, r5
  32e5dc:	d1f5      	bne.n	32e5ca <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x1a>
  32e5de:	4b3a      	ldr	r3, [pc, #232]	(32e6c8 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x118>)
  32e5e0:	2500      	movs	r5, #0
  32e5e2:	58fc      	ldr	r4, [r7, r3]
  32e5e4:	4698      	mov	r8, r3
  32e5e6:	2380      	movs	r3, #128
  32e5e8:	00db      	lsls	r3, r3, #3
  32e5ea:	18e6      	adds	r6, r4, r3
  32e5ec:	6820      	ldr	r0, [r4, #0]
  32e5ee:	2800      	cmp	r0, #0
  32e5f0:	d001      	beq.n	32e5f6 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x46>
  32e5f2:	f752 ff11 	bl	281418 <_ZdaPv>
  32e5f6:	c420      	stmia	r4!, {r5}
  32e5f8:	42b4      	cmp	r4, r6
  32e5fa:	d1f7      	bne.n	32e5ec <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x3c>
  32e5fc:	4b33      	ldr	r3, [pc, #204]	(32e6cc <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x11c>)
  32e5fe:	2280      	movs	r2, #128
  32e600:	2100      	movs	r1, #0
  32e602:	58f8      	ldr	r0, [r7, r3]
  32e604:	0052      	lsls	r2, r2, #1
  32e606:	f750 e9a8 	blx	27e958 <_stack+0x1fe958>
  32e60a:	4643      	mov	r3, r8
  32e60c:	2280      	movs	r2, #128
  32e60e:	58f8      	ldr	r0, [r7, r3]
  32e610:	2100      	movs	r1, #0
  32e612:	0052      	lsls	r2, r2, #1
  32e614:	f750 e9a0 	blx	27e958 <_stack+0x1fe958>
  32e618:	4b2d      	ldr	r3, [pc, #180]	(32e6d0 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x120>)
  32e61a:	2280      	movs	r2, #128
  32e61c:	2100      	movs	r1, #0
  32e61e:	58f8      	ldr	r0, [r7, r3]
  32e620:	00d2      	lsls	r2, r2, #3
  32e622:	f750 e99a 	blx	27e958 <_stack+0x1fe958>
  32e626:	4653      	mov	r3, sl
  32e628:	2280      	movs	r2, #128
  32e62a:	58f8      	ldr	r0, [r7, r3]
  32e62c:	00d2      	lsls	r2, r2, #3
  32e62e:	2100      	movs	r1, #0
  32e630:	f750 e992 	blx	27e958 <_stack+0x1fe958>
  32e634:	4b27      	ldr	r3, [pc, #156]	(32e6d4 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x124>)
  32e636:	58fb      	ldr	r3, [r7, r3]
  32e638:	701d      	strb	r5, [r3, #0]
  32e63a:	4d27      	ldr	r5, [pc, #156]	(32e6d8 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x128>)
  32e63c:	597a      	ldr	r2, [r7, r5]
  32e63e:	6813      	ldr	r3, [r2, #0]
  32e640:	6852      	ldr	r2, [r2, #4]
  32e642:	1ad2      	subs	r2, r2, r3
  32e644:	1092      	asrs	r2, r2, #2
  32e646:	2a00      	cmp	r2, #0
  32e648:	d00f      	beq.n	32e66a <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0xba>
  32e64a:	2400      	movs	r4, #0
  32e64c:	00a2      	lsls	r2, r4, #2
  32e64e:	58d0      	ldr	r0, [r2, r3]
  32e650:	2800      	cmp	r0, #0
  32e652:	d002      	beq.n	32e65a <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0xaa>
  32e654:	6803      	ldr	r3, [r0, #0]
  32e656:	685b      	ldr	r3, [r3, #4]
  32e658:	4798      	blx	r3
  32e65a:	597a      	ldr	r2, [r7, r5]
  32e65c:	3401      	adds	r4, #1
  32e65e:	6813      	ldr	r3, [r2, #0]
  32e660:	6852      	ldr	r2, [r2, #4]
  32e662:	1ad2      	subs	r2, r2, r3
  32e664:	1092      	asrs	r2, r2, #2
  32e666:	4294      	cmp	r4, r2
  32e668:	d3f0      	bcc.n	32e64c <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x9c>
  32e66a:	4e1c      	ldr	r6, [pc, #112]	(32e6dc <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x12c>)
  32e66c:	59bb      	ldr	r3, [r7, r6]
  32e66e:	685a      	ldr	r2, [r3, #4]
  32e670:	681b      	ldr	r3, [r3, #0]
  32e672:	1ad1      	subs	r1, r2, r3
  32e674:	1089      	asrs	r1, r1, #2
  32e676:	2900      	cmp	r1, #0
  32e678:	d00f      	beq.n	32e69a <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0xea>
  32e67a:	2400      	movs	r4, #0
  32e67c:	00a2      	lsls	r2, r4, #2
  32e67e:	58d0      	ldr	r0, [r2, r3]
  32e680:	2800      	cmp	r0, #0
  32e682:	d002      	beq.n	32e68a <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0xda>
  32e684:	6803      	ldr	r3, [r0, #0]
  32e686:	685b      	ldr	r3, [r3, #4]
  32e688:	4798      	blx	r3
  32e68a:	59bb      	ldr	r3, [r7, r6]
  32e68c:	3401      	adds	r4, #1
  32e68e:	685a      	ldr	r2, [r3, #4]
  32e690:	681b      	ldr	r3, [r3, #0]
  32e692:	1ad1      	subs	r1, r2, r3
  32e694:	1089      	asrs	r1, r1, #2
  32e696:	428c      	cmp	r4, r1
  32e698:	d3f0      	bcc.n	32e67c <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0xcc>
  32e69a:	5979      	ldr	r1, [r7, r5]
  32e69c:	6808      	ldr	r0, [r1, #0]
  32e69e:	684c      	ldr	r4, [r1, #4]
  32e6a0:	42a0      	cmp	r0, r4
  32e6a2:	d000      	beq.n	32e6a6 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0xf6>
  32e6a4:	6048      	str	r0, [r1, #4]
  32e6a6:	4293      	cmp	r3, r2
  32e6a8:	d001      	beq.n	32e6ae <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0xfe>
  32e6aa:	59ba      	ldr	r2, [r7, r6]
  32e6ac:	6053      	str	r3, [r2, #4]
  32e6ae:	4b0c      	ldr	r3, [pc, #48]	(32e6e0 <_ZN10SpawnPoint22ClearAllSpawnInstancesEv+0x130>)
  32e6b0:	2200      	movs	r2, #0
  32e6b2:	58fb      	ldr	r3, [r7, r3]
  32e6b4:	601a      	str	r2, [r3, #0]
  32e6b6:	bc0c      	pop	{r2, r3}
  32e6b8:	4690      	mov	r8, r2
  32e6ba:	469a      	mov	sl, r3
  32e6bc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32e6be:	46c0      	nop			(mov r8, r8)
  32e6c0:	003455c6 	.word	0x003455c6
  32e6c4:	00002070 	.word	0x00002070
  32e6c8:	00001850 	.word	0x00001850
  32e6cc:	000035c0 	.word	0x000035c0
  32e6d0:	000009c0 	.word	0x000009c0
  32e6d4:	000030c4 	.word	0x000030c4
  32e6d8:	00001364 	.word	0x00001364
  32e6dc:	00002018 	.word	0x00002018
  32e6e0:	00002be4 	.word	0x00002be4
