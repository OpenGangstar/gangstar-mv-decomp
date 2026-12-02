/* _ZNK14GameObjectList9ForEachIfER15ForEachFunctionRK18IterationConditionb
 * GameObjectList::ForEachIf(ForEachFunction&, IterationCondition const&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52593
 * Address: 0x0029d625  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52593
 * Status: analysis listing
 */

0029d624 <_ZNK14GameObjectList9ForEachIfER15ForEachFunctionRK18IterationConditionb>:
  29d624:	b5f0      	push	{r4, r5, r6, r7, lr}
  29d626:	4657      	mov	r7, sl
  29d628:	4646      	mov	r6, r8
  29d62a:	b4c0      	push	{r6, r7}
  29d62c:	1c1e      	adds	r6, r3, #0
  29d62e:	b085      	sub	sp, #20
  29d630:	1c0d      	adds	r5, r1, #0
  29d632:	1c17      	adds	r7, r2, #0
  29d634:	2300      	movs	r3, #0
  29d636:	1c11      	adds	r1, r2, #0
  29d638:	1c32      	adds	r2, r6, #0
  29d63a:	4680      	mov	r8, r0
  29d63c:	9303      	str	r3, [sp, #12]
  29d63e:	f7ff ff8f 	bl	29d560 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi>
  29d642:	1e04      	subs	r4, r0, #0
  29d644:	d011      	beq.n	29d66a <_ZNK14GameObjectList9ForEachIfER15ForEachFunctionRK18IterationConditionb+0x46>
  29d646:	ab03      	add	r3, sp, #12
  29d648:	469a      	mov	sl, r3
  29d64a:	682b      	ldr	r3, [r5, #0]
  29d64c:	1c21      	adds	r1, r4, #0
  29d64e:	1c28      	adds	r0, r5, #0
  29d650:	681b      	ldr	r3, [r3, #0]
  29d652:	9a03      	ldr	r2, [sp, #12]
  29d654:	4798      	blx	r3
  29d656:	4653      	mov	r3, sl
  29d658:	9300      	str	r3, [sp, #0]
  29d65a:	1c22      	adds	r2, r4, #0
  29d65c:	4640      	mov	r0, r8
  29d65e:	1c39      	adds	r1, r7, #0
  29d660:	1c33      	adds	r3, r6, #0
  29d662:	f7ff ff65 	bl	29d530 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>
  29d666:	1e04      	subs	r4, r0, #0
  29d668:	d1ef      	bne.n	29d64a <_ZNK14GameObjectList9ForEachIfER15ForEachFunctionRK18IterationConditionb+0x26>
  29d66a:	b005      	add	sp, #20
  29d66c:	bc0c      	pop	{r2, r3}
  29d66e:	4690      	mov	r8, r2
  29d670:	469a      	mov	sl, r3
  29d672:	bdf0      	pop	{r4, r5, r6, r7, pc}
