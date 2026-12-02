/* _ZN12StoryManager18removeEscapeTargetEPK11LevelObject
 * StoryManager::removeEscapeTarget(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53757
 * Address: 0x002ce541  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53757
 * Status: analysis listing
 */

002ce540 <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject>:
  2ce540:	b570      	push	{r4, r5, r6, lr}
  2ce542:	1c04      	adds	r4, r0, #0
  2ce544:	69e5      	ldr	r5, [r4, #28]
  2ce546:	6980      	ldr	r0, [r0, #24]
  2ce548:	42a8      	cmp	r0, r5
  2ce54a:	d103      	bne.n	2ce554 <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0x14>
  2ce54c:	e00f      	b.n	2ce56e <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0x2e>
  2ce54e:	3008      	adds	r0, #8
  2ce550:	42a8      	cmp	r0, r5
  2ce552:	d00c      	beq.n	2ce56e <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0x2e>
  2ce554:	6803      	ldr	r3, [r0, #0]
  2ce556:	428b      	cmp	r3, r1
  2ce558:	d1f9      	bne.n	2ce54e <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0xe>
  2ce55a:	1c01      	adds	r1, r0, #0
  2ce55c:	3108      	adds	r1, #8
  2ce55e:	42a9      	cmp	r1, r5
  2ce560:	d003      	beq.n	2ce56a <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0x2a>
  2ce562:	1a6a      	subs	r2, r5, r1
  2ce564:	2a00      	cmp	r2, #0
  2ce566:	d103      	bne.n	2ce570 <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0x30>
  2ce568:	1c29      	adds	r1, r5, #0
  2ce56a:	3908      	subs	r1, #8
  2ce56c:	61e1      	str	r1, [r4, #28]
  2ce56e:	bd70      	pop	{r4, r5, r6, pc}
  2ce570:	f7af efe2 	blx	27e538 <_stack+0x1fe538>
  2ce574:	69e1      	ldr	r1, [r4, #28]
  2ce576:	e7f8      	b.n	2ce56a <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject+0x2a>
