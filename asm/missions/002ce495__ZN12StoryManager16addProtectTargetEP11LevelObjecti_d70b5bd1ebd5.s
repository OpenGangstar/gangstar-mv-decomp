/* _ZN12StoryManager16addProtectTargetEP11LevelObjecti
 * StoryManager::addProtectTarget(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59744
 * Address: 0x002ce495  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59744
 * Status: analysis listing
 */

002ce494 <_ZN12StoryManager16addProtectTargetEP11LevelObjecti>:
  2ce494:	b530      	push	{r4, r5, lr}
  2ce496:	b083      	sub	sp, #12
  2ce498:	9100      	str	r1, [sp, #0]
  2ce49a:	9201      	str	r2, [sp, #4]
  2ce49c:	6a84      	ldr	r4, [r0, #40]
  2ce49e:	6ac5      	ldr	r5, [r0, #44]
  2ce4a0:	42ac      	cmp	r4, r5
  2ce4a2:	d006      	beq.n	2ce4b2 <_ZN12StoryManager16addProtectTargetEP11LevelObjecti+0x1e>
  2ce4a4:	6021      	str	r1, [r4, #0]
  2ce4a6:	6062      	str	r2, [r4, #4]
  2ce4a8:	6a83      	ldr	r3, [r0, #40]
  2ce4aa:	3308      	adds	r3, #8
  2ce4ac:	6283      	str	r3, [r0, #40]
  2ce4ae:	b003      	add	sp, #12
  2ce4b0:	bd30      	pop	{r4, r5, pc}
  2ce4b2:	3024      	adds	r0, #36
  2ce4b4:	1c21      	adds	r1, r4, #0
  2ce4b6:	466a      	mov	r2, sp
  2ce4b8:	f7ff ffa6 	bl	2ce408 <_ZNSt6vectorISt4pairIP11LevelObjectiE13GameAllocatorIS3_EE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.1>
  2ce4bc:	e7f7      	b.n	2ce4ae <_ZN12StoryManager16addProtectTargetEP11LevelObjecti+0x1a>
