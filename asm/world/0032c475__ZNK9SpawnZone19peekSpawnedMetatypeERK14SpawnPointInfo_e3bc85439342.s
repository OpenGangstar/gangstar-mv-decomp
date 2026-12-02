/* _ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo
 * SpawnZone::peekSpawnedMetatype(SpawnPointInfo const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48107
 * Address: 0x0032c475  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48107
 * Status: analysis listing
 */

0032c474 <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo>:
  32c474:	b530      	push	{r4, r5, lr}
  32c476:	222c      	movs	r2, #44
  32c478:	5c85      	ldrb	r5, [r0, r2]
  32c47a:	6a82      	ldr	r2, [r0, #40]
  32c47c:	4b09      	ldr	r3, [pc, #36]	(32c4a4 <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo+0x30>)
  32c47e:	1c14      	adds	r4, r2, #0
  32c480:	3c10      	subs	r4, #16
  32c482:	447b      	add	r3, pc
  32c484:	2c01      	cmp	r4, #1
  32c486:	d908      	bls.n	32c49a <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo+0x26>
  32c488:	1c28      	adds	r0, r5, #0
  32c48a:	2a05      	cmp	r2, #5
  32c48c:	d005      	beq.n	32c49a <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo+0x26>
  32c48e:	4a06      	ldr	r2, [pc, #24]	(32c4a8 <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo+0x34>)
  32c490:	0080      	lsls	r0, r0, #2
  32c492:	589b      	ldr	r3, [r3, r2]
  32c494:	58c3      	ldr	r3, [r0, r3]
  32c496:	7818      	ldrb	r0, [r3, #0]
  32c498:	bd30      	pop	{r4, r5, pc}
  32c49a:	6a49      	ldr	r1, [r1, #36]
  32c49c:	222c      	movs	r2, #44
  32c49e:	5c88      	ldrb	r0, [r1, r2]
  32c4a0:	e7f5      	b.n	32c48e <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo+0x1a>
  32c4a2:	46c0      	nop			(mov r8, r8)
  32c4a4:	00347702 	.word	0x00347702
  32c4a8:	00001850 	.word	0x00001850
