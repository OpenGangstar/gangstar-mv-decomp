/* _ZN12StoryManager15addEscapeTargetEP11LevelObjecti
 * StoryManager::addEscapeTarget(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52329
 * Address: 0x002ce469  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52329
 * Status: analysis listing
 */

002ce468 <_ZN12StoryManager15addEscapeTargetEP11LevelObjecti>:
  2ce468:	b530      	push	{r4, r5, lr}
  2ce46a:	b083      	sub	sp, #12
  2ce46c:	9100      	str	r1, [sp, #0]
  2ce46e:	9201      	str	r2, [sp, #4]
  2ce470:	69c4      	ldr	r4, [r0, #28]
  2ce472:	6a05      	ldr	r5, [r0, #32]
  2ce474:	42ac      	cmp	r4, r5
  2ce476:	d006      	beq.n	2ce486 <_ZN12StoryManager15addEscapeTargetEP11LevelObjecti+0x1e>
  2ce478:	6021      	str	r1, [r4, #0]
  2ce47a:	6062      	str	r2, [r4, #4]
  2ce47c:	69c3      	ldr	r3, [r0, #28]
  2ce47e:	3308      	adds	r3, #8
  2ce480:	61c3      	str	r3, [r0, #28]
  2ce482:	b003      	add	sp, #12
  2ce484:	bd30      	pop	{r4, r5, pc}
  2ce486:	3018      	adds	r0, #24
  2ce488:	1c21      	adds	r1, r4, #0
  2ce48a:	466a      	mov	r2, sp
  2ce48c:	f7ff ffbc 	bl	2ce408 <_ZNSt6vectorISt4pairIP11LevelObjectiE13GameAllocatorIS3_EE18_M_insert_overflowEPS3_RKS3_RKSt11__true_typejb.clone.1>
  2ce490:	e7f7      	b.n	2ce482 <_ZN12StoryManager15addEscapeTargetEP11LevelObjecti+0x1a>
