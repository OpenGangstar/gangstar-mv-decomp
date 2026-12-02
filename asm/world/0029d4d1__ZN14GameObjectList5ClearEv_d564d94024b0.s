/* _ZN14GameObjectList5ClearEv
 * GameObjectList::Clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48661
 * Address: 0x0029d4d1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48661
 * Status: analysis listing
 */

0029d4d0 <_ZN14GameObjectList5ClearEv>:
  29d4d0:	b570      	push	{r4, r5, r6, lr}
  29d4d2:	1c05      	adds	r5, r0, #0
  29d4d4:	f7ff fffa 	bl	29d4cc <_ZNK14GameObjectList8GetFirstEv>
  29d4d8:	2800      	cmp	r0, #0
  29d4da:	d005      	beq.n	29d4e8 <_ZN14GameObjectList5ClearEv+0x18>
  29d4dc:	6803      	ldr	r3, [r0, #0]
  29d4de:	68c4      	ldr	r4, [r0, #12]
  29d4e0:	691b      	ldr	r3, [r3, #16]
  29d4e2:	4798      	blx	r3
  29d4e4:	1e20      	subs	r0, r4, #0
  29d4e6:	d1f9      	bne.n	29d4dc <_ZN14GameObjectList5ClearEv+0xc>
  29d4e8:	2300      	movs	r3, #0
  29d4ea:	606b      	str	r3, [r5, #4]
  29d4ec:	60ab      	str	r3, [r5, #8]
  29d4ee:	bd70      	pop	{r4, r5, r6, pc}
