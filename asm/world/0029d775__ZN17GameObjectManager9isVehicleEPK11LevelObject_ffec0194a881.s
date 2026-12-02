/* _ZN17GameObjectManager9isVehicleEPK11LevelObject
 * GameObjectManager::isVehicle(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59280
 * Address: 0x0029d775  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59280
 * Status: analysis listing
 */

0029d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>:
  29d774:	4b09      	ldr	r3, [pc, #36]	(29d79c <_ZN17GameObjectManager9isVehicleEPK11LevelObject+0x28>)
  29d776:	447b      	add	r3, pc
  29d778:	2800      	cmp	r0, #0
  29d77a:	d00d      	beq.n	29d798 <_ZN17GameObjectManager9isVehicleEPK11LevelObject+0x24>
  29d77c:	4a08      	ldr	r2, [pc, #32]	(29d7a0 <_ZN17GameObjectManager9isVehicleEPK11LevelObject+0x2c>)
  29d77e:	5899      	ldr	r1, [r3, r2]
  29d780:	2224      	movs	r2, #36
  29d782:	5c82      	ldrb	r2, [r0, r2]
  29d784:	568a      	ldrsb	r2, [r1, r2]
  29d786:	1e91      	subs	r1, r2, #2
  29d788:	2904      	cmp	r1, #4
  29d78a:	d805      	bhi.n	29d798 <_ZN17GameObjectManager9isVehicleEPK11LevelObject+0x24>
  29d78c:	4905      	ldr	r1, [pc, #20]	(29d7a4 <_ZN17GameObjectManager9isVehicleEPK11LevelObject+0x30>)
  29d78e:	185b      	adds	r3, r3, r1
  29d790:	189a      	adds	r2, r3, r2
  29d792:	3a02      	subs	r2, #2
  29d794:	7810      	ldrb	r0, [r2, #0]
  29d796:	4770      	bx	lr
  29d798:	2000      	movs	r0, #0
  29d79a:	e7fc      	b.n	29d796 <_ZN17GameObjectManager9isVehicleEPK11LevelObject+0x22>
  29d79c:	003d640e 	.word	0x003d640e
  29d7a0:	000005a4 	.word	0x000005a4
  29d7a4:	fff4552c 	.word	0xfff4552c
