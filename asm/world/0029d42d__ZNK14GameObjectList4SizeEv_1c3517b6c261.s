/* _ZNK14GameObjectList4SizeEv
 * GameObjectList::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46996
 * Address: 0x0029d42d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46996
 * Status: analysis listing
 */

0029d42c <_ZNK14GameObjectList4SizeEv>:
  29d42c:	6843      	ldr	r3, [r0, #4]
  29d42e:	2000      	movs	r0, #0
  29d430:	2b00      	cmp	r3, #0
  29d432:	d003      	beq.n	29d43c <_ZNK14GameObjectList4SizeEv+0x10>
  29d434:	68db      	ldr	r3, [r3, #12]
  29d436:	3001      	adds	r0, #1
  29d438:	2b00      	cmp	r3, #0
  29d43a:	d1fb      	bne.n	29d434 <_ZNK14GameObjectList4SizeEv+0x8>
  29d43c:	4770      	bx	lr
