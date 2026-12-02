/* _ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi
 * GameObjectList::GetNext(IterationCondition const&, LevelObject const*, bool, int*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70504
 * Address: 0x0029d531  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70504
 * Status: analysis listing
 */

0029d530 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>:
  29d530:	b570      	push	{r4, r5, r6, lr}
  29d532:	68d4      	ldr	r4, [r2, #12]
  29d534:	1c0d      	adds	r5, r1, #0
  29d536:	9e04      	ldr	r6, [sp, #16]
  29d538:	2c00      	cmp	r4, #0
  29d53a:	d103      	bne.n	29d544 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x14>
  29d53c:	e00d      	b.n	29d55a <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x2a>
  29d53e:	68e4      	ldr	r4, [r4, #12]
  29d540:	2c00      	cmp	r4, #0
  29d542:	d00a      	beq.n	29d55a <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x2a>
  29d544:	682b      	ldr	r3, [r5, #0]
  29d546:	2200      	movs	r2, #0
  29d548:	681b      	ldr	r3, [r3, #0]
  29d54a:	2e00      	cmp	r6, #0
  29d54c:	d000      	beq.n	29d550 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0x20>
  29d54e:	6832      	ldr	r2, [r6, #0]
  29d550:	1c28      	adds	r0, r5, #0
  29d552:	1c21      	adds	r1, r4, #0
  29d554:	4798      	blx	r3
  29d556:	2800      	cmp	r0, #0
  29d558:	d0f1      	beq.n	29d53e <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi+0xe>
  29d55a:	1c20      	adds	r0, r4, #0
  29d55c:	bd70      	pop	{r4, r5, r6, pc}
