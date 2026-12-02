/* _ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib
 * GameObjectList::FillList(IterationCondition const&, int, LevelObject**, int&, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46320
 * Address: 0x0029d5a1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46320
 * Status: analysis listing
 */

0029d5a0 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib>:
  29d5a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  29d5a2:	4657      	mov	r7, sl
  29d5a4:	464e      	mov	r6, r9
  29d5a6:	4645      	mov	r5, r8
  29d5a8:	b4e0      	push	{r5, r6, r7}
  29d5aa:	b084      	sub	sp, #16
  29d5ac:	1c1d      	adds	r5, r3, #0
  29d5ae:	ab0c      	add	r3, sp, #48
  29d5b0:	cb10      	ldmia	r3!, {r4}
  29d5b2:	ae03      	add	r6, sp, #12
  29d5b4:	4691      	mov	r9, r2
  29d5b6:	781f      	ldrb	r7, [r3, #0]
  29d5b8:	2300      	movs	r3, #0
  29d5ba:	6023      	str	r3, [r4, #0]
  29d5bc:	1c3a      	adds	r2, r7, #0
  29d5be:	1c33      	adds	r3, r6, #0
  29d5c0:	4682      	mov	sl, r0
  29d5c2:	4688      	mov	r8, r1
  29d5c4:	f7ff ffcc 	bl	29d560 <_ZNK14GameObjectList8GetFirstERK18IterationConditionbPi>
  29d5c8:	1e02      	subs	r2, r0, #0
  29d5ca:	d014      	beq.n	29d5f6 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x56>
  29d5cc:	e00e      	b.n	29d5ec <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x4c>
  29d5ce:	2d00      	cmp	r5, #0
  29d5d0:	d002      	beq.n	29d5d8 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x38>
  29d5d2:	009b      	lsls	r3, r3, #2
  29d5d4:	515a      	str	r2, [r3, r5]
  29d5d6:	6823      	ldr	r3, [r4, #0]
  29d5d8:	3301      	adds	r3, #1
  29d5da:	6023      	str	r3, [r4, #0]
  29d5dc:	4650      	mov	r0, sl
  29d5de:	4641      	mov	r1, r8
  29d5e0:	1c3b      	adds	r3, r7, #0
  29d5e2:	9600      	str	r6, [sp, #0]
  29d5e4:	f7ff ffa4 	bl	29d530 <_ZNK14GameObjectList7GetNextERK18IterationConditionPK11LevelObjectbPi>
  29d5e8:	1e02      	subs	r2, r0, #0
  29d5ea:	d004      	beq.n	29d5f6 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x56>
  29d5ec:	6823      	ldr	r3, [r4, #0]
  29d5ee:	454b      	cmp	r3, r9
  29d5f0:	d1ed      	bne.n	29d5ce <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x2e>
  29d5f2:	2000      	movs	r0, #0
  29d5f4:	e000      	b.n	29d5f8 <_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib+0x58>
  29d5f6:	2001      	movs	r0, #1
  29d5f8:	b004      	add	sp, #16
  29d5fa:	bc1c      	pop	{r2, r3, r4}
  29d5fc:	4690      	mov	r8, r2
  29d5fe:	4699      	mov	r9, r3
  29d600:	46a2      	mov	sl, r4
  29d602:	bdf0      	pop	{r4, r5, r6, r7, pc}
