/* _ZN17GameObjectManager15SpawnGameObjectEi
 * GameObjectManager::SpawnGameObject(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53107
 * Address: 0x0029ee51  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53107
 * Status: analysis listing
 */

0029ee50 <_ZN17GameObjectManager15SpawnGameObjectEi>:
  29ee50:	b570      	push	{r4, r5, r6, lr}
  29ee52:	1c05      	adds	r5, r0, #0
  29ee54:	f7ff ffac 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  29ee58:	1c04      	adds	r4, r0, #0
  29ee5a:	f000 fb95 	bl	29f588 <_ZNK11LevelObject15getFrameActionsEv>
  29ee5e:	1c21      	adds	r1, r4, #0
  29ee60:	1c02      	adds	r2, r0, #0
  29ee62:	1c28      	adds	r0, r5, #0
  29ee64:	f7fe fe14 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  29ee68:	69e0      	ldr	r0, [r4, #28]
  29ee6a:	2800      	cmp	r0, #0
  29ee6c:	d001      	beq.n	29ee72 <_ZN17GameObjectManager15SpawnGameObjectEi+0x22>
  29ee6e:	f7e2 fad3 	bl	281418 <_ZdaPv>
  29ee72:	2300      	movs	r3, #0
  29ee74:	1c20      	adds	r0, r4, #0
  29ee76:	61e3      	str	r3, [r4, #28]
  29ee78:	bd70      	pop	{r4, r5, r6, pc}
