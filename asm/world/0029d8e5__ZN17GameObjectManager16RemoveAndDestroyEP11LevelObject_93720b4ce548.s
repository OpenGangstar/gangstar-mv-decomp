/* _ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject
 * GameObjectManager::RemoveAndDestroy(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58807
 * Address: 0x0029d8e5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58807
 * Status: analysis listing
 */

0029d8e4 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject>:
  29d8e4:	b510      	push	{r4, lr}
  29d8e6:	4b0a      	ldr	r3, [pc, #40]	(29d910 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x2c>)
  29d8e8:	1c02      	adds	r2, r0, #0
  29d8ea:	1c0c      	adds	r4, r1, #0
  29d8ec:	447b      	add	r3, pc
  29d8ee:	2000      	movs	r0, #0
  29d8f0:	2900      	cmp	r1, #0
  29d8f2:	d00c      	beq.n	29d90e <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x2a>
  29d8f4:	4907      	ldr	r1, [pc, #28]	(29d914 <_ZN17GameObjectManager16RemoveAndDestroyEP11LevelObject+0x30>)
  29d8f6:	1c10      	adds	r0, r2, #0
  29d8f8:	5859      	ldr	r1, [r3, r1]
  29d8fa:	2324      	movs	r3, #36
  29d8fc:	5ce3      	ldrb	r3, [r4, r3]
  29d8fe:	56c9      	ldrsb	r1, [r1, r3]
  29d900:	f7ff ffdc 	bl	29d8bc <_ZN17GameObjectManager22RemoveGameObjectOfTypeEi>
  29d904:	6a20      	ldr	r0, [r4, #32]
  29d906:	1c21      	adds	r1, r4, #0
  29d908:	6803      	ldr	r3, [r0, #0]
  29d90a:	691b      	ldr	r3, [r3, #16]
  29d90c:	4798      	blx	r3
  29d90e:	bd10      	pop	{r4, pc}
  29d910:	003d6298 	.word	0x003d6298
  29d914:	000005a4 	.word	0x000005a4
