/* _ZN17GameObjectManager5isCopEP11LevelObject
 * GameObjectManager::isCop(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66572
 * Address: 0x0029e581  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66572
 * Status: analysis listing
 */

0029e580 <_ZN17GameObjectManager5isCopEP11LevelObject>:
  29e580:	b510      	push	{r4, lr}
  29e582:	2300      	movs	r3, #0
  29e584:	2800      	cmp	r0, #0
  29e586:	d004      	beq.n	29e592 <_ZN17GameObjectManager5isCopEP11LevelObject+0x12>
  29e588:	f003 fb8a 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  29e58c:	f7ff f90c 	bl	29d7a8 <_ZN17GameObjectManager5isCopEi>
  29e590:	1c03      	adds	r3, r0, #0
  29e592:	1c18      	adds	r0, r3, #0
  29e594:	bd10      	pop	{r4, pc}
