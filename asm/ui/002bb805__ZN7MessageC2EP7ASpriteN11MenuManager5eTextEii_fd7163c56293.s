/* _ZN7MessageC2EP7ASpriteN11MenuManager5eTextEii
 * Message::Message(ASprite*, MenuManager::eText, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66321
 * Address: 0x002bb805  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66321
 * Status: analysis listing
 */

002bb804 <_ZN7MessageC2EP7ASpriteN11MenuManager5eTextEii>:
  2bb804:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bb806:	4657      	mov	r7, sl
  2bb808:	4646      	mov	r6, r8
  2bb80a:	b4c0      	push	{r6, r7}
  2bb80c:	2501      	movs	r5, #1
  2bb80e:	426d      	negs	r5, r5
  2bb810:	4692      	mov	sl, r2
  2bb812:	4698      	mov	r8, r3
  2bb814:	1c2a      	adds	r2, r5, #0
  2bb816:	2301      	movs	r3, #1
  2bb818:	4e1a      	ldr	r6, [pc, #104]	(2bb884 <_ZN7MessageC2EP7ASpriteN11MenuManager5eTextEii+0x80>)
  2bb81a:	1c04      	adds	r4, r0, #0
  2bb81c:	1c0f      	adds	r7, r1, #0
  2bb81e:	f7fe ffc5 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bb822:	4b19      	ldr	r3, [pc, #100]	(2bb888 <_ZN7MessageC2EP7ASpriteN11MenuManager5eTextEii+0x84>)
  2bb824:	447e      	add	r6, pc
  2bb826:	4919      	ldr	r1, [pc, #100]	(2bb88c <_ZN7MessageC2EP7ASpriteN11MenuManager5eTextEii+0x88>)
  2bb828:	58f3      	ldr	r3, [r6, r3]
  2bb82a:	66a5      	str	r5, [r4, #104]
  2bb82c:	1871      	adds	r1, r6, r1
  2bb82e:	1c1a      	adds	r2, r3, #0
  2bb830:	3370      	adds	r3, #112
  2bb832:	60a3      	str	r3, [r4, #8]
  2bb834:	4643      	mov	r3, r8
  2bb836:	65e3      	str	r3, [r4, #92]
  2bb838:	9b08      	ldr	r3, [sp, #32]
  2bb83a:	3208      	adds	r2, #8
  2bb83c:	6022      	str	r2, [r4, #0]
  2bb83e:	6623      	str	r3, [r4, #96]
  2bb840:	324c      	adds	r2, #76
  2bb842:	4653      	mov	r3, sl
  2bb844:	6062      	str	r2, [r4, #4]
  2bb846:	6663      	str	r3, [r4, #100]
  2bb848:	2294      	movs	r2, #148
  2bb84a:	2300      	movs	r3, #0
  2bb84c:	54a3      	strb	r3, [r4, r2]
  2bb84e:	2295      	movs	r2, #149
  2bb850:	54a3      	strb	r3, [r4, r2]
  2bb852:	2296      	movs	r2, #150
  2bb854:	54a3      	strb	r3, [r4, r2]
  2bb856:	66e5      	str	r5, [r4, #108]
  2bb858:	2301      	movs	r3, #1
  2bb85a:	6725      	str	r5, [r4, #112]
  2bb85c:	2216      	movs	r2, #22
  2bb85e:	202c      	movs	r0, #44
  2bb860:	f7c5 fe5e 	bl	281520 <_Z11CustomAllocjPKcii>
  2bb864:	1c05      	adds	r5, r0, #0
  2bb866:	f0a7 fbeb 	bl	363040 <_ZN10AnimObjectC1Ev>
  2bb86a:	65a5      	str	r5, [r4, #88]
  2bb86c:	62af      	str	r7, [r5, #40]
  2bb86e:	6da0      	ldr	r0, [r4, #88]
  2bb870:	6ee1      	ldr	r1, [r4, #108]
  2bb872:	2200      	movs	r2, #0
  2bb874:	f0a7 fc4e 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  2bb878:	1c20      	adds	r0, r4, #0
  2bb87a:	bc0c      	pop	{r2, r3}
  2bb87c:	4690      	mov	r8, r2
  2bb87e:	469a      	mov	sl, r3
  2bb880:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bb882:	46c0      	nop			(mov r8, r8)
  2bb884:	003b8360 	.word	0x003b8360
  2bb888:	0000255c 	.word	0x0000255c
  2bb88c:	fff45f28 	.word	0xfff45f28
