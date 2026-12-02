/* _ZN17GameObjectManagerD1Ev
 * GameObjectManager::~GameObjectManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64289
 * Address: 0x0029e6dd  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64289
 * Status: analysis listing
 */

0029e6dc <_ZN17GameObjectManagerD1Ev>:
  29e6dc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29e6de:	4657      	mov	r7, sl
  29e6e0:	4646      	mov	r6, r8
  29e6e2:	b4c0      	push	{r6, r7}
  29e6e4:	4b26      	ldr	r3, [pc, #152]	(29e780 <_ZN17GameObjectManagerD1Ev+0xa4>)
  29e6e6:	4a27      	ldr	r2, [pc, #156]	(29e784 <_ZN17GameObjectManagerD1Ev+0xa8>)
  29e6e8:	1c05      	adds	r5, r0, #0
  29e6ea:	447b      	add	r3, pc
  29e6ec:	589a      	ldr	r2, [r3, r2]
  29e6ee:	2381      	movs	r3, #129
  29e6f0:	00db      	lsls	r3, r3, #3
  29e6f2:	3208      	adds	r2, #8
  29e6f4:	6002      	str	r2, [r0, #0]
  29e6f6:	58c2      	ldr	r2, [r0, r3]
  29e6f8:	2a00      	cmp	r2, #0
  29e6fa:	dd12      	ble.n	29e722 <_ZN17GameObjectManagerD1Ev+0x46>
  29e6fc:	4f22      	ldr	r7, [pc, #136]	(29e788 <_ZN17GameObjectManagerD1Ev+0xac>)
  29e6fe:	2400      	movs	r4, #0
  29e700:	46a2      	mov	sl, r4
  29e702:	4698      	mov	r8, r3
  29e704:	59ee      	ldr	r6, [r5, r7]
  29e706:	00a3      	lsls	r3, r4, #2
  29e708:	18f6      	adds	r6, r6, r3
  29e70a:	6830      	ldr	r0, [r6, #0]
  29e70c:	2800      	cmp	r0, #0
  29e70e:	d001      	beq.n	29e714 <_ZN17GameObjectManagerD1Ev+0x38>
  29e710:	f7e2 fe82 	bl	281418 <_ZdaPv>
  29e714:	4652      	mov	r2, sl
  29e716:	6032      	str	r2, [r6, #0]
  29e718:	4642      	mov	r2, r8
  29e71a:	58ab      	ldr	r3, [r5, r2]
  29e71c:	3401      	adds	r4, #1
  29e71e:	42a3      	cmp	r3, r4
  29e720:	dcf0      	bgt.n	29e704 <_ZN17GameObjectManagerD1Ev+0x28>
  29e722:	4b19      	ldr	r3, [pc, #100]	(29e788 <_ZN17GameObjectManagerD1Ev+0xac>)
  29e724:	58e8      	ldr	r0, [r5, r3]
  29e726:	2800      	cmp	r0, #0
  29e728:	d001      	beq.n	29e72e <_ZN17GameObjectManagerD1Ev+0x52>
  29e72a:	f7e2 fe75 	bl	281418 <_ZdaPv>
  29e72e:	4b16      	ldr	r3, [pc, #88]	(29e788 <_ZN17GameObjectManagerD1Ev+0xac>)
  29e730:	2200      	movs	r2, #0
  29e732:	50ea      	str	r2, [r5, r3]
  29e734:	2382      	movs	r3, #130
  29e736:	00db      	lsls	r3, r3, #3
  29e738:	58e8      	ldr	r0, [r5, r3]
  29e73a:	2800      	cmp	r0, #0
  29e73c:	d001      	beq.n	29e742 <_ZN17GameObjectManagerD1Ev+0x66>
  29e73e:	f7e2 fe6b 	bl	281418 <_ZdaPv>
  29e742:	2382      	movs	r3, #130
  29e744:	00db      	lsls	r3, r3, #3
  29e746:	2200      	movs	r2, #0
  29e748:	50ea      	str	r2, [r5, r3]
  29e74a:	4b10      	ldr	r3, [pc, #64]	(29e78c <_ZN17GameObjectManagerD1Ev+0xb0>)
  29e74c:	58e8      	ldr	r0, [r5, r3]
  29e74e:	2800      	cmp	r0, #0
  29e750:	d001      	beq.n	29e756 <_ZN17GameObjectManagerD1Ev+0x7a>
  29e752:	f7e2 fe61 	bl	281418 <_ZdaPv>
  29e756:	4b0d      	ldr	r3, [pc, #52]	(29e78c <_ZN17GameObjectManagerD1Ev+0xb0>)
  29e758:	2200      	movs	r2, #0
  29e75a:	50ea      	str	r2, [r5, r3]
  29e75c:	331c      	adds	r3, #28
  29e75e:	18e8      	adds	r0, r5, r3
  29e760:	f7fe fec6 	bl	29d4f0 <_ZN14GameObjectListD1Ev>
  29e764:	4a0a      	ldr	r2, [pc, #40]	(29e790 <_ZN17GameObjectManagerD1Ev+0xb4>)
  29e766:	18a8      	adds	r0, r5, r2
  29e768:	f7fe fec2 	bl	29d4f0 <_ZN14GameObjectListD1Ev>
  29e76c:	2383      	movs	r3, #131
  29e76e:	00db      	lsls	r3, r3, #3
  29e770:	18e8      	adds	r0, r5, r3
  29e772:	f7fe febd 	bl	29d4f0 <_ZN14GameObjectListD1Ev>
  29e776:	1c28      	adds	r0, r5, #0
  29e778:	bc0c      	pop	{r2, r3}
  29e77a:	4690      	mov	r8, r2
  29e77c:	469a      	mov	sl, r3
  29e77e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29e780:	003d549a 	.word	0x003d549a
  29e784:	00001928 	.word	0x00001928
  29e788:	0000040c 	.word	0x0000040c
  29e78c:	00000414 	.word	0x00000414
  29e790:	00000424 	.word	0x00000424
