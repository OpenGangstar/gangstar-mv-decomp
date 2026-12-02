/* _ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi
 * SpawnZone::_initRoadBlock(SpawnPointInfo const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62080
 * Address: 0x0032d881  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62080
 * Status: analysis listing
 */

0032d880 <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi>:
  32d880:	b5f0      	push	{r4, r5, r6, r7, lr}
  32d882:	465f      	mov	r7, fp
  32d884:	4656      	mov	r6, sl
  32d886:	464d      	mov	r5, r9
  32d888:	4644      	mov	r4, r8
  32d88a:	b4f0      	push	{r4, r5, r6, r7}
  32d88c:	4b49      	ldr	r3, [pc, #292]	(32d9b4 <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi+0x134>)
  32d88e:	1c17      	adds	r7, r2, #0
  32d890:	4a49      	ldr	r2, [pc, #292]	(32d9b8 <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi+0x138>)
  32d892:	447b      	add	r3, pc
  32d894:	b097      	sub	sp, #92
  32d896:	589b      	ldr	r3, [r3, r2]
  32d898:	ae13      	add	r6, sp, #76
  32d89a:	1c05      	adds	r5, r0, #0
  32d89c:	681b      	ldr	r3, [r3, #0]
  32d89e:	1c08      	adds	r0, r1, #0
  32d8a0:	1c0c      	adds	r4, r1, #0
  32d8a2:	4698      	mov	r8, r3
  32d8a4:	2300      	movs	r3, #0
  32d8a6:	6073      	str	r3, [r6, #4]
  32d8a8:	60b3      	str	r3, [r6, #8]
  32d8aa:	3014      	adds	r0, #20
  32d8ac:	1c31      	adds	r1, r6, #0
  32d8ae:	9313      	str	r3, [sp, #76]
  32d8b0:	f778 f91e 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  32d8b4:	9813      	ldr	r0, [sp, #76]
  32d8b6:	4941      	ldr	r1, [pc, #260]	(32d9bc <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi+0x13c>)
  32d8b8:	f751 ec68 	blx	27f18c <_stack+0x1ff18c>
  32d8bc:	493f      	ldr	r1, [pc, #252]	(32d9bc <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi+0x13c>)
  32d8be:	9013      	str	r0, [sp, #76]
  32d8c0:	6870      	ldr	r0, [r6, #4]
  32d8c2:	f751 ec64 	blx	27f18c <_stack+0x1ff18c>
  32d8c6:	493d      	ldr	r1, [pc, #244]	(32d9bc <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi+0x13c>)
  32d8c8:	6070      	str	r0, [r6, #4]
  32d8ca:	68b0      	ldr	r0, [r6, #8]
  32d8cc:	f751 ec5e 	blx	27f18c <_stack+0x1ff18c>
  32d8d0:	68a3      	ldr	r3, [r4, #8]
  32d8d2:	60b0      	str	r0, [r6, #8]
  32d8d4:	1c38      	adds	r0, r7, #0
  32d8d6:	9301      	str	r3, [sp, #4]
  32d8d8:	68e3      	ldr	r3, [r4, #12]
  32d8da:	9302      	str	r3, [sp, #8]
  32d8dc:	6924      	ldr	r4, [r4, #16]
  32d8de:	9403      	str	r4, [sp, #12]
  32d8e0:	f7ff fb7c 	bl	32cfdc <_ZN10SpawnPoint14getSpawnObjectEi>
  32d8e4:	1e04      	subs	r4, r0, #0
  32d8e6:	d05d      	beq.n	32d9a4 <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi+0x124>
  32d8e8:	4640      	mov	r0, r8
  32d8ea:	2111      	movs	r1, #17
  32d8ec:	f76f ffdc 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  32d8f0:	6823      	ldr	r3, [r4, #0]
  32d8f2:	2111      	movs	r1, #17
  32d8f4:	1c20      	adds	r0, r4, #0
  32d8f6:	6cdb      	ldr	r3, [r3, #76]
  32d8f8:	4798      	blx	r3
  32d8fa:	6823      	ldr	r3, [r4, #0]
  32d8fc:	1c20      	adds	r0, r4, #0
  32d8fe:	6c5b      	ldr	r3, [r3, #68]
  32d900:	4798      	blx	r3
  32d902:	9b13      	ldr	r3, [sp, #76]
  32d904:	4699      	mov	r9, r3
  32d906:	6873      	ldr	r3, [r6, #4]
  32d908:	68b6      	ldr	r6, [r6, #8]
  32d90a:	4649      	mov	r1, r9
  32d90c:	469b      	mov	fp, r3
  32d90e:	6823      	ldr	r3, [r4, #0]
  32d910:	46b2      	mov	sl, r6
  32d912:	ae09      	add	r6, sp, #36
  32d914:	6f5f      	ldr	r7, [r3, #116]
  32d916:	465a      	mov	r2, fp
  32d918:	4653      	mov	r3, sl
  32d91a:	1c30      	adds	r0, r6, #0
  32d91c:	f772 f804 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  32d920:	1c31      	adds	r1, r6, #0
  32d922:	1c20      	adds	r0, r4, #0
  32d924:	47b8      	blx	r7
  32d926:	6823      	ldr	r3, [r4, #0]
  32d928:	a810      	add	r0, sp, #64
  32d92a:	1c21      	adds	r1, r4, #0
  32d92c:	6e9b      	ldr	r3, [r3, #104]
  32d92e:	4798      	blx	r3
  32d930:	9b01      	ldr	r3, [sp, #4]
  32d932:	af0d      	add	r7, sp, #52
  32d934:	930d      	str	r3, [sp, #52]
  32d936:	9b02      	ldr	r3, [sp, #8]
  32d938:	607b      	str	r3, [r7, #4]
  32d93a:	9b03      	ldr	r3, [sp, #12]
  32d93c:	60bb      	str	r3, [r7, #8]
  32d93e:	8c6a      	ldrh	r2, [r5, #34]
  32d940:	8c29      	ldrh	r1, [r5, #32]
  32d942:	69a0      	ldr	r0, [r4, #24]
  32d944:	1c3b      	adds	r3, r7, #0
  32d946:	f782 f8ed 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  32d94a:	6823      	ldr	r3, [r4, #0]
  32d94c:	1c20      	adds	r0, r4, #0
  32d94e:	1c39      	adds	r1, r7, #0
  32d950:	6edb      	ldr	r3, [r3, #108]
  32d952:	4798      	blx	r3
  32d954:	239c      	movs	r3, #156
  32d956:	009b      	lsls	r3, r3, #2
  32d958:	58e6      	ldr	r6, [r4, r3]
  32d95a:	4698      	mov	r8, r3
  32d95c:	239c      	movs	r3, #156
  32d95e:	6832      	ldr	r2, [r6, #0]
  32d960:	ad05      	add	r5, sp, #20
  32d962:	4649      	mov	r1, r9
  32d964:	58d3      	ldr	r3, [r2, r3]
  32d966:	1c28      	adds	r0, r5, #0
  32d968:	465a      	mov	r2, fp
  32d96a:	9301      	str	r3, [sp, #4]
  32d96c:	4653      	mov	r3, sl
  32d96e:	f771 ffdb 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  32d972:	1c30      	adds	r0, r6, #0
  32d974:	1c29      	adds	r1, r5, #0
  32d976:	9b01      	ldr	r3, [sp, #4]
  32d978:	4798      	blx	r3
  32d97a:	4643      	mov	r3, r8
  32d97c:	58e0      	ldr	r0, [r4, r3]
  32d97e:	23a4      	movs	r3, #164
  32d980:	1c39      	adds	r1, r7, #0
  32d982:	6802      	ldr	r2, [r0, #0]
  32d984:	58d3      	ldr	r3, [r2, r3]
  32d986:	4798      	blx	r3
  32d988:	1c20      	adds	r0, r4, #0
  32d98a:	f774 f989 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32d98e:	69e0      	ldr	r0, [r4, #28]
  32d990:	2800      	cmp	r0, #0
  32d992:	d001      	beq.n	32d998 <_ZN9SpawnZone14_initRoadBlockERK14SpawnPointInfoi+0x118>
  32d994:	f753 fd40 	bl	281418 <_ZdaPv>
  32d998:	2300      	movs	r3, #0
  32d99a:	61e3      	str	r3, [r4, #28]
  32d99c:	23a0      	movs	r3, #160
  32d99e:	005b      	lsls	r3, r3, #1
  32d9a0:	2201      	movs	r2, #1
  32d9a2:	54e2      	strb	r2, [r4, r3]
  32d9a4:	b017      	add	sp, #92
  32d9a6:	bc3c      	pop	{r2, r3, r4, r5}
  32d9a8:	4690      	mov	r8, r2
  32d9aa:	4699      	mov	r9, r3
  32d9ac:	46a2      	mov	sl, r4
  32d9ae:	46ab      	mov	fp, r5
  32d9b0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32d9b2:	46c0      	nop			(mov r8, r8)
  32d9b4:	003462f2 	.word	0x003462f2
  32d9b8:	000021ac 	.word	0x000021ac
  32d9bc:	3c8efa35 	.word	0x3c8efa35
