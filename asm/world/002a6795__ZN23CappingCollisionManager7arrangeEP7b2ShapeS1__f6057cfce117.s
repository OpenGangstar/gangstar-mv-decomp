/* _ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_
 * CappingCollisionManager::arrange(b2Shape*, b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53167
 * Address: 0x002a6795  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CappingCollisionManager; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53167
 * Status: analysis listing
 */

002a6794 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_>:
  2a6794:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a6796:	4647      	mov	r7, r8
  2a6798:	b480      	push	{r7}
  2a679a:	1c1e      	adds	r6, r3, #0
  2a679c:	68f4      	ldr	r4, [r6, #12]
  2a679e:	2390      	movs	r3, #144
  2a67a0:	4929      	ldr	r1, [pc, #164]	(2a6848 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0xb4>)
  2a67a2:	1c05      	adds	r5, r0, #0
  2a67a4:	58e7      	ldr	r7, [r4, r3]
  2a67a6:	68d0      	ldr	r0, [r2, #12]
  2a67a8:	4479      	add	r1, pc
  2a67aa:	58c0      	ldr	r0, [r0, r3]
  2a67ac:	2f00      	cmp	r7, #0
  2a67ae:	d022      	beq.n	2a67f6 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x62>
  2a67b0:	2800      	cmp	r0, #0
  2a67b2:	d020      	beq.n	2a67f6 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x62>
  2a67b4:	4b25      	ldr	r3, [pc, #148]	(2a684c <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0xb8>)
  2a67b6:	58cb      	ldr	r3, [r1, r3]
  2a67b8:	681c      	ldr	r4, [r3, #0]
  2a67ba:	2c00      	cmp	r4, #0
  2a67bc:	d002      	beq.n	2a67c4 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x30>
  2a67be:	6863      	ldr	r3, [r4, #4]
  2a67c0:	3301      	adds	r3, #1
  2a67c2:	6063      	str	r3, [r4, #4]
  2a67c4:	6983      	ldr	r3, [r0, #24]
  2a67c6:	1c59      	adds	r1, r3, #1
  2a67c8:	d020      	beq.n	2a680c <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x78>
  2a67ca:	6f21      	ldr	r1, [r4, #112]
  2a67cc:	4690      	mov	r8, r2
  2a67ce:	434b      	muls	r3, r1
  2a67d0:	68a1      	ldr	r1, [r4, #8]
  2a67d2:	18cb      	adds	r3, r1, r3
  2a67d4:	6adb      	ldr	r3, [r3, #44]
  2a67d6:	2100      	movs	r1, #0
  2a67d8:	5e5b      	ldrsh	r3, [r3, r1]
  2a67da:	2b06      	cmp	r3, #6
  2a67dc:	d00f      	beq.n	2a67fe <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x6a>
  2a67de:	2300      	movs	r3, #0
  2a67e0:	602b      	str	r3, [r5, #0]
  2a67e2:	606b      	str	r3, [r5, #4]
  2a67e4:	2c00      	cmp	r4, #0
  2a67e6:	d002      	beq.n	2a67ee <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x5a>
  2a67e8:	1c20      	adds	r0, r4, #0
  2a67ea:	f7db fc7f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a67ee:	1c28      	adds	r0, r5, #0
  2a67f0:	bc04      	pop	{r2}
  2a67f2:	4690      	mov	r8, r2
  2a67f4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a67f6:	2300      	movs	r3, #0
  2a67f8:	602b      	str	r3, [r5, #0]
  2a67fa:	606b      	str	r3, [r5, #4]
  2a67fc:	e7f7      	b.n	2a67ee <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x5a>
  2a67fe:	6803      	ldr	r3, [r0, #0]
  2a6800:	2b00      	cmp	r3, #0
  2a6802:	d011      	beq.n	2a6828 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x94>
  2a6804:	4643      	mov	r3, r8
  2a6806:	602a      	str	r2, [r5, #0]
  2a6808:	606b      	str	r3, [r5, #4]
  2a680a:	e7eb      	b.n	2a67e4 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x50>
  2a680c:	69bb      	ldr	r3, [r7, #24]
  2a680e:	1c59      	adds	r1, r3, #1
  2a6810:	d0e5      	beq.n	2a67de <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x4a>
  2a6812:	6f21      	ldr	r1, [r4, #112]
  2a6814:	46b0      	mov	r8, r6
  2a6816:	434b      	muls	r3, r1
  2a6818:	68a1      	ldr	r1, [r4, #8]
  2a681a:	18cb      	adds	r3, r1, r3
  2a681c:	6adb      	ldr	r3, [r3, #44]
  2a681e:	2100      	movs	r1, #0
  2a6820:	5e5b      	ldrsh	r3, [r3, r1]
  2a6822:	2b06      	cmp	r3, #6
  2a6824:	d1db      	bne.n	2a67de <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x4a>
  2a6826:	e7ea      	b.n	2a67fe <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x6a>
  2a6828:	6838      	ldr	r0, [r7, #0]
  2a682a:	2800      	cmp	r0, #0
  2a682c:	d0d7      	beq.n	2a67de <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x4a>
  2a682e:	f7f7 f807 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2a6832:	2800      	cmp	r0, #0
  2a6834:	d0d3      	beq.n	2a67de <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x4a>
  2a6836:	683b      	ldr	r3, [r7, #0]
  2a6838:	2b00      	cmp	r3, #0
  2a683a:	d102      	bne.n	2a6842 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0xae>
  2a683c:	602b      	str	r3, [r5, #0]
  2a683e:	606b      	str	r3, [r5, #4]
  2a6840:	e7d0      	b.n	2a67e4 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x50>
  2a6842:	1c32      	adds	r2, r6, #0
  2a6844:	e7de      	b.n	2a6804 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_+0x70>
  2a6846:	46c0      	nop			(mov r8, r8)
  2a6848:	003cd3dc 	.word	0x003cd3dc
  2a684c:	00000b24 	.word	0x00000b24
