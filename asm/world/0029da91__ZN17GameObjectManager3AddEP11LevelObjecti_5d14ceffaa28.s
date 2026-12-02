/* _ZN17GameObjectManager3AddEP11LevelObjecti
 * GameObjectManager::Add(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66029
 * Address: 0x0029da91  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66029
 * Status: analysis listing
 */

0029da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>:
  29da90:	b510      	push	{r4, lr}
  29da92:	2a00      	cmp	r2, #0
  29da94:	d106      	bne.n	29daa4 <_ZN17GameObjectManager3AddEP11LevelObjecti+0x14>
  29da96:	2383      	movs	r3, #131
  29da98:	00db      	lsls	r3, r3, #3
  29da9a:	18c0      	adds	r0, r0, r3
  29da9c:	2200      	movs	r2, #0
  29da9e:	f7ff fcdd 	bl	29d45c <_ZN14GameObjectList3AddEP11LevelObjectb>
  29daa2:	bd10      	pop	{r4, pc}
  29daa4:	2a01      	cmp	r2, #1
  29daa6:	d005      	beq.n	29dab4 <_ZN17GameObjectManager3AddEP11LevelObjecti+0x24>
  29daa8:	4b06      	ldr	r3, [pc, #24]	(29dac4 <_ZN17GameObjectManager3AddEP11LevelObjecti+0x34>)
  29daaa:	2200      	movs	r2, #0
  29daac:	18c0      	adds	r0, r0, r3
  29daae:	f7ff fcd5 	bl	29d45c <_ZN14GameObjectList3AddEP11LevelObjectb>
  29dab2:	e7f6      	b.n	29daa2 <_ZN17GameObjectManager3AddEP11LevelObjecti+0x12>
  29dab4:	2386      	movs	r3, #134
  29dab6:	00db      	lsls	r3, r3, #3
  29dab8:	18c0      	adds	r0, r0, r3
  29daba:	2200      	movs	r2, #0
  29dabc:	f7ff fcce 	bl	29d45c <_ZN14GameObjectList3AddEP11LevelObjectb>
  29dac0:	e7ef      	b.n	29daa2 <_ZN17GameObjectManager3AddEP11LevelObjecti+0x12>
  29dac2:	46c0      	nop			(mov r8, r8)
  29dac4:	00000424 	.word	0x00000424
