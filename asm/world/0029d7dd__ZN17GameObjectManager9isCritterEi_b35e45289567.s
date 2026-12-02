/* _ZN17GameObjectManager9isCritterEi
 * GameObjectManager::isCritter(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55622
 * Address: 0x0029d7dd  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55622
 * Status: analysis listing
 */

0029d7dc <_ZN17GameObjectManager9isCritterEi>:
  29d7dc:	1c03      	adds	r3, r0, #0
  29d7de:	2804      	cmp	r0, #4
  29d7e0:	d003      	beq.n	29d7ea <_ZN17GameObjectManager9isCritterEi+0xe>
  29d7e2:	2000      	movs	r0, #0
  29d7e4:	2b76      	cmp	r3, #118
  29d7e6:	d000      	beq.n	29d7ea <_ZN17GameObjectManager9isCritterEi+0xe>
  29d7e8:	4770      	bx	lr
  29d7ea:	2001      	movs	r0, #1
  29d7ec:	e7fc      	b.n	29d7e8 <_ZN17GameObjectManager9isCritterEi+0xc>
