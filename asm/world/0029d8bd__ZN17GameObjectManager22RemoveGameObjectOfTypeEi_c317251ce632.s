/* _ZN17GameObjectManager22RemoveGameObjectOfTypeEi
 * GameObjectManager::RemoveGameObjectOfType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54326
 * Address: 0x0029d8bd  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54326
 * Status: analysis listing
 */

0029d8bc <_ZN17GameObjectManager22RemoveGameObjectOfTypeEi>:
  29d8bc:	4b03      	ldr	r3, [pc, #12]	(29d8cc <_ZN17GameObjectManager22RemoveGameObjectOfTypeEi+0x10>)
  29d8be:	0089      	lsls	r1, r1, #2
  29d8c0:	58c3      	ldr	r3, [r0, r3]
  29d8c2:	1859      	adds	r1, r3, r1
  29d8c4:	680b      	ldr	r3, [r1, #0]
  29d8c6:	3b01      	subs	r3, #1
  29d8c8:	600b      	str	r3, [r1, #0]
  29d8ca:	4770      	bx	lr
  29d8cc:	00000414 	.word	0x00000414
