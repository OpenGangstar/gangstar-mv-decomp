/* _ZNK14GameObjectList8GetFirstERK18IterationConditionbPi
 * GameObjectList::GetFirst(IterationCondition const&, bool, int*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54395
 * Address: 0x0029d561  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54395
 * Status: analysis listing
 */

0029d560 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi>:
  29d560:	b5f0      	push	{r4, r5, r6, r7, lr}
  29d562:	1c0d      	adds	r5, r1, #0
  29d564:	6841      	ldr	r1, [r0, #4]
  29d566:	1c04      	adds	r4, r0, #0
  29d568:	b083      	sub	sp, #12
  29d56a:	1c17      	adds	r7, r2, #0
  29d56c:	1c1e      	adds	r6, r3, #0
  29d56e:	2000      	movs	r0, #0
  29d570:	2900      	cmp	r1, #0
  29d572:	d00a      	beq.n	29d58a <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi+0x2a>
  29d574:	682b      	ldr	r3, [r5, #0]
  29d576:	2200      	movs	r2, #0
  29d578:	681b      	ldr	r3, [r3, #0]
  29d57a:	2e00      	cmp	r6, #0
  29d57c:	d000      	beq.n	29d580 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi+0x20>
  29d57e:	6832      	ldr	r2, [r6, #0]
  29d580:	1c28      	adds	r0, r5, #0
  29d582:	4798      	blx	r3
  29d584:	2800      	cmp	r0, #0
  29d586:	d002      	beq.n	29d58e <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi+0x2e>
  29d588:	6860      	ldr	r0, [r4, #4]
  29d58a:	b003      	add	sp, #12
  29d58c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29d58e:	6862      	ldr	r2, [r4, #4]
  29d590:	1c20      	adds	r0, r4, #0
  29d592:	1c29      	adds	r1, r5, #0
  29d594:	1c3b      	adds	r3, r7, #0
  29d596:	9600      	str	r6, [sp, #0]
  29d598:	f7ff ffca 	bl	29d530 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>
  29d59c:	e7f5      	b.n	29d58a <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi+0x2a>
