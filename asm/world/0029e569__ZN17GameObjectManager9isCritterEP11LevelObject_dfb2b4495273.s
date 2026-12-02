/* _ZN17GameObjectManager9isCritterEP11LevelObject
 * GameObjectManager::isCritter(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58553
 * Address: 0x0029e569  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58553
 * Status: analysis listing
 */

0029e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>:
  29e568:	b510      	push	{r4, lr}
  29e56a:	2300      	movs	r3, #0
  29e56c:	2800      	cmp	r0, #0
  29e56e:	d004      	beq.n	29e57a <_ZN17GameObjectManager9isCritterEP11LevelObject+0x12>
  29e570:	f003 fb96 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  29e574:	f7ff f932 	bl	29d7dc <_ZN17GameObjectManager9isCritterEi>
  29e578:	1c03      	adds	r3, r0, #0
  29e57a:	1c18      	adds	r0, r3, #0
  29e57c:	bd10      	pop	{r4, pc}
