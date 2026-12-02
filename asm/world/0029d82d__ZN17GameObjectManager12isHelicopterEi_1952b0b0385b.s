/* _ZN17GameObjectManager12isHelicopterEi
 * GameObjectManager::isHelicopter(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72096
 * Address: 0x0029d82d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72096
 * Status: analysis listing
 */

0029d82c <_ZN17GameObjectManager12isHelicopterEi>:
  29d82c:	1c03      	adds	r3, r0, #0
  29d82e:	283e      	cmp	r0, #62
  29d830:	d003      	beq.n	29d83a <_ZN17GameObjectManager12isHelicopterEi+0xe>
  29d832:	2000      	movs	r0, #0
  29d834:	2b81      	cmp	r3, #129
  29d836:	d000      	beq.n	29d83a <_ZN17GameObjectManager12isHelicopterEi+0xe>
  29d838:	4770      	bx	lr
  29d83a:	2001      	movs	r0, #1
  29d83c:	e7fc      	b.n	29d838 <_ZN17GameObjectManager12isHelicopterEi+0xc>
