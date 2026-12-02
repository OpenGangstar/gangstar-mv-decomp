/* _ZNK17GameObjectManager19GetGameObjectByNameEPKcb
 * GameObjectManager::GetGameObjectByName(char const*, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66400
 * Address: 0x0029dac9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66400
 * Status: analysis listing
 */

0029dac8 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>:
  29dac8:	b570      	push	{r4, r5, r6, lr}
  29daca:	2383      	movs	r3, #131
  29dacc:	1c14      	adds	r4, r2, #0
  29dace:	00db      	lsls	r3, r3, #3
  29dad0:	1c06      	adds	r6, r0, #0
  29dad2:	2201      	movs	r2, #1
  29dad4:	18c0      	adds	r0, r0, r3
  29dad6:	1c23      	adds	r3, r4, #0
  29dad8:	1c0d      	adds	r5, r1, #0
  29dada:	f7ff fdfb 	bl	29d6d4 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>
  29dade:	2800      	cmp	r0, #0
  29dae0:	d000      	beq.n	29dae4 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x1c>
  29dae2:	bd70      	pop	{r4, r5, r6, pc}
  29dae4:	4b08      	ldr	r3, [pc, #32]	(29db08 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x40>)
  29dae6:	1c29      	adds	r1, r5, #0
  29dae8:	2201      	movs	r2, #1
  29daea:	18f0      	adds	r0, r6, r3
  29daec:	1c23      	adds	r3, r4, #0
  29daee:	f7ff fdf1 	bl	29d6d4 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>
  29daf2:	2800      	cmp	r0, #0
  29daf4:	d1f5      	bne.n	29dae2 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x1a>
  29daf6:	2386      	movs	r3, #134
  29daf8:	00db      	lsls	r3, r3, #3
  29dafa:	18f0      	adds	r0, r6, r3
  29dafc:	1c29      	adds	r1, r5, #0
  29dafe:	2201      	movs	r2, #1
  29db00:	1c23      	adds	r3, r4, #0
  29db02:	f7ff fde7 	bl	29d6d4 <_ZNK14GameObjectList19GetGameObjectByNameEPKcbb>
  29db06:	e7ec      	b.n	29dae2 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb+0x1a>
  29db08:	00000424 	.word	0x00000424
