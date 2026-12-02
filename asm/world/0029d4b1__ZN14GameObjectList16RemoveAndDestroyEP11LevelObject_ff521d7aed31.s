/* _ZN14GameObjectList16RemoveAndDestroyEP11LevelObject
 * GameObjectList::RemoveAndDestroy(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67560
 * Address: 0x0029d4b1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67560
 * Status: analysis listing
 */

0029d4b0 <_ZN14GameObjectList16RemoveAndDestroyEP11LevelObject>:
  29d4b0:	b570      	push	{r4, r5, r6, lr}
  29d4b2:	6803      	ldr	r3, [r0, #0]
  29d4b4:	1c0c      	adds	r4, r1, #0
  29d4b6:	68db      	ldr	r3, [r3, #12]
  29d4b8:	4798      	blx	r3
  29d4ba:	1c05      	adds	r5, r0, #0
  29d4bc:	2c00      	cmp	r4, #0
  29d4be:	d003      	beq.n	29d4c8 <_ZN14GameObjectList16RemoveAndDestroyEP11LevelObject+0x18>
  29d4c0:	6823      	ldr	r3, [r4, #0]
  29d4c2:	1c20      	adds	r0, r4, #0
  29d4c4:	691b      	ldr	r3, [r3, #16]
  29d4c6:	4798      	blx	r3
  29d4c8:	1c28      	adds	r0, r5, #0
  29d4ca:	bd70      	pop	{r4, r5, r6, pc}
