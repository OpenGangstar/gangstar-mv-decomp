/* _ZN7MessageC1EP7ASpriteN11MenuManager5eTextEii
 * Message::Message(ASprite*, MenuManager::eText, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54530
 * Address: 0x002bb779  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54530
 * Status: analysis listing
 */

002bb778 <_ZN7MessageC1EP7ASpriteN11MenuManager5eTextEii>:
  2bb778:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bb77a:	4657      	mov	r7, sl
  2bb77c:	4646      	mov	r6, r8
  2bb77e:	b4c0      	push	{r6, r7}
  2bb780:	2501      	movs	r5, #1
  2bb782:	426d      	negs	r5, r5
  2bb784:	4692      	mov	sl, r2
  2bb786:	4698      	mov	r8, r3
  2bb788:	1c2a      	adds	r2, r5, #0
  2bb78a:	2301      	movs	r3, #1
  2bb78c:	4e1a      	ldr	r6, [pc, #104]	(2bb7f8 <_ZN7MessageC1EP7ASpriteN11MenuManager5eTextEii+0x80>)
  2bb78e:	1c04      	adds	r4, r0, #0
  2bb790:	1c0f      	adds	r7, r1, #0
  2bb792:	f7ff f80b 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bb796:	4b19      	ldr	r3, [pc, #100]	(2bb7fc <_ZN7MessageC1EP7ASpriteN11MenuManager5eTextEii+0x84>)
  2bb798:	447e      	add	r6, pc
  2bb79a:	4919      	ldr	r1, [pc, #100]	(2bb800 <_ZN7MessageC1EP7ASpriteN11MenuManager5eTextEii+0x88>)
  2bb79c:	58f3      	ldr	r3, [r6, r3]
  2bb79e:	66a5      	str	r5, [r4, #104]
  2bb7a0:	1871      	adds	r1, r6, r1
  2bb7a2:	1c1a      	adds	r2, r3, #0
  2bb7a4:	3370      	adds	r3, #112
  2bb7a6:	60a3      	str	r3, [r4, #8]
  2bb7a8:	4643      	mov	r3, r8
  2bb7aa:	65e3      	str	r3, [r4, #92]
  2bb7ac:	9b08      	ldr	r3, [sp, #32]
  2bb7ae:	3208      	adds	r2, #8
  2bb7b0:	6022      	str	r2, [r4, #0]
  2bb7b2:	6623      	str	r3, [r4, #96]
  2bb7b4:	324c      	adds	r2, #76
  2bb7b6:	4653      	mov	r3, sl
  2bb7b8:	6062      	str	r2, [r4, #4]
  2bb7ba:	6663      	str	r3, [r4, #100]
  2bb7bc:	2294      	movs	r2, #148
  2bb7be:	2300      	movs	r3, #0
  2bb7c0:	54a3      	strb	r3, [r4, r2]
  2bb7c2:	2295      	movs	r2, #149
  2bb7c4:	54a3      	strb	r3, [r4, r2]
  2bb7c6:	2296      	movs	r2, #150
  2bb7c8:	54a3      	strb	r3, [r4, r2]
  2bb7ca:	66e5      	str	r5, [r4, #108]
  2bb7cc:	2301      	movs	r3, #1
  2bb7ce:	6725      	str	r5, [r4, #112]
  2bb7d0:	2216      	movs	r2, #22
  2bb7d2:	202c      	movs	r0, #44
  2bb7d4:	f7c5 fea4 	bl	281520 <_Z11CustomAllocjPKcii>
  2bb7d8:	1c05      	adds	r5, r0, #0
  2bb7da:	f0a7 fc31 	bl	363040 <_ZN10AnimObjectC1Ev>
  2bb7de:	65a5      	str	r5, [r4, #88]
  2bb7e0:	62af      	str	r7, [r5, #40]
  2bb7e2:	6da0      	ldr	r0, [r4, #88]
  2bb7e4:	6ee1      	ldr	r1, [r4, #108]
  2bb7e6:	2200      	movs	r2, #0
  2bb7e8:	f0a7 fc94 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  2bb7ec:	1c20      	adds	r0, r4, #0
  2bb7ee:	bc0c      	pop	{r2, r3}
  2bb7f0:	4690      	mov	r8, r2
  2bb7f2:	469a      	mov	sl, r3
  2bb7f4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bb7f6:	46c0      	nop			(mov r8, r8)
  2bb7f8:	003b83ec 	.word	0x003b83ec
  2bb7fc:	0000255c 	.word	0x0000255c
  2bb800:	fff45f28 	.word	0xfff45f28
