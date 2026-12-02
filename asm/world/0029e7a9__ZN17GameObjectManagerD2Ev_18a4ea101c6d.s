/* _ZN17GameObjectManagerD2Ev
 * GameObjectManager::~GameObjectManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55349
 * Address: 0x0029e7a9  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55349
 * Status: analysis listing
 */

0029e7a8 <_ZN17GameObjectManagerD2Ev>:
  29e7a8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29e7aa:	4657      	mov	r7, sl
  29e7ac:	4646      	mov	r6, r8
  29e7ae:	b4c0      	push	{r6, r7}
  29e7b0:	4b26      	ldr	r3, [pc, #152]	(29e84c <_ZN17GameObjectManagerD2Ev+0xa4>)
  29e7b2:	4a27      	ldr	r2, [pc, #156]	(29e850 <_ZN17GameObjectManagerD2Ev+0xa8>)
  29e7b4:	1c05      	adds	r5, r0, #0
  29e7b6:	447b      	add	r3, pc
  29e7b8:	589a      	ldr	r2, [r3, r2]
  29e7ba:	2381      	movs	r3, #129
  29e7bc:	00db      	lsls	r3, r3, #3
  29e7be:	3208      	adds	r2, #8
  29e7c0:	6002      	str	r2, [r0, #0]
  29e7c2:	58c2      	ldr	r2, [r0, r3]
  29e7c4:	2a00      	cmp	r2, #0
  29e7c6:	dd12      	ble.n	29e7ee <_ZN17GameObjectManagerD2Ev+0x46>
  29e7c8:	4f22      	ldr	r7, [pc, #136]	(29e854 <_ZN17GameObjectManagerD2Ev+0xac>)
  29e7ca:	2400      	movs	r4, #0
  29e7cc:	46a2      	mov	sl, r4
  29e7ce:	4698      	mov	r8, r3
  29e7d0:	59ee      	ldr	r6, [r5, r7]
  29e7d2:	00a3      	lsls	r3, r4, #2
  29e7d4:	18f6      	adds	r6, r6, r3
  29e7d6:	6830      	ldr	r0, [r6, #0]
  29e7d8:	2800      	cmp	r0, #0
  29e7da:	d001      	beq.n	29e7e0 <_ZN17GameObjectManagerD2Ev+0x38>
  29e7dc:	f7e2 fe1c 	bl	281418 <_ZdaPv>
  29e7e0:	4652      	mov	r2, sl
  29e7e2:	6032      	str	r2, [r6, #0]
  29e7e4:	4642      	mov	r2, r8
  29e7e6:	58ab      	ldr	r3, [r5, r2]
  29e7e8:	3401      	adds	r4, #1
  29e7ea:	42a3      	cmp	r3, r4
  29e7ec:	dcf0      	bgt.n	29e7d0 <_ZN17GameObjectManagerD2Ev+0x28>
  29e7ee:	4b19      	ldr	r3, [pc, #100]	(29e854 <_ZN17GameObjectManagerD2Ev+0xac>)
  29e7f0:	58e8      	ldr	r0, [r5, r3]
  29e7f2:	2800      	cmp	r0, #0
  29e7f4:	d001      	beq.n	29e7fa <_ZN17GameObjectManagerD2Ev+0x52>
  29e7f6:	f7e2 fe0f 	bl	281418 <_ZdaPv>
  29e7fa:	4b16      	ldr	r3, [pc, #88]	(29e854 <_ZN17GameObjectManagerD2Ev+0xac>)
  29e7fc:	2200      	movs	r2, #0
  29e7fe:	50ea      	str	r2, [r5, r3]
  29e800:	2382      	movs	r3, #130
  29e802:	00db      	lsls	r3, r3, #3
  29e804:	58e8      	ldr	r0, [r5, r3]
  29e806:	2800      	cmp	r0, #0
  29e808:	d001      	beq.n	29e80e <_ZN17GameObjectManagerD2Ev+0x66>
  29e80a:	f7e2 fe05 	bl	281418 <_ZdaPv>
  29e80e:	2382      	movs	r3, #130
  29e810:	00db      	lsls	r3, r3, #3
  29e812:	2200      	movs	r2, #0
  29e814:	50ea      	str	r2, [r5, r3]
  29e816:	4b10      	ldr	r3, [pc, #64]	(29e858 <_ZN17GameObjectManagerD2Ev+0xb0>)
  29e818:	58e8      	ldr	r0, [r5, r3]
  29e81a:	2800      	cmp	r0, #0
  29e81c:	d001      	beq.n	29e822 <_ZN17GameObjectManagerD2Ev+0x7a>
  29e81e:	f7e2 fdfb 	bl	281418 <_ZdaPv>
  29e822:	4b0d      	ldr	r3, [pc, #52]	(29e858 <_ZN17GameObjectManagerD2Ev+0xb0>)
  29e824:	2200      	movs	r2, #0
  29e826:	50ea      	str	r2, [r5, r3]
  29e828:	331c      	adds	r3, #28
  29e82a:	18e8      	adds	r0, r5, r3
  29e82c:	f7fe fe60 	bl	29d4f0 <_ZN14GameObjectListD1Ev>
  29e830:	4a0a      	ldr	r2, [pc, #40]	(29e85c <_ZN17GameObjectManagerD2Ev+0xb4>)
  29e832:	18a8      	adds	r0, r5, r2
  29e834:	f7fe fe5c 	bl	29d4f0 <_ZN14GameObjectListD1Ev>
  29e838:	2383      	movs	r3, #131
  29e83a:	00db      	lsls	r3, r3, #3
  29e83c:	18e8      	adds	r0, r5, r3
  29e83e:	f7fe fe57 	bl	29d4f0 <_ZN14GameObjectListD1Ev>
  29e842:	1c28      	adds	r0, r5, #0
  29e844:	bc0c      	pop	{r2, r3}
  29e846:	4690      	mov	r8, r2
  29e848:	469a      	mov	sl, r3
  29e84a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29e84c:	003d53ce 	.word	0x003d53ce
  29e850:	00001928 	.word	0x00001928
  29e854:	0000040c 	.word	0x0000040c
  29e858:	00000414 	.word	0x00000414
  29e85c:	00000424 	.word	0x00000424
