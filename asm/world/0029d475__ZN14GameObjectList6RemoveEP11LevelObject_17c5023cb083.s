/* _ZN14GameObjectList6RemoveEP11LevelObject
 * GameObjectList::Remove(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47962
 * Address: 0x0029d475  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47962
 * Status: analysis listing
 */

0029d474 <_ZN14GameObjectList6RemoveEP11LevelObject>:
  29d474:	b510      	push	{r4, lr}
  29d476:	68ca      	ldr	r2, [r1, #12]
  29d478:	688c      	ldr	r4, [r1, #8]
  29d47a:	1c03      	adds	r3, r0, #0
  29d47c:	1c10      	adds	r0, r2, #0
  29d47e:	2c00      	cmp	r4, #0
  29d480:	d001      	beq.n	29d486 <_ZN14GameObjectList6RemoveEP11LevelObject+0x12>
  29d482:	60e2      	str	r2, [r4, #12]
  29d484:	68ca      	ldr	r2, [r1, #12]
  29d486:	685c      	ldr	r4, [r3, #4]
  29d488:	428c      	cmp	r4, r1
  29d48a:	d00e      	beq.n	29d4aa <_ZN14GameObjectList6RemoveEP11LevelObject+0x36>
  29d48c:	2a00      	cmp	r2, #0
  29d48e:	d001      	beq.n	29d494 <_ZN14GameObjectList6RemoveEP11LevelObject+0x20>
  29d490:	688c      	ldr	r4, [r1, #8]
  29d492:	6094      	str	r4, [r2, #8]
  29d494:	689a      	ldr	r2, [r3, #8]
  29d496:	428a      	cmp	r2, r1
  29d498:	d004      	beq.n	29d4a4 <_ZN14GameObjectList6RemoveEP11LevelObject+0x30>
  29d49a:	2300      	movs	r3, #0
  29d49c:	608b      	str	r3, [r1, #8]
  29d49e:	60cb      	str	r3, [r1, #12]
  29d4a0:	620b      	str	r3, [r1, #32]
  29d4a2:	bd10      	pop	{r4, pc}
  29d4a4:	688a      	ldr	r2, [r1, #8]
  29d4a6:	609a      	str	r2, [r3, #8]
  29d4a8:	e7f7      	b.n	29d49a <_ZN14GameObjectList6RemoveEP11LevelObject+0x26>
  29d4aa:	605a      	str	r2, [r3, #4]
  29d4ac:	68ca      	ldr	r2, [r1, #12]
  29d4ae:	e7ed      	b.n	29d48c <_ZN14GameObjectList6RemoveEP11LevelObject+0x18>
