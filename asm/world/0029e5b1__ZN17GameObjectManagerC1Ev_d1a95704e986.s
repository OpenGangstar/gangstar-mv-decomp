/* _ZN17GameObjectManagerC1Ev
 * GameObjectManager::GameObjectManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68497
 * Address: 0x0029e5b1  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68497
 * Status: analysis listing
 */

0029e5b0 <_ZN17GameObjectManagerC1Ev>:
  29e5b0:	b570      	push	{r4, r5, r6, lr}
  29e5b2:	4d18      	ldr	r5, [pc, #96]	(29e614 <_ZN17GameObjectManagerC1Ev+0x64>)
  29e5b4:	4b18      	ldr	r3, [pc, #96]	(29e618 <_ZN17GameObjectManagerC1Ev+0x68>)
  29e5b6:	2200      	movs	r2, #0
  29e5b8:	447d      	add	r5, pc
  29e5ba:	58eb      	ldr	r3, [r5, r3]
  29e5bc:	1c04      	adds	r4, r0, #0
  29e5be:	3308      	adds	r3, #8
  29e5c0:	6003      	str	r3, [r0, #0]
  29e5c2:	2381      	movs	r3, #129
  29e5c4:	00db      	lsls	r3, r3, #3
  29e5c6:	50c2      	str	r2, [r0, r3]
  29e5c8:	4b14      	ldr	r3, [pc, #80]	(29e61c <_ZN17GameObjectManagerC1Ev+0x6c>)
  29e5ca:	50c2      	str	r2, [r0, r3]
  29e5cc:	330c      	adds	r3, #12
  29e5ce:	18c0      	adds	r0, r0, r3
  29e5d0:	f7fe ff1e 	bl	29d410 <_ZN14GameObjectListC1Ev>
  29e5d4:	4b12      	ldr	r3, [pc, #72]	(29e620 <_ZN17GameObjectManagerC1Ev+0x70>)
  29e5d6:	18e0      	adds	r0, r4, r3
  29e5d8:	f7fe ff1a 	bl	29d410 <_ZN14GameObjectListC1Ev>
  29e5dc:	2386      	movs	r3, #134
  29e5de:	00db      	lsls	r3, r3, #3
  29e5e0:	18e0      	adds	r0, r4, r3
  29e5e2:	f7fe ff15 	bl	29d410 <_ZN14GameObjectListC1Ev>
  29e5e6:	1c20      	adds	r0, r4, #0
  29e5e8:	f7ff fede 	bl	29e3a8 <_ZN17GameObjectManager13LoadMetatypesEv>
  29e5ec:	490d      	ldr	r1, [pc, #52]	(29e624 <_ZN17GameObjectManagerC1Ev+0x74>)
  29e5ee:	2249      	movs	r2, #73
  29e5f0:	2302      	movs	r3, #2
  29e5f2:	1869      	adds	r1, r5, r1
  29e5f4:	2078      	movs	r0, #120
  29e5f6:	f7e2 ff93 	bl	281520 <_Z11CustomAllocjPKcii>
  29e5fa:	490b      	ldr	r1, [pc, #44]	(29e628 <_ZN17GameObjectManagerC1Ev+0x78>)
  29e5fc:	2300      	movs	r3, #0
  29e5fe:	2200      	movs	r2, #0
  29e600:	5060      	str	r0, [r4, r1]
  29e602:	e000      	b.n	29e606 <_ZN17GameObjectManagerC1Ev+0x56>
  29e604:	5860      	ldr	r0, [r4, r1]
  29e606:	50c2      	str	r2, [r0, r3]
  29e608:	3304      	adds	r3, #4
  29e60a:	2b78      	cmp	r3, #120
  29e60c:	d1fa      	bne.n	29e604 <_ZN17GameObjectManagerC1Ev+0x54>
  29e60e:	1c20      	adds	r0, r4, #0
  29e610:	bd70      	pop	{r4, r5, r6, pc}
  29e612:	46c0      	nop			(mov r8, r8)
  29e614:	003d55cc 	.word	0x003d55cc
  29e618:	00001928 	.word	0x00001928
  29e61c:	0000040c 	.word	0x0000040c
  29e620:	00000424 	.word	0x00000424
  29e624:	fff456e8 	.word	0xfff456e8
  29e628:	00000414 	.word	0x00000414
