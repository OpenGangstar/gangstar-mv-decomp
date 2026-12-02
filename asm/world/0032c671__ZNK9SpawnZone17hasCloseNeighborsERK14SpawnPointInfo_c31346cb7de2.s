/* _ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo
 * SpawnZone::hasCloseNeighbors(SpawnPointInfo const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56887
 * Address: 0x0032c671  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56887
 * Status: analysis listing
 */

0032c670 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo>:
  32c670:	b5f0      	push	{r4, r5, r6, r7, lr}
  32c672:	465f      	mov	r7, fp
  32c674:	4656      	mov	r6, sl
  32c676:	464d      	mov	r5, r9
  32c678:	4644      	mov	r4, r8
  32c67a:	b4f0      	push	{r4, r5, r6, r7}
  32c67c:	4d37      	ldr	r5, [pc, #220]	(32c75c <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xec>)
  32c67e:	4b38      	ldr	r3, [pc, #224]	(32c760 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xf0>)
  32c680:	b087      	sub	sp, #28
  32c682:	447d      	add	r5, pc
  32c684:	58eb      	ldr	r3, [r5, r3]
  32c686:	1c0e      	adds	r6, r1, #0
  32c688:	2100      	movs	r1, #0
  32c68a:	6818      	ldr	r0, [r3, #0]
  32c68c:	f771 f9e8 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  32c690:	4b34      	ldr	r3, [pc, #208]	(32c764 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xf4>)
  32c692:	1c04      	adds	r4, r0, #0
  32c694:	58eb      	ldr	r3, [r5, r3]
  32c696:	6818      	ldr	r0, [r3, #0]
  32c698:	6803      	ldr	r3, [r0, #0]
  32c69a:	6c5b      	ldr	r3, [r3, #68]
  32c69c:	4798      	blx	r3
  32c69e:	2800      	cmp	r0, #0
  32c6a0:	d008      	beq.n	32c6b4 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0x44>
  32c6a2:	6802      	ldr	r2, [r0, #0]
  32c6a4:	238c      	movs	r3, #140
  32c6a6:	58d3      	ldr	r3, [r2, r3]
  32c6a8:	4798      	blx	r3
  32c6aa:	492f      	ldr	r1, [pc, #188]	(32c768 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xf8>)
  32c6ac:	f752 e966 	blx	27e97c <_stack+0x1fe97c>
  32c6b0:	2800      	cmp	r0, #0
  32c6b2:	d14d      	bne.n	32c750 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xe0>
  32c6b4:	4b2d      	ldr	r3, [pc, #180]	(32c76c <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xfc>)
  32c6b6:	9301      	str	r3, [sp, #4]
  32c6b8:	2c00      	cmp	r4, #0
  32c6ba:	d041      	beq.n	32c740 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xd0>
  32c6bc:	4b2c      	ldr	r3, [pc, #176]	(32c770 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0x100>)
  32c6be:	2224      	movs	r2, #36
  32c6c0:	4691      	mov	r9, r2
  32c6c2:	58eb      	ldr	r3, [r5, r3]
  32c6c4:	ad03      	add	r5, sp, #12
  32c6c6:	469a      	mov	sl, r3
  32c6c8:	2301      	movs	r3, #1
  32c6ca:	469b      	mov	fp, r3
  32c6cc:	464a      	mov	r2, r9
  32c6ce:	5ca3      	ldrb	r3, [r4, r2]
  32c6d0:	4652      	mov	r2, sl
  32c6d2:	56d3      	ldrsb	r3, [r2, r3]
  32c6d4:	2b09      	cmp	r3, #9
  32c6d6:	d030      	beq.n	32c73a <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xca>
  32c6d8:	88a3      	ldrh	r3, [r4, #4]
  32c6da:	465a      	mov	r2, fp
  32c6dc:	4213      	tst	r3, r2
  32c6de:	d02c      	beq.n	32c73a <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xca>
  32c6e0:	6823      	ldr	r3, [r4, #0]
  32c6e2:	1c28      	adds	r0, r5, #0
  32c6e4:	1c21      	adds	r1, r4, #0
  32c6e6:	6ddb      	ldr	r3, [r3, #92]
  32c6e8:	4798      	blx	r3
  32c6ea:	68f3      	ldr	r3, [r6, #12]
  32c6ec:	2200      	movs	r2, #0
  32c6ee:	60aa      	str	r2, [r5, #8]
  32c6f0:	68b1      	ldr	r1, [r6, #8]
  32c6f2:	6828      	ldr	r0, [r5, #0]
  32c6f4:	4698      	mov	r8, r3
  32c6f6:	f752 e8d6 	blx	27e8a4 <_stack+0x1fe8a4>
  32c6fa:	4641      	mov	r1, r8
  32c6fc:	1c07      	adds	r7, r0, #0
  32c6fe:	6868      	ldr	r0, [r5, #4]
  32c700:	f752 e8d0 	blx	27e8a4 <_stack+0x1fe8a4>
  32c704:	4680      	mov	r8, r0
  32c706:	9801      	ldr	r0, [sp, #4]
  32c708:	f752 eb42 	blx	27ed90 <_stack+0x1fed90>
  32c70c:	1c39      	adds	r1, r7, #0
  32c70e:	9000      	str	r0, [sp, #0]
  32c710:	1c38      	adds	r0, r7, #0
  32c712:	f752 ed3c 	blx	27f18c <_stack+0x1ff18c>
  32c716:	4641      	mov	r1, r8
  32c718:	1c07      	adds	r7, r0, #0
  32c71a:	4640      	mov	r0, r8
  32c71c:	f752 ed36 	blx	27f18c <_stack+0x1ff18c>
  32c720:	1c01      	adds	r1, r0, #0
  32c722:	1c38      	adds	r0, r7, #0
  32c724:	f752 ec5a 	blx	27efdc <_stack+0x1fefdc>
  32c728:	2100      	movs	r1, #0
  32c72a:	f752 ec58 	blx	27efdc <_stack+0x1fefdc>
  32c72e:	1c01      	adds	r1, r0, #0
  32c730:	9800      	ldr	r0, [sp, #0]
  32c732:	f752 e882 	blx	27e838 <_stack+0x1fe838>
  32c736:	2800      	cmp	r0, #0
  32c738:	d10d      	bne.n	32c756 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xe6>
  32c73a:	68e4      	ldr	r4, [r4, #12]
  32c73c:	2c00      	cmp	r4, #0
  32c73e:	d1c5      	bne.n	32c6cc <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0x5c>
  32c740:	2000      	movs	r0, #0
  32c742:	b007      	add	sp, #28
  32c744:	bc3c      	pop	{r2, r3, r4, r5}
  32c746:	4690      	mov	r8, r2
  32c748:	4699      	mov	r9, r3
  32c74a:	46a2      	mov	sl, r4
  32c74c:	46ab      	mov	fp, r5
  32c74e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32c750:	4a08      	ldr	r2, [pc, #32]	(32c774 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0x104>)
  32c752:	9201      	str	r2, [sp, #4]
  32c754:	e7b0      	b.n	32c6b8 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0x48>
  32c756:	2001      	movs	r0, #1
  32c758:	e7f3      	b.n	32c742 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo+0xd2>
  32c75a:	46c0      	nop			(mov r8, r8)
  32c75c:	00347502 	.word	0x00347502
  32c760:	000021ac 	.word	0x000021ac
  32c764:	00002844 	.word	0x00002844
  32c768:	42c80000 	.word	0x42c80000
  32c76c:	0003d090 	.word	0x0003d090
  32c770:	000005a4 	.word	0x000005a4
  32c774:	000f4240 	.word	0x000f4240
