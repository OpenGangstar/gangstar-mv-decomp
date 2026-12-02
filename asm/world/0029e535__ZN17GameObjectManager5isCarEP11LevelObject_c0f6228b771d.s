/* _ZN17GameObjectManager5isCarEP11LevelObject
 * GameObjectManager::isCar(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54027
 * Address: 0x0029e535  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54027
 * Status: analysis listing
 */

0029e534 <_ZN17GameObjectManager5isCarEP11LevelObject>:
  29e534:	b510      	push	{r4, lr}
  29e536:	1c04      	adds	r4, r0, #0
  29e538:	f7ff f91c 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  29e53c:	2800      	cmp	r0, #0
  29e53e:	d101      	bne.n	29e544 <_ZN17GameObjectManager5isCarEP11LevelObject+0x10>
  29e540:	2000      	movs	r0, #0
  29e542:	bd10      	pop	{r4, pc}
  29e544:	1c20      	adds	r0, r4, #0
  29e546:	f7ff ffdd 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  29e54a:	2800      	cmp	r0, #0
  29e54c:	d1f8      	bne.n	29e540 <_ZN17GameObjectManager5isCarEP11LevelObject+0xc>
  29e54e:	1c20      	adds	r0, r4, #0
  29e550:	f7ff ffe4 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  29e554:	2800      	cmp	r0, #0
  29e556:	d1f3      	bne.n	29e540 <_ZN17GameObjectManager5isCarEP11LevelObject+0xc>
  29e558:	1c20      	adds	r0, r4, #0
  29e55a:	f7ff ffc7 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  29e55e:	2301      	movs	r3, #1
  29e560:	4058      	eors	r0, r3
  29e562:	0600      	lsls	r0, r0, #24
  29e564:	0e00      	lsrs	r0, r0, #24
  29e566:	e7ec      	b.n	29e542 <_ZN17GameObjectManager5isCarEP11LevelObject+0xe>
