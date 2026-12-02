/* _ZN17GameObjectManager5isCopEi
 * GameObjectManager::isCop(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71077
 * Address: 0x0029d7a9  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71077
 * Status: analysis listing
 */

0029d7a8 <_ZN17GameObjectManager5isCopEi>:
  29d7a8:	28ab      	cmp	r0, #171
  29d7aa:	dc03      	bgt.n	29d7b4 <_ZN17GameObjectManager5isCopEi+0xc>
  29d7ac:	28a8      	cmp	r0, #168
  29d7ae:	db0b      	blt.n	29d7c8 <_ZN17GameObjectManager5isCopEi+0x20>
  29d7b0:	2001      	movs	r0, #1
  29d7b2:	e002      	b.n	29d7ba <_ZN17GameObjectManager5isCopEi+0x12>
  29d7b4:	28be      	cmp	r0, #190
  29d7b6:	da01      	bge.n	29d7bc <_ZN17GameObjectManager5isCopEi+0x14>
  29d7b8:	2000      	movs	r0, #0
  29d7ba:	4770      	bx	lr
  29d7bc:	28bf      	cmp	r0, #191
  29d7be:	ddf7      	ble.n	29d7b0 <_ZN17GameObjectManager5isCopEi+0x8>
  29d7c0:	28c4      	cmp	r0, #196
  29d7c2:	d1f9      	bne.n	29d7b8 <_ZN17GameObjectManager5isCopEi+0x10>
  29d7c4:	2001      	movs	r0, #1
  29d7c6:	e7f8      	b.n	29d7ba <_ZN17GameObjectManager5isCopEi+0x12>
  29d7c8:	283b      	cmp	r0, #59
  29d7ca:	dbf5      	blt.n	29d7b8 <_ZN17GameObjectManager5isCopEi+0x10>
  29d7cc:	283d      	cmp	r0, #61
  29d7ce:	ddef      	ble.n	29d7b0 <_ZN17GameObjectManager5isCopEi+0x8>
  29d7d0:	385a      	subs	r0, #90
  29d7d2:	2802      	cmp	r0, #2
  29d7d4:	d8f0      	bhi.n	29d7b8 <_ZN17GameObjectManager5isCopEi+0x10>
  29d7d6:	2001      	movs	r0, #1
  29d7d8:	e7ef      	b.n	29d7ba <_ZN17GameObjectManager5isCopEi+0x12>
