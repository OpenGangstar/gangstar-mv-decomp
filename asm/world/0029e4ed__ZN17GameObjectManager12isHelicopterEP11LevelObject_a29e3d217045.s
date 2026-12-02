/* _ZN17GameObjectManager12isHelicopterEP11LevelObject
 * GameObjectManager::isHelicopter(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70920
 * Address: 0x0029e4ed  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70920
 * Status: analysis listing
 */

0029e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>:
  29e4ec:	b510      	push	{r4, lr}
  29e4ee:	2300      	movs	r3, #0
  29e4f0:	2800      	cmp	r0, #0
  29e4f2:	d004      	beq.n	29e4fe <_ZN17GameObjectManager12isHelicopterEP11LevelObject+0x12>
  29e4f4:	f003 fbd4 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  29e4f8:	f7ff f998 	bl	29d82c <_ZN17GameObjectManager12isHelicopterEi>
  29e4fc:	1c03      	adds	r3, r0, #0
  29e4fe:	1c18      	adds	r0, r3, #0
  29e500:	bd10      	pop	{r4, pc}
