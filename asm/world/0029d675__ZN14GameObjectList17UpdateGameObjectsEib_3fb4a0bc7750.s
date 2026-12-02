/* _ZN14GameObjectList17UpdateGameObjectsEib
 * GameObjectList::UpdateGameObjects(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49036
 * Address: 0x0029d675  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49036
 * Status: analysis listing
 */

0029d674 <_ZN14GameObjectList17UpdateGameObjectsEib>:
  29d674:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29d676:	1c0e      	adds	r6, r1, #0
  29d678:	1c15      	adds	r5, r2, #0
  29d67a:	f7ff ff27 	bl	29d4cc <_ZNK14GameObjectList8GetFirstEv>
  29d67e:	2800      	cmp	r0, #0
  29d680:	d00c      	beq.n	29d69c <_ZN14GameObjectList17UpdateGameObjectsEib+0x28>
  29d682:	27a0      	movs	r7, #160
  29d684:	e001      	b.n	29d68a <_ZN14GameObjectList17UpdateGameObjectsEib+0x16>
  29d686:	1e20      	subs	r0, r4, #0
  29d688:	d008      	beq.n	29d69c <_ZN14GameObjectList17UpdateGameObjectsEib+0x28>
  29d68a:	68c4      	ldr	r4, [r0, #12]
  29d68c:	2d00      	cmp	r5, #0
  29d68e:	d1fa      	bne.n	29d686 <_ZN14GameObjectList17UpdateGameObjectsEib+0x12>
  29d690:	6803      	ldr	r3, [r0, #0]
  29d692:	1c31      	adds	r1, r6, #0
  29d694:	59db      	ldr	r3, [r3, r7]
  29d696:	4798      	blx	r3
  29d698:	1e20      	subs	r0, r4, #0
  29d69a:	d1f6      	bne.n	29d68a <_ZN14GameObjectList17UpdateGameObjectsEib+0x16>
  29d69c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
