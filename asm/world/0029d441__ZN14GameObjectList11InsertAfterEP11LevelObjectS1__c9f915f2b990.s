/* _ZN14GameObjectList11InsertAfterEP11LevelObjectS1_
 * GameObjectList::InsertAfter(LevelObject*, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56371
 * Address: 0x0029d441  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56371
 * Status: analysis listing
 */

0029d440 <_ZN14GameObjectList11InsertAfterEP11LevelObjectS1_>:
  29d440:	68d3      	ldr	r3, [r2, #12]
  29d442:	2b00      	cmp	r3, #0
  29d444:	d001      	beq.n	29d44a <_ZN14GameObjectList11InsertAfterEP11LevelObjectS1_+0xa>
  29d446:	6099      	str	r1, [r3, #8]
  29d448:	60cb      	str	r3, [r1, #12]
  29d44a:	60d1      	str	r1, [r2, #12]
  29d44c:	608a      	str	r2, [r1, #8]
  29d44e:	6883      	ldr	r3, [r0, #8]
  29d450:	4293      	cmp	r3, r2
  29d452:	d001      	beq.n	29d458 <_ZN14GameObjectList11InsertAfterEP11LevelObjectS1_+0x18>
  29d454:	6208      	str	r0, [r1, #32]
  29d456:	4770      	bx	lr
  29d458:	6081      	str	r1, [r0, #8]
  29d45a:	e7fb      	b.n	29d454 <_ZN14GameObjectList11InsertAfterEP11LevelObjectS1_+0x14>
