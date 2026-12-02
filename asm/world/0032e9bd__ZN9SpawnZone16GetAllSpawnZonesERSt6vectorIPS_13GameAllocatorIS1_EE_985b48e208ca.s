/* _ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE
 * SpawnZone::GetAllSpawnZones(std::vector<SpawnZone*, GameAllocator<SpawnZone*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50226
 * Address: 0x0032e9bd  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50226
 * Status: analysis listing
 */

0032e9bc <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE>:
  32e9bc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32e9be:	4e11      	ldr	r6, [pc, #68]	(32ea04 <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x48>)
  32e9c0:	4f11      	ldr	r7, [pc, #68]	(32ea08 <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x4c>)
  32e9c2:	1c05      	adds	r5, r0, #0
  32e9c4:	447e      	add	r6, pc
  32e9c6:	59f3      	ldr	r3, [r6, r7]
  32e9c8:	681c      	ldr	r4, [r3, #0]
  32e9ca:	685b      	ldr	r3, [r3, #4]
  32e9cc:	429c      	cmp	r4, r3
  32e9ce:	d10a      	bne.n	32e9e6 <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x2a>
  32e9d0:	e016      	b.n	32ea00 <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x44>
  32e9d2:	6823      	ldr	r3, [r4, #0]
  32e9d4:	3404      	adds	r4, #4
  32e9d6:	600b      	str	r3, [r1, #0]
  32e9d8:	686b      	ldr	r3, [r5, #4]
  32e9da:	3304      	adds	r3, #4
  32e9dc:	606b      	str	r3, [r5, #4]
  32e9de:	59f3      	ldr	r3, [r6, r7]
  32e9e0:	685b      	ldr	r3, [r3, #4]
  32e9e2:	429c      	cmp	r4, r3
  32e9e4:	d00c      	beq.n	32ea00 <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x44>
  32e9e6:	6869      	ldr	r1, [r5, #4]
  32e9e8:	68ab      	ldr	r3, [r5, #8]
  32e9ea:	4299      	cmp	r1, r3
  32e9ec:	d1f1      	bne.n	32e9d2 <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x16>
  32e9ee:	1c22      	adds	r2, r4, #0
  32e9f0:	1c28      	adds	r0, r5, #0
  32e9f2:	f7ff ff31 	bl	32e858 <_ZNSt6vectorIP9SpawnZone13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.6>
  32e9f6:	59f3      	ldr	r3, [r6, r7]
  32e9f8:	3404      	adds	r4, #4
  32e9fa:	685b      	ldr	r3, [r3, #4]
  32e9fc:	429c      	cmp	r4, r3
  32e9fe:	d1f2      	bne.n	32e9e6 <_ZN9SpawnZone16GetAllSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE+0x2a>
  32ea00:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32ea02:	46c0      	nop			(mov r8, r8)
  32ea04:	003451c0 	.word	0x003451c0
  32ea08:	00001364 	.word	0x00001364
