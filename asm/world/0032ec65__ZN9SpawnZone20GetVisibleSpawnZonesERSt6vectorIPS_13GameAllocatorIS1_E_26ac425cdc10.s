/* _ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE
 * SpawnZone::GetVisibleSpawnZones(std::vector<SpawnZone*, GameAllocator<SpawnZone*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61344
 * Address: 0x0032ec65  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61344
 * Status: analysis listing
 */

0032ec64 <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE>:
  32ec64:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32ec66:	4d14      	ldr	r5, [pc, #80]	(32ecb8 <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x54>)
  32ec68:	4f14      	ldr	r7, [pc, #80]	(32ecbc <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x58>)
  32ec6a:	1c06      	adds	r6, r0, #0
  32ec6c:	447d      	add	r5, pc
  32ec6e:	59eb      	ldr	r3, [r5, r7]
  32ec70:	681c      	ldr	r4, [r3, #0]
  32ec72:	685b      	ldr	r3, [r3, #4]
  32ec74:	429c      	cmp	r4, r3
  32ec76:	d105      	bne.n	32ec84 <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x20>
  32ec78:	e017      	b.n	32ecaa <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x46>
  32ec7a:	59eb      	ldr	r3, [r5, r7]
  32ec7c:	3404      	adds	r4, #4
  32ec7e:	685b      	ldr	r3, [r3, #4]
  32ec80:	429c      	cmp	r4, r3
  32ec82:	d012      	beq.n	32ecaa <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x46>
  32ec84:	6820      	ldr	r0, [r4, #0]
  32ec86:	f7fd fbad 	bl	32c3e4 <_ZNK9SpawnZone9IsVisibleEv>
  32ec8a:	2800      	cmp	r0, #0
  32ec8c:	d0f5      	beq.n	32ec7a <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x16>
  32ec8e:	6871      	ldr	r1, [r6, #4]
  32ec90:	68b3      	ldr	r3, [r6, #8]
  32ec92:	4299      	cmp	r1, r3
  32ec94:	d00a      	beq.n	32ecac <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x48>
  32ec96:	6823      	ldr	r3, [r4, #0]
  32ec98:	3404      	adds	r4, #4
  32ec9a:	600b      	str	r3, [r1, #0]
  32ec9c:	6873      	ldr	r3, [r6, #4]
  32ec9e:	3304      	adds	r3, #4
  32eca0:	6073      	str	r3, [r6, #4]
  32eca2:	59eb      	ldr	r3, [r5, r7]
  32eca4:	685b      	ldr	r3, [r3, #4]
  32eca6:	429c      	cmp	r4, r3
  32eca8:	d1ec      	bne.n	32ec84 <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x20>
  32ecaa:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32ecac:	1c30      	adds	r0, r6, #0
  32ecae:	1c22      	adds	r2, r4, #0
  32ecb0:	f7ff fdd2 	bl	32e858 <_ZNSt6vectorIP9SpawnZone13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.6>
  32ecb4:	e7e1      	b.n	32ec7a <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x16>
  32ecb6:	46c0      	nop			(mov r8, r8)
  32ecb8:	00344f18 	.word	0x00344f18
  32ecbc:	00001364 	.word	0x00001364
