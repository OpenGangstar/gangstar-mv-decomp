/* _ZN17GameObjectManager19AddGameObjectOfTypeEi
 * GameObjectManager::AddGameObjectOfType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53728
 * Address: 0x0029d8a9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53728
 * Status: analysis listing
 */

0029d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>:
  29d8a8:	4b03      	ldr	r3, [pc, #12]	(29d8b8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi+0x10>)
  29d8aa:	0089      	lsls	r1, r1, #2
  29d8ac:	58c3      	ldr	r3, [r0, r3]
  29d8ae:	1859      	adds	r1, r3, r1
  29d8b0:	680b      	ldr	r3, [r1, #0]
  29d8b2:	3301      	adds	r3, #1
  29d8b4:	600b      	str	r3, [r1, #0]
  29d8b6:	4770      	bx	lr
  29d8b8:	00000414 	.word	0x00000414
