/* _ZN17GameObjectManager13getObjectListEi
 * GameObjectManager::getObjectList(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65003
 * Address: 0x0029d919  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65003
 * Status: analysis listing
 */

0029d918 <_ZN17GameObjectManager13getObjectListEi>:
  29d918:	2283      	movs	r2, #131
  29d91a:	00d2      	lsls	r2, r2, #3
  29d91c:	1c03      	adds	r3, r0, #0
  29d91e:	1880      	adds	r0, r0, r2
  29d920:	2900      	cmp	r1, #0
  29d922:	d003      	beq.n	29d92c <_ZN17GameObjectManager13getObjectListEi+0x14>
  29d924:	3218      	adds	r2, #24
  29d926:	1898      	adds	r0, r3, r2
  29d928:	2902      	cmp	r1, #2
  29d92a:	d000      	beq.n	29d92e <_ZN17GameObjectManager13getObjectListEi+0x16>
  29d92c:	4770      	bx	lr
  29d92e:	3a0c      	subs	r2, #12
  29d930:	1898      	adds	r0, r3, r2
  29d932:	e7fb      	b.n	29d92c <_ZN17GameObjectManager13getObjectListEi+0x14>
