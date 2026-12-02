/* _ZN14GameObjectList3AddEP11LevelObjectb
 * GameObjectList::Add(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62988
 * Address: 0x0029d45d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62988
 * Status: analysis listing
 */

0029d45c <_ZN14GameObjectList3AddEP11LevelObjectb>:
  29d45c:	b510      	push	{r4, lr}
  29d45e:	6843      	ldr	r3, [r0, #4]
  29d460:	2b00      	cmp	r3, #0
  29d462:	d003      	beq.n	29d46c <_ZN14GameObjectList3AddEP11LevelObjectb+0x10>
  29d464:	6882      	ldr	r2, [r0, #8]
  29d466:	f7ff ffeb 	bl	29d440 <_ZN14GameObjectList11InsertAfterEP11LevelObjectS1_>
  29d46a:	bd10      	pop	{r4, pc}
  29d46c:	6041      	str	r1, [r0, #4]
  29d46e:	6081      	str	r1, [r0, #8]
  29d470:	6208      	str	r0, [r1, #32]
  29d472:	e7fa      	b.n	29d46a <_ZN14GameObjectList3AddEP11LevelObjectb+0xe>
