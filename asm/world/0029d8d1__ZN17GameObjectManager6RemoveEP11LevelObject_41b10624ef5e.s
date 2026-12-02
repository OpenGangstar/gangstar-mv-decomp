/* _ZN17GameObjectManager6RemoveEP11LevelObject
 * GameObjectManager::Remove(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49237
 * Address: 0x0029d8d1  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49237
 * Status: analysis listing
 */

0029d8d0 <_ZN17GameObjectManager6RemoveEP11LevelObject>:
  29d8d0:	b510      	push	{r4, lr}
  29d8d2:	6a0a      	ldr	r2, [r1, #32]
  29d8d4:	2000      	movs	r0, #0
  29d8d6:	2a00      	cmp	r2, #0
  29d8d8:	d003      	beq.n	29d8e2 <_ZN17GameObjectManager6RemoveEP11LevelObject+0x12>
  29d8da:	6813      	ldr	r3, [r2, #0]
  29d8dc:	1c10      	adds	r0, r2, #0
  29d8de:	68db      	ldr	r3, [r3, #12]
  29d8e0:	4798      	blx	r3
  29d8e2:	bd10      	pop	{r4, pc}
