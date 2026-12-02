/* _ZN12StoryManager15removeHitTargetEP11LevelObject
 * StoryManager::removeHitTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71009
 * Address: 0x002ce579  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71009
 * Status: analysis listing
 */

002ce578 <_ZN12StoryManager15removeHitTargetEP11LevelObject>:
  2ce578:	b570      	push	{r4, r5, r6, lr}
  2ce57a:	1c04      	adds	r4, r0, #0
  2ce57c:	6925      	ldr	r5, [r4, #16]
  2ce57e:	68c0      	ldr	r0, [r0, #12]
  2ce580:	42a8      	cmp	r0, r5
  2ce582:	d103      	bne.n	2ce58c <_ZN12StoryManager15removeHitTargetEP11LevelObject+0x14>
  2ce584:	e00e      	b.n	2ce5a4 <_ZN12StoryManager15removeHitTargetEP11LevelObject+0x2c>
  2ce586:	3004      	adds	r0, #4
  2ce588:	42a8      	cmp	r0, r5
  2ce58a:	d00b      	beq.n	2ce5a4 <_ZN12StoryManager15removeHitTargetEP11LevelObject+0x2c>
  2ce58c:	6803      	ldr	r3, [r0, #0]
  2ce58e:	428b      	cmp	r3, r1
  2ce590:	d1f9      	bne.n	2ce586 <_ZN12StoryManager15removeHitTargetEP11LevelObject+0xe>
  2ce592:	1d01      	adds	r1, r0, #4
  2ce594:	42a9      	cmp	r1, r5
  2ce596:	d003      	beq.n	2ce5a0 <_ZN12StoryManager15removeHitTargetEP11LevelObject+0x28>
  2ce598:	1a6a      	subs	r2, r5, r1
  2ce59a:	2a00      	cmp	r2, #0
  2ce59c:	d103      	bne.n	2ce5a6 <_ZN12StoryManager15removeHitTargetEP11LevelObject+0x2e>
  2ce59e:	1c29      	adds	r1, r5, #0
  2ce5a0:	3904      	subs	r1, #4
  2ce5a2:	6121      	str	r1, [r4, #16]
  2ce5a4:	bd70      	pop	{r4, r5, r6, pc}
  2ce5a6:	f7af efc8 	blx	27e538 <_stack+0x1fe538>
  2ce5aa:	6921      	ldr	r1, [r4, #16]
  2ce5ac:	e7f8      	b.n	2ce5a0 <_ZN12StoryManager15removeHitTargetEP11LevelObject+0x28>
