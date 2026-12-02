/* _ZN9SpawnZone6RemoveEPS_
 * SpawnZone::Remove(SpawnZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65533
 * Address: 0x0032e6e5  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65533
 * Status: analysis listing
 */

0032e6e4 <_ZN9SpawnZone6RemoveEPS_>:
  32e6e4:	b570      	push	{r4, r5, r6, lr}
  32e6e6:	4c0f      	ldr	r4, [pc, #60]	(32e724 <_ZN9SpawnZone6RemoveEPS_+0x40>)
  32e6e8:	4e0f      	ldr	r6, [pc, #60]	(32e728 <_ZN9SpawnZone6RemoveEPS_+0x44>)
  32e6ea:	b084      	sub	sp, #16
  32e6ec:	447c      	add	r4, pc
  32e6ee:	59a5      	ldr	r5, [r4, r6]
  32e6f0:	9001      	str	r0, [sp, #4]
  32e6f2:	ab03      	add	r3, sp, #12
  32e6f4:	6828      	ldr	r0, [r5, #0]
  32e6f6:	6869      	ldr	r1, [r5, #4]
  32e6f8:	aa01      	add	r2, sp, #4
  32e6fa:	f7fd fed7 	bl	32c4ac <_ZN9stlp_priv6__findIPP9SpawnZoneS2_EET_S4_S4_RKT0_RKSt26random_access_iterator_tag>
  32e6fe:	686b      	ldr	r3, [r5, #4]
  32e700:	4298      	cmp	r0, r3
  32e702:	d008      	beq.n	32e716 <_ZN9SpawnZone6RemoveEPS_+0x32>
  32e704:	1d01      	adds	r1, r0, #4
  32e706:	428b      	cmp	r3, r1
  32e708:	d002      	beq.n	32e710 <_ZN9SpawnZone6RemoveEPS_+0x2c>
  32e70a:	1a5a      	subs	r2, r3, r1
  32e70c:	2a00      	cmp	r2, #0
  32e70e:	d104      	bne.n	32e71a <_ZN9SpawnZone6RemoveEPS_+0x36>
  32e710:	59a2      	ldr	r2, [r4, r6]
  32e712:	3b04      	subs	r3, #4
  32e714:	6053      	str	r3, [r2, #4]
  32e716:	b004      	add	sp, #16
  32e718:	bd70      	pop	{r4, r5, r6, pc}
  32e71a:	f74f ef0e 	blx	27e538 <_stack+0x1fe538>
  32e71e:	686b      	ldr	r3, [r5, #4]
  32e720:	e7f6      	b.n	32e710 <_ZN9SpawnZone6RemoveEPS_+0x2c>
  32e722:	46c0      	nop			(mov r8, r8)
  32e724:	00345498 	.word	0x00345498
  32e728:	00001364 	.word	0x00001364
