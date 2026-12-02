/* _ZN17GameObjectManager5isCopEPK9Character
 * GameObjectManager::isCop(Character const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56885
 * Address: 0x0029e599  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56885
 * Status: analysis listing
 */

0029e598 <_ZN17GameObjectManager5isCopEPK9Character>:
  29e598:	b510      	push	{r4, lr}
  29e59a:	2300      	movs	r3, #0
  29e59c:	2800      	cmp	r0, #0
  29e59e:	d004      	beq.n	29e5aa <_ZN17GameObjectManager5isCopEPK9Character+0x12>
  29e5a0:	f001 f896 	bl	29f6d0 <_ZNK11LevelObject11GetMetatypeEv>
  29e5a4:	f7ff f900 	bl	29d7a8 <_ZN17GameObjectManager5isCopEi>
  29e5a8:	1c03      	adds	r3, r0, #0
  29e5aa:	1c18      	adds	r0, r3, #0
  29e5ac:	bd10      	pop	{r4, pc}
