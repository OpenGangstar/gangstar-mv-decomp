/* _ZN17GameObjectManagerC2Ev
 * GameObjectManager::GameObjectManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61329
 * Address: 0x0029e62d  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61329
 * Status: analysis listing
 */

0029e62c <_ZN17GameObjectManagerC2Ev>:
  29e62c:	b570      	push	{r4, r5, r6, lr}
  29e62e:	4d18      	ldr	r5, [pc, #96]	(29e690 <_ZN17GameObjectManagerC2Ev+0x64>)
  29e630:	4b18      	ldr	r3, [pc, #96]	(29e694 <_ZN17GameObjectManagerC2Ev+0x68>)
  29e632:	2200      	movs	r2, #0
  29e634:	447d      	add	r5, pc
  29e636:	58eb      	ldr	r3, [r5, r3]
  29e638:	1c04      	adds	r4, r0, #0
  29e63a:	3308      	adds	r3, #8
  29e63c:	6003      	str	r3, [r0, #0]
  29e63e:	2381      	movs	r3, #129
  29e640:	00db      	lsls	r3, r3, #3
  29e642:	50c2      	str	r2, [r0, r3]
  29e644:	4b14      	ldr	r3, [pc, #80]	(29e698 <_ZN17GameObjectManagerC2Ev+0x6c>)
  29e646:	50c2      	str	r2, [r0, r3]
  29e648:	330c      	adds	r3, #12
  29e64a:	18c0      	adds	r0, r0, r3
  29e64c:	f7fe fee0 	bl	29d410 <_ZN14GameObjectListC1Ev>
  29e650:	4b12      	ldr	r3, [pc, #72]	(29e69c <_ZN17GameObjectManagerC2Ev+0x70>)
  29e652:	18e0      	adds	r0, r4, r3
  29e654:	f7fe fedc 	bl	29d410 <_ZN14GameObjectListC1Ev>
  29e658:	2386      	movs	r3, #134
  29e65a:	00db      	lsls	r3, r3, #3
  29e65c:	18e0      	adds	r0, r4, r3
  29e65e:	f7fe fed7 	bl	29d410 <_ZN14GameObjectListC1Ev>
  29e662:	1c20      	adds	r0, r4, #0
  29e664:	f7ff fea0 	bl	29e3a8 <_ZN17GameObjectManager13LoadMetatypesEv>
  29e668:	490d      	ldr	r1, [pc, #52]	(29e6a0 <_ZN17GameObjectManagerC2Ev+0x74>)
  29e66a:	2249      	movs	r2, #73
  29e66c:	2302      	movs	r3, #2
  29e66e:	1869      	adds	r1, r5, r1
  29e670:	2078      	movs	r0, #120
  29e672:	f7e2 ff55 	bl	281520 <_Z11CustomAllocjPKcii>
  29e676:	490b      	ldr	r1, [pc, #44]	(29e6a4 <_ZN17GameObjectManagerC2Ev+0x78>)
  29e678:	2300      	movs	r3, #0
  29e67a:	2200      	movs	r2, #0
  29e67c:	5060      	str	r0, [r4, r1]
  29e67e:	e000      	b.n	29e682 <_ZN17GameObjectManagerC2Ev+0x56>
  29e680:	5860      	ldr	r0, [r4, r1]
  29e682:	50c2      	str	r2, [r0, r3]
  29e684:	3304      	adds	r3, #4
  29e686:	2b78      	cmp	r3, #120
  29e688:	d1fa      	bne.n	29e680 <_ZN17GameObjectManagerC2Ev+0x54>
  29e68a:	1c20      	adds	r0, r4, #0
  29e68c:	bd70      	pop	{r4, r5, r6, pc}
  29e68e:	46c0      	nop			(mov r8, r8)
  29e690:	003d5550 	.word	0x003d5550
  29e694:	00001928 	.word	0x00001928
  29e698:	0000040c 	.word	0x0000040c
  29e69c:	00000424 	.word	0x00000424
  29e6a0:	fff456e8 	.word	0xfff456e8
  29e6a4:	00000414 	.word	0x00000414
