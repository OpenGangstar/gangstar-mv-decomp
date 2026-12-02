/* _ZN17GameObjectManager6isMotoEP11LevelObject
 * GameObjectManager::isMoto(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50080
 * Address: 0x0029e505  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50080
 * Status: analysis listing
 */

0029e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>:
  29e504:	b510      	push	{r4, lr}
  29e506:	2300      	movs	r3, #0
  29e508:	2800      	cmp	r0, #0
  29e50a:	d004      	beq.n	29e516 <_ZN17GameObjectManager6isMotoEP11LevelObject+0x12>
  29e50c:	f003 fbc8 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  29e510:	f7ff f980 	bl	29d814 <_ZN17GameObjectManager6isMotoEi>
  29e514:	1c03      	adds	r3, r0, #0
  29e516:	1c18      	adds	r0, r3, #0
  29e518:	bd10      	pop	{r4, pc}
