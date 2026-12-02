/* _ZN17GameObjectManager6isBoatEP11LevelObject
 * GameObjectManager::isBoat(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64580
 * Address: 0x0029e51d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64580
 * Status: analysis listing
 */

0029e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>:
  29e51c:	b510      	push	{r4, lr}
  29e51e:	2300      	movs	r3, #0
  29e520:	2800      	cmp	r0, #0
  29e522:	d004      	beq.n	29e52e <_ZN17GameObjectManager6isBoatEP11LevelObject+0x12>
  29e524:	f003 fbbc 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  29e528:	f7ff f962 	bl	29d7f0 <_ZN17GameObjectManager6isBoatEi>
  29e52c:	1c03      	adds	r3, r0, #0
  29e52e:	1c18      	adds	r0, r3, #0
  29e530:	bd10      	pop	{r4, pc}
