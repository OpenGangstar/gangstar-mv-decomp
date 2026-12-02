/* _ZN9SpawnZone3AddEPS_
 * SpawnZone::Add(SpawnZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67912
 * Address: 0x0032e8b1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67912
 * Status: analysis listing
 */

0032e8b0 <_ZN9SpawnZone3AddEPS_>:
  32e8b0:	b500      	push	{lr}
  32e8b2:	4b0a      	ldr	r3, [pc, #40]	(32e8dc <_ZN9SpawnZone3AddEPS_+0x2c>)
  32e8b4:	4a0a      	ldr	r2, [pc, #40]	(32e8e0 <_ZN9SpawnZone3AddEPS_+0x30>)
  32e8b6:	b083      	sub	sp, #12
  32e8b8:	447b      	add	r3, pc
  32e8ba:	9001      	str	r0, [sp, #4]
  32e8bc:	5898      	ldr	r0, [r3, r2]
  32e8be:	6841      	ldr	r1, [r0, #4]
  32e8c0:	6883      	ldr	r3, [r0, #8]
  32e8c2:	4299      	cmp	r1, r3
  32e8c4:	d006      	beq.n	32e8d4 <_ZN9SpawnZone3AddEPS_+0x24>
  32e8c6:	9b01      	ldr	r3, [sp, #4]
  32e8c8:	600b      	str	r3, [r1, #0]
  32e8ca:	6843      	ldr	r3, [r0, #4]
  32e8cc:	3304      	adds	r3, #4
  32e8ce:	6043      	str	r3, [r0, #4]
  32e8d0:	b003      	add	sp, #12
  32e8d2:	bd00      	pop	{pc}
  32e8d4:	aa01      	add	r2, sp, #4
  32e8d6:	f7ff ffbf 	bl	32e858 <_ZNSt6vectorIP9SpawnZone13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.6>
  32e8da:	e7f9      	b.n	32e8d0 <_ZN9SpawnZone3AddEPS_+0x20>
  32e8dc:	003452cc 	.word	0x003452cc
  32e8e0:	00001364 	.word	0x00001364
