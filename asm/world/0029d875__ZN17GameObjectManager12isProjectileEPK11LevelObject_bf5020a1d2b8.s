/* _ZN17GameObjectManager12isProjectileEPK11LevelObject
 * GameObjectManager::isProjectile(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68320
 * Address: 0x0029d875  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68320
 * Status: analysis listing
 */

0029d874 <_ZN17GameObjectManager12isProjectileEPK11LevelObject>:
  29d874:	4b09      	ldr	r3, [pc, #36]	(29d89c <_ZN17GameObjectManager12isProjectileEPK11LevelObject+0x28>)
  29d876:	447b      	add	r3, pc
  29d878:	2800      	cmp	r0, #0
  29d87a:	d00d      	beq.n	29d898 <_ZN17GameObjectManager12isProjectileEPK11LevelObject+0x24>
  29d87c:	4a08      	ldr	r2, [pc, #32]	(29d8a0 <_ZN17GameObjectManager12isProjectileEPK11LevelObject+0x2c>)
  29d87e:	5899      	ldr	r1, [r3, r2]
  29d880:	2224      	movs	r2, #36
  29d882:	5c82      	ldrb	r2, [r0, r2]
  29d884:	568a      	ldrsb	r2, [r1, r2]
  29d886:	1c11      	adds	r1, r2, #0
  29d888:	3912      	subs	r1, #18
  29d88a:	2902      	cmp	r1, #2
  29d88c:	d804      	bhi.n	29d898 <_ZN17GameObjectManager12isProjectileEPK11LevelObject+0x24>
  29d88e:	4905      	ldr	r1, [pc, #20]	(29d8a4 <_ZN17GameObjectManager12isProjectileEPK11LevelObject+0x30>)
  29d890:	185b      	adds	r3, r3, r1
  29d892:	189a      	adds	r2, r3, r2
  29d894:	7c90      	ldrb	r0, [r2, #18]
  29d896:	4770      	bx	lr
  29d898:	2000      	movs	r0, #0
  29d89a:	e7fc      	b.n	29d896 <_ZN17GameObjectManager12isProjectileEPK11LevelObject+0x22>
  29d89c:	003d630e 	.word	0x003d630e
  29d8a0:	000005a4 	.word	0x000005a4
  29d8a4:	fff4552c 	.word	0xfff4552c
