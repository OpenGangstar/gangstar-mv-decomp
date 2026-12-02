/* _ZN12StoryManager19removeProtectTargetEP11LevelObject
 * StoryManager::removeProtectTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69120
 * Address: 0x002ce509  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69120
 * Status: analysis listing
 */

002ce508 <_ZN12StoryManager19removeProtectTargetEP11LevelObject>:
  2ce508:	b570      	push	{r4, r5, r6, lr}
  2ce50a:	1c04      	adds	r4, r0, #0
  2ce50c:	6aa5      	ldr	r5, [r4, #40]
  2ce50e:	6a40      	ldr	r0, [r0, #36]
  2ce510:	42a8      	cmp	r0, r5
  2ce512:	d103      	bne.n	2ce51c <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0x14>
  2ce514:	e00f      	b.n	2ce536 <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0x2e>
  2ce516:	3008      	adds	r0, #8
  2ce518:	42a8      	cmp	r0, r5
  2ce51a:	d00c      	beq.n	2ce536 <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0x2e>
  2ce51c:	6803      	ldr	r3, [r0, #0]
  2ce51e:	428b      	cmp	r3, r1
  2ce520:	d1f9      	bne.n	2ce516 <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0xe>
  2ce522:	1c01      	adds	r1, r0, #0
  2ce524:	3108      	adds	r1, #8
  2ce526:	42a9      	cmp	r1, r5
  2ce528:	d003      	beq.n	2ce532 <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0x2a>
  2ce52a:	1a6a      	subs	r2, r5, r1
  2ce52c:	2a00      	cmp	r2, #0
  2ce52e:	d103      	bne.n	2ce538 <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0x30>
  2ce530:	1c29      	adds	r1, r5, #0
  2ce532:	3908      	subs	r1, #8
  2ce534:	62a1      	str	r1, [r4, #40]
  2ce536:	bd70      	pop	{r4, r5, r6, pc}
  2ce538:	f7af effe 	blx	27e538 <_stack+0x1fe538>
  2ce53c:	6aa1      	ldr	r1, [r4, #40]
  2ce53e:	e7f8      	b.n	2ce532 <_ZN12StoryManager19removeProtectTargetEP11LevelObject+0x2a>
