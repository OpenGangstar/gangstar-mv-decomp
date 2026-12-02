/* _ZN10SpawnPoint23CreateAllSpawnInstancesEv
 * SpawnPoint::CreateAllSpawnInstances()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49683
 * Address: 0x0032d649  Size: 0x134
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49683
 * Status: analysis listing
 */

0032d648 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv>:
  32d648:	b5f0      	push	{r4, r5, r6, r7, lr}
  32d64a:	465f      	mov	r7, fp
  32d64c:	4656      	mov	r6, sl
  32d64e:	464d      	mov	r5, r9
  32d650:	4644      	mov	r4, r8
  32d652:	b4f0      	push	{r4, r5, r6, r7}
  32d654:	4841      	ldr	r0, [pc, #260]	(32d75c <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x114>)
  32d656:	4b42      	ldr	r3, [pc, #264]	(32d760 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x118>)
  32d658:	4c42      	ldr	r4, [pc, #264]	(32d764 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x11c>)
  32d65a:	4478      	add	r0, pc
  32d65c:	58c3      	ldr	r3, [r0, r3]
  32d65e:	44a5      	add	sp, r4
  32d660:	4669      	mov	r1, sp
  32d662:	681b      	ldr	r3, [r3, #0]
  32d664:	3110      	adds	r1, #16
  32d666:	2280      	movs	r2, #128
  32d668:	9001      	str	r0, [sp, #4]
  32d66a:	9102      	str	r1, [sp, #8]
  32d66c:	1c08      	adds	r0, r1, #0
  32d66e:	00d2      	lsls	r2, r2, #3
  32d670:	2100      	movs	r1, #0
  32d672:	4699      	mov	r9, r3
  32d674:	f751 e970 	blx	27e958 <_stack+0x1fe958>
  32d678:	9a01      	ldr	r2, [sp, #4]
  32d67a:	493b      	ldr	r1, [pc, #236]	(32d768 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x120>)
  32d67c:	2482      	movs	r4, #130
  32d67e:	00e4      	lsls	r4, r4, #3
  32d680:	446c      	add	r4, sp
  32d682:	1851      	adds	r1, r2, r1
  32d684:	3170      	adds	r1, #112
  32d686:	1c20      	adds	r0, r4, #0
  32d688:	2238      	movs	r2, #56
  32d68a:	f751 eb10 	blx	27ecac <_stack+0x1fecac>
  32d68e:	4b37      	ldr	r3, [pc, #220]	(32d76c <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x124>)
  32d690:	9801      	ldr	r0, [sp, #4]
  32d692:	46a0      	mov	r8, r4
  32d694:	9c02      	ldr	r4, [sp, #8]
  32d696:	58c6      	ldr	r6, [r0, r3]
  32d698:	4b35      	ldr	r3, [pc, #212]	(32d770 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x128>)
  32d69a:	2501      	movs	r5, #1
  32d69c:	1c71      	adds	r1, r6, #1
  32d69e:	58c7      	ldr	r7, [r0, r3]
  32d6a0:	31ff      	adds	r1, #255
  32d6a2:	468c      	mov	ip, r1
  32d6a4:	7831      	ldrb	r1, [r6, #0]
  32d6a6:	2900      	cmp	r1, #0
  32d6a8:	d007      	beq.n	32d6ba <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x72>
  32d6aa:	6838      	ldr	r0, [r7, #0]
  32d6ac:	2300      	movs	r3, #0
  32d6ae:	5cc2      	ldrb	r2, [r0, r3]
  32d6b0:	3301      	adds	r3, #1
  32d6b2:	0092      	lsls	r2, r2, #2
  32d6b4:	5115      	str	r5, [r2, r4]
  32d6b6:	428b      	cmp	r3, r1
  32d6b8:	dbf9      	blt.n	32d6ae <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x66>
  32d6ba:	3601      	adds	r6, #1
  32d6bc:	3704      	adds	r7, #4
  32d6be:	4566      	cmp	r6, ip
  32d6c0:	d1f0      	bne.n	32d6a4 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x5c>
  32d6c2:	2389      	movs	r3, #137
  32d6c4:	00db      	lsls	r3, r3, #3
  32d6c6:	4644      	mov	r4, r8
  32d6c8:	446b      	add	r3, sp
  32d6ca:	6822      	ldr	r2, [r4, #0]
  32d6cc:	6861      	ldr	r1, [r4, #4]
  32d6ce:	9802      	ldr	r0, [sp, #8]
  32d6d0:	0092      	lsls	r2, r2, #2
  32d6d2:	3408      	adds	r4, #8
  32d6d4:	5011      	str	r1, [r2, r0]
  32d6d6:	429c      	cmp	r4, r3
  32d6d8:	d1f7      	bne.n	32d6ca <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x82>
  32d6da:	4926      	ldr	r1, [pc, #152]	(32d774 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x12c>)
  32d6dc:	2280      	movs	r2, #128
  32d6de:	2700      	movs	r7, #0
  32d6e0:	0053      	lsls	r3, r2, #1
  32d6e2:	9700      	str	r7, [sp, #0]
  32d6e4:	9103      	str	r1, [sp, #12]
  32d6e6:	46bb      	mov	fp, r7
  32d6e8:	469a      	mov	sl, r3
  32d6ea:	9802      	ldr	r0, [sp, #8]
  32d6ec:	00bb      	lsls	r3, r7, #2
  32d6ee:	58c3      	ldr	r3, [r0, r3]
  32d6f0:	4698      	mov	r8, r3
  32d6f2:	2b00      	cmp	r3, #0
  32d6f4:	dd26      	ble.n	32d744 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0xfc>
  32d6f6:	9a01      	ldr	r2, [sp, #4]
  32d6f8:	9803      	ldr	r0, [sp, #12]
  32d6fa:	9900      	ldr	r1, [sp, #0]
  32d6fc:	2600      	movs	r6, #0
  32d6fe:	5814      	ldr	r4, [r2, r0]
  32d700:	008b      	lsls	r3, r1, #2
  32d702:	18e4      	adds	r4, r4, r3
  32d704:	1c39      	adds	r1, r7, #0
  32d706:	4648      	mov	r0, r9
  32d708:	f771 fb52 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  32d70c:	6020      	str	r0, [r4, #0]
  32d70e:	8883      	ldrh	r3, [r0, #4]
  32d710:	4651      	mov	r1, sl
  32d712:	430b      	orrs	r3, r1
  32d714:	8083      	strh	r3, [r0, #4]
  32d716:	6820      	ldr	r0, [r4, #0]
  32d718:	f774 fac2 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32d71c:	6825      	ldr	r5, [r4, #0]
  32d71e:	69e8      	ldr	r0, [r5, #28]
  32d720:	2800      	cmp	r0, #0
  32d722:	d001      	beq.n	32d728 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0xe0>
  32d724:	f753 fe78 	bl	281418 <_ZdaPv>
  32d728:	465a      	mov	r2, fp
  32d72a:	61ea      	str	r2, [r5, #28]
  32d72c:	cc01      	ldmia	r4!, {r0}
  32d72e:	21b4      	movs	r1, #180
  32d730:	3601      	adds	r6, #1
  32d732:	6803      	ldr	r3, [r0, #0]
  32d734:	585b      	ldr	r3, [r3, r1]
  32d736:	4798      	blx	r3
  32d738:	45b0      	cmp	r8, r6
  32d73a:	dce3      	bgt.n	32d704 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0xbc>
  32d73c:	9a00      	ldr	r2, [sp, #0]
  32d73e:	1c13      	adds	r3, r2, #0
  32d740:	4443      	add	r3, r8
  32d742:	9300      	str	r3, [sp, #0]
  32d744:	3701      	adds	r7, #1
  32d746:	4557      	cmp	r7, sl
  32d748:	d1cf      	bne.n	32d6ea <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0xa2>
  32d74a:	4b0b      	ldr	r3, [pc, #44]	(32d778 <_ZN10SpawnPoint23CreateAllSpawnInstancesEv+0x130>)
  32d74c:	449d      	add	sp, r3
  32d74e:	bc3c      	pop	{r2, r3, r4, r5}
  32d750:	4690      	mov	r8, r2
  32d752:	4699      	mov	r9, r3
  32d754:	46a2      	mov	sl, r4
  32d756:	46ab      	mov	fp, r5
  32d758:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32d75a:	46c0      	nop			(mov r8, r8)
  32d75c:	0034652a 	.word	0x0034652a
  32d760:	000021ac 	.word	0x000021ac
  32d764:	fffffbb4 	.word	0xfffffbb4
  32d768:	fff4a648 	.word	0xfff4a648
  32d76c:	000035c0 	.word	0x000035c0
  32d770:	00001850 	.word	0x00001850
  32d774:	00002070 	.word	0x00002070
  32d778:	0000044c 	.word	0x0000044c
