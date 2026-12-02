/* _ZN12StoryManager12addHitTargetEP11LevelObject
 * StoryManager::addHitTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65962
 * Address: 0x002ce5b1  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65962
 * Status: analysis listing
 */

002ce5b0 <_ZN12StoryManager12addHitTargetEP11LevelObject>:
  2ce5b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ce5b2:	4647      	mov	r7, r8
  2ce5b4:	b480      	push	{r7}
  2ce5b6:	6905      	ldr	r5, [r0, #16]
  2ce5b8:	6943      	ldr	r3, [r0, #20]
  2ce5ba:	1c04      	adds	r4, r0, #0
  2ce5bc:	1c0e      	adds	r6, r1, #0
  2ce5be:	429d      	cmp	r5, r3
  2ce5c0:	d006      	beq.n	2ce5d0 <_ZN12StoryManager12addHitTargetEP11LevelObject+0x20>
  2ce5c2:	6029      	str	r1, [r5, #0]
  2ce5c4:	6903      	ldr	r3, [r0, #16]
  2ce5c6:	3304      	adds	r3, #4
  2ce5c8:	6103      	str	r3, [r0, #16]
  2ce5ca:	bc04      	pop	{r2}
  2ce5cc:	4690      	mov	r8, r2
  2ce5ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ce5d0:	68c3      	ldr	r3, [r0, #12]
  2ce5d2:	2201      	movs	r2, #1
  2ce5d4:	1aeb      	subs	r3, r5, r3
  2ce5d6:	109b      	asrs	r3, r3, #2
  2ce5d8:	2b00      	cmp	r3, #0
  2ce5da:	d000      	beq.n	2ce5de <_ZN12StoryManager12addHitTargetEP11LevelObject+0x2e>
  2ce5dc:	1c1a      	adds	r2, r3, #0
  2ce5de:	18d3      	adds	r3, r2, r3
  2ce5e0:	009b      	lsls	r3, r3, #2
  2ce5e2:	1c18      	adds	r0, r3, #0
  2ce5e4:	4698      	mov	r8, r3
  2ce5e6:	f7b3 f85f 	bl	2816a8 <_Z11CustomAllocj>
  2ce5ea:	68e1      	ldr	r1, [r4, #12]
  2ce5ec:	1c07      	adds	r7, r0, #0
  2ce5ee:	1a6d      	subs	r5, r5, r1
  2ce5f0:	2d00      	cmp	r5, #0
  2ce5f2:	d003      	beq.n	2ce5fc <_ZN12StoryManager12addHitTargetEP11LevelObject+0x4c>
  2ce5f4:	1c2a      	adds	r2, r5, #0
  2ce5f6:	f7af efa0 	blx	27e538 <_stack+0x1fe538>
  2ce5fa:	1940      	adds	r0, r0, r5
  2ce5fc:	1c05      	adds	r5, r0, #0
  2ce5fe:	c540      	stmia	r5!, {r6}
  2ce600:	68e0      	ldr	r0, [r4, #12]
  2ce602:	2100      	movs	r1, #0
  2ce604:	f7b2 fed8 	bl	2813b8 <_Z10CustomFreePvi>
  2ce608:	60e7      	str	r7, [r4, #12]
  2ce60a:	4447      	add	r7, r8
  2ce60c:	6125      	str	r5, [r4, #16]
  2ce60e:	6167      	str	r7, [r4, #20]
  2ce610:	e7db      	b.n	2ce5ca <_ZN12StoryManager12addHitTargetEP11LevelObject+0x1a>
