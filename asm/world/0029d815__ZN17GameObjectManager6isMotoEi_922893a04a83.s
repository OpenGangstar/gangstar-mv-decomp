/* _ZN17GameObjectManager6isMotoEi
 * GameObjectManager::isMoto(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50893
 * Address: 0x0029d815  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50893
 * Status: analysis listing
 */

0029d814 <_ZN17GameObjectManager6isMotoEi>:
  29d814:	1c03      	adds	r3, r0, #0
  29d816:	284b      	cmp	r0, #75
  29d818:	d005      	beq.n	29d826 <_ZN17GameObjectManager6isMotoEi+0x12>
  29d81a:	2889      	cmp	r0, #137
  29d81c:	d003      	beq.n	29d826 <_ZN17GameObjectManager6isMotoEi+0x12>
  29d81e:	2000      	movs	r0, #0
  29d820:	2b42      	cmp	r3, #66
  29d822:	d000      	beq.n	29d826 <_ZN17GameObjectManager6isMotoEi+0x12>
  29d824:	4770      	bx	lr
  29d826:	2001      	movs	r0, #1
  29d828:	e7fc      	b.n	29d824 <_ZN17GameObjectManager6isMotoEi+0x10>
