/* _ZNK9SpawnZone8canSpawnERK14SpawnPointInfo
 * SpawnZone::canSpawn(SpawnPointInfo const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67467
 * Address: 0x0032c779  Size: 0x3b0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67467
 * Status: analysis listing
 */

0032c778 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo>:
  32c778:	b5f0      	push	{r4, r5, r6, r7, lr}
  32c77a:	465f      	mov	r7, fp
  32c77c:	4656      	mov	r6, sl
  32c77e:	464d      	mov	r5, r9
  32c780:	4644      	mov	r4, r8
  32c782:	b4f0      	push	{r4, r5, r6, r7}
  32c784:	4cdd      	ldr	r4, [pc, #884]	(32cafc <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x384>)
  32c786:	4bde      	ldr	r3, [pc, #888]	(32cb00 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x388>)
  32c788:	b093      	sub	sp, #76
  32c78a:	447c      	add	r4, pc
  32c78c:	58e3      	ldr	r3, [r4, r3]
  32c78e:	1c05      	adds	r5, r0, #0
  32c790:	1c0f      	adds	r7, r1, #0
  32c792:	781b      	ldrb	r3, [r3, #0]
  32c794:	2b00      	cmp	r3, #0
  32c796:	d100      	bne.n	32c79a <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x22>
  32c798:	e0b1      	b.n	32c8fe <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x186>
  32c79a:	4bda      	ldr	r3, [pc, #872]	(32cb04 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x38c>)
  32c79c:	58e3      	ldr	r3, [r4, r3]
  32c79e:	781b      	ldrb	r3, [r3, #0]
  32c7a0:	2b00      	cmp	r3, #0
  32c7a2:	d100      	bne.n	32c7a6 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x2e>
  32c7a4:	e0ab      	b.n	32c8fe <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x186>
  32c7a6:	6c83      	ldr	r3, [r0, #72]
  32c7a8:	2b06      	cmp	r3, #6
  32c7aa:	d100      	bne.n	32c7ae <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x36>
  32c7ac:	e0a1      	b.n	32c8f2 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x17a>
  32c7ae:	68b9      	ldr	r1, [r7, #8]
  32c7b0:	68fa      	ldr	r2, [r7, #12]
  32c7b2:	1c28      	adds	r0, r5, #0
  32c7b4:	468a      	mov	sl, r1
  32c7b6:	4691      	mov	r9, r2
  32c7b8:	693e      	ldr	r6, [r7, #16]
  32c7ba:	f7ff fc1f 	bl	32bffc <_ZNK10SpawnPoint19GetInnerSpawnCenterEv>
  32c7be:	1c31      	adds	r1, r6, #0
  32c7c0:	6880      	ldr	r0, [r0, #8]
  32c7c2:	f752 e870 	blx	27e8a4 <_stack+0x1fe8a4>
  32c7c6:	4bd0      	ldr	r3, [pc, #832]	(32cb08 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x390>)
  32c7c8:	49d0      	ldr	r1, [pc, #832]	(32cb0c <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x394>)
  32c7ca:	4018      	ands	r0, r3
  32c7cc:	f752 e8d6 	blx	27e97c <_stack+0x1fe97c>
  32c7d0:	2800      	cmp	r0, #0
  32c7d2:	d000      	beq.n	32c7d6 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x5e>
  32c7d4:	e093      	b.n	32c8fe <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x186>
  32c7d6:	4bce      	ldr	r3, [pc, #824]	(32cb10 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x398>)
  32c7d8:	58e6      	ldr	r6, [r4, r3]
  32c7da:	6cab      	ldr	r3, [r5, #72]
  32c7dc:	011b      	lsls	r3, r3, #4
  32c7de:	3308      	adds	r3, #8
  32c7e0:	599b      	ldr	r3, [r3, r6]
  32c7e2:	6899      	ldr	r1, [r3, #8]
  32c7e4:	6818      	ldr	r0, [r3, #0]
  32c7e6:	4698      	mov	r8, r3
  32c7e8:	468b      	mov	fp, r1
  32c7ea:	4651      	mov	r1, sl
  32c7ec:	f752 e85a 	blx	27e8a4 <_stack+0x1fe8a4>
  32c7f0:	4642      	mov	r2, r8
  32c7f2:	9001      	str	r0, [sp, #4]
  32c7f4:	6850      	ldr	r0, [r2, #4]
  32c7f6:	4649      	mov	r1, r9
  32c7f8:	f752 e854 	blx	27e8a4 <_stack+0x1fe8a4>
  32c7fc:	4659      	mov	r1, fp
  32c7fe:	4680      	mov	r8, r0
  32c800:	4658      	mov	r0, fp
  32c802:	f752 e850 	blx	27e8a4 <_stack+0x1fe8a4>
  32c806:	9002      	str	r0, [sp, #8]
  32c808:	9801      	ldr	r0, [sp, #4]
  32c80a:	1c01      	adds	r1, r0, #0
  32c80c:	f752 ecbe 	blx	27f18c <_stack+0x1ff18c>
  32c810:	4641      	mov	r1, r8
  32c812:	9001      	str	r0, [sp, #4]
  32c814:	4640      	mov	r0, r8
  32c816:	f752 ecba 	blx	27f18c <_stack+0x1ff18c>
  32c81a:	1c01      	adds	r1, r0, #0
  32c81c:	9801      	ldr	r0, [sp, #4]
  32c81e:	f752 ebde 	blx	27efdc <_stack+0x1fefdc>
  32c822:	4680      	mov	r8, r0
  32c824:	9802      	ldr	r0, [sp, #8]
  32c826:	1c01      	adds	r1, r0, #0
  32c828:	f752 ecb0 	blx	27f18c <_stack+0x1ff18c>
  32c82c:	1c01      	adds	r1, r0, #0
  32c82e:	4640      	mov	r0, r8
  32c830:	f752 ebd4 	blx	27efdc <_stack+0x1fefdc>
  32c834:	f752 ea52 	blx	27ecdc <_stack+0x1fecdc>
  32c838:	f751 ef7a 	blx	27e730 <_stack+0x1fe730>
  32c83c:	9002      	str	r0, [sp, #8]
  32c83e:	9103      	str	r1, [sp, #12]
  32c840:	6cab      	ldr	r3, [r5, #72]
  32c842:	4651      	mov	r1, sl
  32c844:	011b      	lsls	r3, r3, #4
  32c846:	18f3      	adds	r3, r6, r3
  32c848:	68db      	ldr	r3, [r3, #12]
  32c84a:	6818      	ldr	r0, [r3, #0]
  32c84c:	4698      	mov	r8, r3
  32c84e:	f752 e82a 	blx	27e8a4 <_stack+0x1fe8a4>
  32c852:	4643      	mov	r3, r8
  32c854:	9001      	str	r0, [sp, #4]
  32c856:	6858      	ldr	r0, [r3, #4]
  32c858:	4649      	mov	r1, r9
  32c85a:	f752 e824 	blx	27e8a4 <_stack+0x1fe8a4>
  32c85e:	4641      	mov	r1, r8
  32c860:	4682      	mov	sl, r0
  32c862:	6888      	ldr	r0, [r1, #8]
  32c864:	4659      	mov	r1, fp
  32c866:	f752 e81e 	blx	27e8a4 <_stack+0x1fe8a4>
  32c86a:	4680      	mov	r8, r0
  32c86c:	9801      	ldr	r0, [sp, #4]
  32c86e:	1c01      	adds	r1, r0, #0
  32c870:	f752 ec8c 	blx	27f18c <_stack+0x1ff18c>
  32c874:	4651      	mov	r1, sl
  32c876:	4681      	mov	r9, r0
  32c878:	4650      	mov	r0, sl
  32c87a:	f752 ec88 	blx	27f18c <_stack+0x1ff18c>
  32c87e:	1c01      	adds	r1, r0, #0
  32c880:	4648      	mov	r0, r9
  32c882:	f752 ebac 	blx	27efdc <_stack+0x1fefdc>
  32c886:	4641      	mov	r1, r8
  32c888:	4682      	mov	sl, r0
  32c88a:	4640      	mov	r0, r8
  32c88c:	f752 ec7e 	blx	27f18c <_stack+0x1ff18c>
  32c890:	1c01      	adds	r1, r0, #0
  32c892:	4650      	mov	r0, sl
  32c894:	f752 eba2 	blx	27efdc <_stack+0x1fefdc>
  32c898:	f752 ea20 	blx	27ecdc <_stack+0x1fecdc>
  32c89c:	f751 ef48 	blx	27e730 <_stack+0x1fe730>
  32c8a0:	6cab      	ldr	r3, [r5, #72]
  32c8a2:	011b      	lsls	r3, r3, #4
  32c8a4:	599a      	ldr	r2, [r3, r6]
  32c8a6:	18f6      	adds	r6, r6, r3
  32c8a8:	4690      	mov	r8, r2
  32c8aa:	f752 e97c 	blx	27eba4 <_stack+0x1feba4>
  32c8ae:	1c01      	adds	r1, r0, #0
  32c8b0:	6870      	ldr	r0, [r6, #4]
  32c8b2:	f752 e996 	blx	27ebe0 <_stack+0x1febe0>
  32c8b6:	2800      	cmp	r0, #0
  32c8b8:	d121      	bne.n	32c8fe <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x186>
  32c8ba:	9802      	ldr	r0, [sp, #8]
  32c8bc:	9903      	ldr	r1, [sp, #12]
  32c8be:	f752 e972 	blx	27eba4 <_stack+0x1feba4>
  32c8c2:	1c01      	adds	r1, r0, #0
  32c8c4:	4640      	mov	r0, r8
  32c8c6:	f751 efb8 	blx	27e838 <_stack+0x1fe838>
  32c8ca:	2800      	cmp	r0, #0
  32c8cc:	d000      	beq.n	32c8d0 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x158>
  32c8ce:	e10f      	b.n	32caf0 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x378>
  32c8d0:	4e90      	ldr	r6, [pc, #576]	(32cb14 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x39c>)
  32c8d2:	222c      	movs	r2, #44
  32c8d4:	5caa      	ldrb	r2, [r5, r2]
  32c8d6:	59a3      	ldr	r3, [r4, r6]
  32c8d8:	0092      	lsls	r2, r2, #2
  32c8da:	58d3      	ldr	r3, [r2, r3]
  32c8dc:	681b      	ldr	r3, [r3, #0]
  32c8de:	2b11      	cmp	r3, #17
  32c8e0:	d015      	beq.n	32c90e <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x196>
  32c8e2:	2b05      	cmp	r3, #5
  32c8e4:	d013      	beq.n	32c90e <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x196>
  32c8e6:	2b03      	cmp	r3, #3
  32c8e8:	d011      	beq.n	32c90e <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x196>
  32c8ea:	2b10      	cmp	r3, #16
  32c8ec:	d00f      	beq.n	32c90e <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x196>
  32c8ee:	2001      	movs	r0, #1
  32c8f0:	e006      	b.n	32c900 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x188>
  32c8f2:	f75b fe93 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  32c8f6:	6843      	ldr	r3, [r0, #4]
  32c8f8:	2b04      	cmp	r3, #4
  32c8fa:	dd00      	ble.n	32c8fe <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x186>
  32c8fc:	e757      	b.n	32c7ae <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x36>
  32c8fe:	2000      	movs	r0, #0
  32c900:	b013      	add	sp, #76
  32c902:	bc3c      	pop	{r2, r3, r4, r5}
  32c904:	4690      	mov	r8, r2
  32c906:	4699      	mov	r9, r3
  32c908:	46a2      	mov	sl, r4
  32c90a:	46ab      	mov	fp, r5
  32c90c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32c90e:	1c28      	adds	r0, r5, #0
  32c910:	1c39      	adds	r1, r7, #0
  32c912:	f7ff fead 	bl	32c670 <_ZNK9SpawnZone17hasCloseNeighborsERK14SpawnPointInfo>
  32c916:	2800      	cmp	r0, #0
  32c918:	d1f1      	bne.n	32c8fe <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x186>
  32c91a:	222c      	movs	r2, #44
  32c91c:	5caa      	ldrb	r2, [r5, r2]
  32c91e:	59a3      	ldr	r3, [r4, r6]
  32c920:	0092      	lsls	r2, r2, #2
  32c922:	58d3      	ldr	r3, [r2, r3]
  32c924:	681b      	ldr	r3, [r3, #0]
  32c926:	2b03      	cmp	r3, #3
  32c928:	d1e1      	bne.n	32c8ee <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x176>
  32c92a:	4b7b      	ldr	r3, [pc, #492]	(32cb18 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x3a0>)
  32c92c:	2103      	movs	r1, #3
  32c92e:	8c68      	ldrh	r0, [r5, #34]
  32c930:	58e3      	ldr	r3, [r4, r3]
  32c932:	8c2e      	ldrh	r6, [r5, #32]
  32c934:	681b      	ldr	r3, [r3, #0]
  32c936:	00b6      	lsls	r6, r6, #2
  32c938:	4698      	mov	r8, r3
  32c93a:	f752 eb92 	blx	27f060 <_stack+0x1ff060>
  32c93e:	4641      	mov	r1, r8
  32c940:	5872      	ldr	r2, [r6, r1]
  32c942:	0403      	lsls	r3, r0, #16
  32c944:	0c1b      	lsrs	r3, r3, #16
  32c946:	5cd0      	ldrb	r0, [r2, r3]
  32c948:	0980      	lsrs	r0, r0, #6
  32c94a:	2800      	cmp	r0, #0
  32c94c:	d100      	bne.n	32c950 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x1d8>
  32c94e:	2001      	movs	r0, #1
  32c950:	f019 fdc4 	bl	3464dc <_ZN7Vehicle20getSpawnInitialSpeedEi>
  32c954:	4b71      	ldr	r3, [pc, #452]	(32cb1c <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x3a4>)
  32c956:	4682      	mov	sl, r0
  32c958:	58e3      	ldr	r3, [r4, r3]
  32c95a:	681e      	ldr	r6, [r3, #0]
  32c95c:	1d32      	adds	r2, r6, #4
  32c95e:	1c33      	adds	r3, r6, #0
  32c960:	4690      	mov	r8, r2
  32c962:	1e5a      	subs	r2, r3, #1
  32c964:	4193      	sbcs	r3, r2
  32c966:	425b      	negs	r3, r3
  32c968:	4641      	mov	r1, r8
  32c96a:	4019      	ands	r1, r3
  32c96c:	6833      	ldr	r3, [r6, #0]
  32c96e:	1c30      	adds	r0, r6, #0
  32c970:	4688      	mov	r8, r1
  32c972:	6c5b      	ldr	r3, [r3, #68]
  32c974:	4798      	blx	r3
  32c976:	2800      	cmp	r0, #0
  32c978:	d004      	beq.n	32c984 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x20c>
  32c97a:	6833      	ldr	r3, [r6, #0]
  32c97c:	1c30      	adds	r0, r6, #0
  32c97e:	6c5b      	ldr	r3, [r3, #68]
  32c980:	4798      	blx	r3
  32c982:	4680      	mov	r8, r0
  32c984:	4642      	mov	r2, r8
  32c986:	6813      	ldr	r3, [r2, #0]
  32c988:	ae0f      	add	r6, sp, #60
  32c98a:	1c30      	adds	r0, r6, #0
  32c98c:	6e9b      	ldr	r3, [r3, #104]
  32c98e:	4641      	mov	r1, r8
  32c990:	4798      	blx	r3
  32c992:	1c30      	adds	r0, r6, #0
  32c994:	f763 fa70 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  32c998:	6803      	ldr	r3, [r0, #0]
  32c99a:	ae0c      	add	r6, sp, #48
  32c99c:	1c3a      	adds	r2, r7, #0
  32c99e:	9302      	str	r3, [sp, #8]
  32c9a0:	6841      	ldr	r1, [r0, #4]
  32c9a2:	9104      	str	r1, [sp, #16]
  32c9a4:	6880      	ldr	r0, [r0, #8]
  32c9a6:	1c29      	adds	r1, r5, #0
  32c9a8:	9005      	str	r0, [sp, #20]
  32c9aa:	1c30      	adds	r0, r6, #0
  32c9ac:	f7ff fd30 	bl	32c410 <_ZNK9SpawnZone8GetFrontERK14SpawnPointInfo>
  32c9b0:	1c30      	adds	r0, r6, #0
  32c9b2:	f763 fa61 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  32c9b6:	4b5a      	ldr	r3, [pc, #360]	(32cb20 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x3a8>)
  32c9b8:	6842      	ldr	r2, [r0, #4]
  32c9ba:	6806      	ldr	r6, [r0, #0]
  32c9bc:	58e3      	ldr	r3, [r4, r3]
  32c9be:	6880      	ldr	r0, [r0, #8]
  32c9c0:	4691      	mov	r9, r2
  32c9c2:	6819      	ldr	r1, [r3, #0]
  32c9c4:	4683      	mov	fp, r0
  32c9c6:	2900      	cmp	r1, #0
  32c9c8:	d029      	beq.n	32ca1e <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x2a6>
  32c9ca:	690b      	ldr	r3, [r1, #16]
  32c9cc:	2b00      	cmp	r3, #0
  32c9ce:	d026      	beq.n	32ca1e <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x2a6>
  32c9d0:	680b      	ldr	r3, [r1, #0]
  32c9d2:	ac09      	add	r4, sp, #36
  32c9d4:	1c20      	adds	r0, r4, #0
  32c9d6:	6e9b      	ldr	r3, [r3, #104]
  32c9d8:	4798      	blx	r3
  32c9da:	1c20      	adds	r0, r4, #0
  32c9dc:	f763 fa4c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  32c9e0:	6801      	ldr	r1, [r0, #0]
  32c9e2:	6844      	ldr	r4, [r0, #4]
  32c9e4:	6880      	ldr	r0, [r0, #8]
  32c9e6:	9001      	str	r0, [sp, #4]
  32c9e8:	1c30      	adds	r0, r6, #0
  32c9ea:	f752 ebd0 	blx	27f18c <_stack+0x1ff18c>
  32c9ee:	1c21      	adds	r1, r4, #0
  32c9f0:	1c05      	adds	r5, r0, #0
  32c9f2:	4648      	mov	r0, r9
  32c9f4:	f752 ebca 	blx	27f18c <_stack+0x1ff18c>
  32c9f8:	1c01      	adds	r1, r0, #0
  32c9fa:	1c28      	adds	r0, r5, #0
  32c9fc:	f752 eaee 	blx	27efdc <_stack+0x1fefdc>
  32ca00:	9901      	ldr	r1, [sp, #4]
  32ca02:	1c04      	adds	r4, r0, #0
  32ca04:	4658      	mov	r0, fp
  32ca06:	f752 ebc2 	blx	27f18c <_stack+0x1ff18c>
  32ca0a:	1c01      	adds	r1, r0, #0
  32ca0c:	1c20      	adds	r0, r4, #0
  32ca0e:	f752 eae6 	blx	27efdc <_stack+0x1fefdc>
  32ca12:	4944      	ldr	r1, [pc, #272]	(32cb24 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x3ac>)
  32ca14:	f751 ef10 	blx	27e838 <_stack+0x1fe838>
  32ca18:	2800      	cmp	r0, #0
  32ca1a:	d000      	beq.n	32ca1e <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x2a6>
  32ca1c:	e76f      	b.n	32c8fe <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x186>
  32ca1e:	4643      	mov	r3, r8
  32ca20:	681a      	ldr	r2, [r3, #0]
  32ca22:	238c      	movs	r3, #140
  32ca24:	4640      	mov	r0, r8
  32ca26:	58d3      	ldr	r3, [r2, r3]
  32ca28:	4798      	blx	r3
  32ca2a:	4641      	mov	r1, r8
  32ca2c:	680b      	ldr	r3, [r1, #0]
  32ca2e:	ad06      	add	r5, sp, #24
  32ca30:	1c04      	adds	r4, r0, #0
  32ca32:	6ddb      	ldr	r3, [r3, #92]
  32ca34:	1c28      	adds	r0, r5, #0
  32ca36:	4798      	blx	r3
  32ca38:	2300      	movs	r3, #0
  32ca3a:	466a      	mov	r2, sp
  32ca3c:	7113      	strb	r3, [r2, #4]
  32ca3e:	1c31      	adds	r1, r6, #0
  32ca40:	4650      	mov	r0, sl
  32ca42:	f752 eba4 	blx	27f18c <_stack+0x1ff18c>
  32ca46:	9902      	ldr	r1, [sp, #8]
  32ca48:	1c06      	adds	r6, r0, #0
  32ca4a:	1c20      	adds	r0, r4, #0
  32ca4c:	f752 eb9e 	blx	27f18c <_stack+0x1ff18c>
  32ca50:	1c01      	adds	r1, r0, #0
  32ca52:	1c30      	adds	r0, r6, #0
  32ca54:	f751 ef26 	blx	27e8a4 <_stack+0x1fe8a4>
  32ca58:	9906      	ldr	r1, [sp, #24]
  32ca5a:	1c06      	adds	r6, r0, #0
  32ca5c:	68b8      	ldr	r0, [r7, #8]
  32ca5e:	f751 ef22 	blx	27e8a4 <_stack+0x1fe8a4>
  32ca62:	1c01      	adds	r1, r0, #0
  32ca64:	1c30      	adds	r0, r6, #0
  32ca66:	f752 eb92 	blx	27f18c <_stack+0x1ff18c>
  32ca6a:	4649      	mov	r1, r9
  32ca6c:	4680      	mov	r8, r0
  32ca6e:	4650      	mov	r0, sl
  32ca70:	f752 eb8c 	blx	27f18c <_stack+0x1ff18c>
  32ca74:	9904      	ldr	r1, [sp, #16]
  32ca76:	1c06      	adds	r6, r0, #0
  32ca78:	1c20      	adds	r0, r4, #0
  32ca7a:	f752 eb88 	blx	27f18c <_stack+0x1ff18c>
  32ca7e:	1c01      	adds	r1, r0, #0
  32ca80:	1c30      	adds	r0, r6, #0
  32ca82:	f751 ef10 	blx	27e8a4 <_stack+0x1fe8a4>
  32ca86:	6869      	ldr	r1, [r5, #4]
  32ca88:	1c06      	adds	r6, r0, #0
  32ca8a:	68f8      	ldr	r0, [r7, #12]
  32ca8c:	f751 ef0a 	blx	27e8a4 <_stack+0x1fe8a4>
  32ca90:	1c01      	adds	r1, r0, #0
  32ca92:	1c30      	adds	r0, r6, #0
  32ca94:	f752 eb7a 	blx	27f18c <_stack+0x1ff18c>
  32ca98:	1c01      	adds	r1, r0, #0
  32ca9a:	4640      	mov	r0, r8
  32ca9c:	f752 ea9e 	blx	27efdc <_stack+0x1fefdc>
  32caa0:	4659      	mov	r1, fp
  32caa2:	4680      	mov	r8, r0
  32caa4:	4650      	mov	r0, sl
  32caa6:	f752 eb72 	blx	27f18c <_stack+0x1ff18c>
  32caaa:	9905      	ldr	r1, [sp, #20]
  32caac:	1c06      	adds	r6, r0, #0
  32caae:	1c20      	adds	r0, r4, #0
  32cab0:	f752 eb6c 	blx	27f18c <_stack+0x1ff18c>
  32cab4:	1c01      	adds	r1, r0, #0
  32cab6:	1c30      	adds	r0, r6, #0
  32cab8:	f751 eef4 	blx	27e8a4 <_stack+0x1fe8a4>
  32cabc:	68a9      	ldr	r1, [r5, #8]
  32cabe:	1c04      	adds	r4, r0, #0
  32cac0:	6938      	ldr	r0, [r7, #16]
  32cac2:	f751 eef0 	blx	27e8a4 <_stack+0x1fe8a4>
  32cac6:	1c01      	adds	r1, r0, #0
  32cac8:	1c20      	adds	r0, r4, #0
  32caca:	f752 eb60 	blx	27f18c <_stack+0x1ff18c>
  32cace:	1c01      	adds	r1, r0, #0
  32cad0:	4640      	mov	r0, r8
  32cad2:	f752 ea84 	blx	27efdc <_stack+0x1fefdc>
  32cad6:	2100      	movs	r1, #0
  32cad8:	f752 e978 	blx	27edcc <_stack+0x1fedcc>
  32cadc:	2800      	cmp	r0, #0
  32cade:	d002      	beq.n	32cae6 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x36e>
  32cae0:	2201      	movs	r2, #1
  32cae2:	4669      	mov	r1, sp
  32cae4:	710a      	strb	r2, [r1, #4]
  32cae6:	466b      	mov	r3, sp
  32cae8:	791b      	ldrb	r3, [r3, #4]
  32caea:	0618      	lsls	r0, r3, #24
  32caec:	0e00      	lsrs	r0, r0, #24
  32caee:	e707      	b.n	32c900 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x188>
  32caf0:	f7ff fa20 	bl	32bf34 <_Z14IsForceRespawnv>
  32caf4:	2800      	cmp	r0, #0
  32caf6:	d100      	bne.n	32cafa <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x382>
  32caf8:	e701      	b.n	32c8fe <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x186>
  32cafa:	e6e9      	b.n	32c8d0 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfo+0x158>
  32cafc:	003473fa 	.word	0x003473fa
  32cb00:	00002d10 	.word	0x00002d10
  32cb04:	00003230 	.word	0x00003230
  32cb08:	7fffffff 	.word	0x7fffffff
  32cb0c:	43960000 	.word	0x43960000
  32cb10:	000035a8 	.word	0x000035a8
  32cb14:	000009c0 	.word	0x000009c0
  32cb18:	00001f88 	.word	0x00001f88
  32cb1c:	00002844 	.word	0x00002844
  32cb20:	00002be4 	.word	0x00002be4
  32cb24:	3e3126e9 	.word	0x3e3126e9
