/* _ZN17GameObjectManager6isBoatEi
 * GameObjectManager::isBoat(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58267
 * Address: 0x0029d7f1  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58267
 * Status: analysis listing
 */

0029d7f0 <_ZN17GameObjectManager6isBoatEi>:
  29d7f0:	2860      	cmp	r0, #96
  29d7f2:	d00c      	beq.n	29d80e <_ZN17GameObjectManager6isBoatEi+0x1e>
  29d7f4:	2860      	cmp	r0, #96
  29d7f6:	dd07      	ble.n	29d808 <_ZN17GameObjectManager6isBoatEi+0x18>
  29d7f8:	28c1      	cmp	r0, #193
  29d7fa:	d008      	beq.n	29d80e <_ZN17GameObjectManager6isBoatEi+0x1e>
  29d7fc:	28fd      	cmp	r0, #253
  29d7fe:	d006      	beq.n	29d80e <_ZN17GameObjectManager6isBoatEi+0x1e>
  29d800:	28b8      	cmp	r0, #184
  29d802:	d004      	beq.n	29d80e <_ZN17GameObjectManager6isBoatEi+0x1e>
  29d804:	2000      	movs	r0, #0
  29d806:	4770      	bx	lr
  29d808:	383a      	subs	r0, #58
  29d80a:	2801      	cmp	r0, #1
  29d80c:	d8fa      	bhi.n	29d804 <_ZN17GameObjectManager6isBoatEi+0x14>
  29d80e:	2001      	movs	r0, #1
  29d810:	e7f9      	b.n	29d806 <_ZN17GameObjectManager6isBoatEi+0x16>
