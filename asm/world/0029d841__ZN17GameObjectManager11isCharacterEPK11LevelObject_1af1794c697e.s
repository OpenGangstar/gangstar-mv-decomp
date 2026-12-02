/* _ZN17GameObjectManager11isCharacterEPK11LevelObject
 * GameObjectManager::isCharacter(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54698
 * Address: 0x0029d841  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54698
 * Status: analysis listing
 */

0029d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>:
  29d840:	4b09      	ldr	r3, [pc, #36]	(29d868 <_ZN17GameObjectManager11isCharacterEPK11LevelObject+0x28>)
  29d842:	447b      	add	r3, pc
  29d844:	2800      	cmp	r0, #0
  29d846:	d00c      	beq.n	29d862 <_ZN17GameObjectManager11isCharacterEPK11LevelObject+0x22>
  29d848:	4a08      	ldr	r2, [pc, #32]	(29d86c <_ZN17GameObjectManager11isCharacterEPK11LevelObject+0x2c>)
  29d84a:	5899      	ldr	r1, [r3, r2]
  29d84c:	2224      	movs	r2, #36
  29d84e:	5c82      	ldrb	r2, [r0, r2]
  29d850:	568a      	ldrsb	r2, [r1, r2]
  29d852:	1e51      	subs	r1, r2, #1
  29d854:	2918      	cmp	r1, #24
  29d856:	d804      	bhi.n	29d862 <_ZN17GameObjectManager11isCharacterEPK11LevelObject+0x22>
  29d858:	4905      	ldr	r1, [pc, #20]	(29d870 <_ZN17GameObjectManager11isCharacterEPK11LevelObject+0x30>)
  29d85a:	185b      	adds	r3, r3, r1
  29d85c:	189a      	adds	r2, r3, r2
  29d85e:	79d0      	ldrb	r0, [r2, #7]
  29d860:	4770      	bx	lr
  29d862:	2000      	movs	r0, #0
  29d864:	e7fc      	b.n	29d860 <_ZN17GameObjectManager11isCharacterEPK11LevelObject+0x20>
  29d866:	46c0      	nop			(mov r8, r8)
  29d868:	003d6342 	.word	0x003d6342
  29d86c:	000005a4 	.word	0x000005a4
  29d870:	fff4552c 	.word	0xfff4552c
