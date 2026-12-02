/* _ZN13ScriptManager5setupEv
 * ScriptManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61770
 * Address: 0x0030a70d  Size: 0xf4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61770
 * Status: analysis listing
 */

0030a70c <_ZN13ScriptManager5setupEv>:
  30a70c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30a70e:	4657      	mov	r7, sl
  30a710:	4646      	mov	r6, r8
  30a712:	b4c0      	push	{r6, r7}
  30a714:	4d32      	ldr	r5, [pc, #200]	(30a7e0 <_ZN13ScriptManager5setupEv+0xd4>)
  30a716:	4b33      	ldr	r3, [pc, #204]	(30a7e4 <_ZN13ScriptManager5setupEv+0xd8>)
  30a718:	b083      	sub	sp, #12
  30a71a:	447d      	add	r5, pc
  30a71c:	195b      	adds	r3, r3, r5
  30a71e:	1c04      	adds	r4, r0, #0
  30a720:	4698      	mov	r8, r3
  30a722:	1c19      	adds	r1, r3, #0
  30a724:	4a30      	ldr	r2, [pc, #192]	(30a7e8 <_ZN13ScriptManager5setupEv+0xdc>)
  30a726:	2301      	movs	r3, #1
  30a728:	202c      	movs	r0, #44
  30a72a:	f776 fef9 	bl	281520 <_Z11CustomAllocjPKcii>
  30a72e:	1c06      	adds	r6, r0, #0
  30a730:	f058 fc86 	bl	363040 <_ZN10AnimObjectC1Ev>
  30a734:	4b2d      	ldr	r3, [pc, #180]	(30a7ec <_ZN13ScriptManager5setupEv+0xe0>)
  30a736:	62a6      	str	r6, [r4, #40]
  30a738:	58eb      	ldr	r3, [r5, r3]
  30a73a:	681b      	ldr	r3, [r3, #0]
  30a73c:	6a5b      	ldr	r3, [r3, #36]
  30a73e:	62b3      	str	r3, [r6, #40]
  30a740:	2600      	movs	r6, #0
  30a742:	6aa0      	ldr	r0, [r4, #40]
  30a744:	1c31      	adds	r1, r6, #0
  30a746:	1c32      	adds	r2, r6, #0
  30a748:	1c33      	adds	r3, r6, #0
  30a74a:	f058 fcc5 	bl	3630d8 <_ZN10AnimObject11SetPositionEfff>
  30a74e:	4641      	mov	r1, r8
  30a750:	2301      	movs	r3, #1
  30a752:	4a27      	ldr	r2, [pc, #156]	(30a7f0 <_ZN13ScriptManager5setupEv+0xe4>)
  30a754:	2034      	movs	r0, #52
  30a756:	f776 fee3 	bl	281520 <_Z11CustomAllocjPKcii>
  30a75a:	4926      	ldr	r1, [pc, #152]	(30a7f4 <_ZN13ScriptManager5setupEv+0xe8>)
  30a75c:	1c07      	adds	r7, r0, #0
  30a75e:	1869      	adds	r1, r5, r1
  30a760:	f05a f9e2 	bl	364b28 <_ZN7ASpriteC1EPKc>
  30a764:	61e7      	str	r7, [r4, #28]
  30a766:	1c38      	adds	r0, r7, #0
  30a768:	2100      	movs	r1, #0
  30a76a:	2200      	movs	r2, #0
  30a76c:	f059 f88e 	bl	36388c <_ZN7ASprite9MakeImageEij>
  30a770:	69e2      	ldr	r2, [r4, #28]
  30a772:	2100      	movs	r1, #0
  30a774:	2321      	movs	r3, #33
  30a776:	468a      	mov	sl, r1
  30a778:	54d1      	strb	r1, [r2, r3]
  30a77a:	202c      	movs	r0, #44
  30a77c:	4641      	mov	r1, r8
  30a77e:	4a1e      	ldr	r2, [pc, #120]	(30a7f8 <_ZN13ScriptManager5setupEv+0xec>)
  30a780:	2301      	movs	r3, #1
  30a782:	f776 fecd 	bl	281520 <_Z11CustomAllocjPKcii>
  30a786:	1c07      	adds	r7, r0, #0
  30a788:	f058 fc5a 	bl	363040 <_ZN10AnimObjectC1Ev>
  30a78c:	69e3      	ldr	r3, [r4, #28]
  30a78e:	6267      	str	r7, [r4, #36]
  30a790:	1c31      	adds	r1, r6, #0
  30a792:	62bb      	str	r3, [r7, #40]
  30a794:	6a60      	ldr	r0, [r4, #36]
  30a796:	1c32      	adds	r2, r6, #0
  30a798:	1c33      	adds	r3, r6, #0
  30a79a:	f058 fc9d 	bl	3630d8 <_ZN10AnimObject11SetPositionEfff>
  30a79e:	22bd      	movs	r2, #189
  30a7a0:	4641      	mov	r1, r8
  30a7a2:	0052      	lsls	r2, r2, #1
  30a7a4:	2301      	movs	r3, #1
  30a7a6:	205c      	movs	r0, #92
  30a7a8:	f776 feba 	bl	281520 <_Z11CustomAllocjPKcii>
  30a7ac:	4653      	mov	r3, sl
  30a7ae:	1c06      	adds	r6, r0, #0
  30a7b0:	69e1      	ldr	r1, [r4, #28]
  30a7b2:	9300      	str	r3, [sp, #0]
  30a7b4:	2201      	movs	r2, #1
  30a7b6:	2317      	movs	r3, #23
  30a7b8:	f7b5 f9ee 	bl	2bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  30a7bc:	62e6      	str	r6, [r4, #44]
  30a7be:	6833      	ldr	r3, [r6, #0]
  30a7c0:	1c30      	adds	r0, r6, #0
  30a7c2:	68db      	ldr	r3, [r3, #12]
  30a7c4:	4798      	blx	r3
  30a7c6:	4b0d      	ldr	r3, [pc, #52]	(30a7fc <_ZN13ScriptManager5setupEv+0xf0>)
  30a7c8:	210d      	movs	r1, #13
  30a7ca:	1c22      	adds	r2, r4, #0
  30a7cc:	58eb      	ldr	r3, [r5, r3]
  30a7ce:	6818      	ldr	r0, [r3, #0]
  30a7d0:	f066 f8ce 	bl	370970 <_ZN12EventManager6attachEiP14IEventReceiver>
  30a7d4:	b003      	add	sp, #12
  30a7d6:	bc0c      	pop	{r2, r3}
  30a7d8:	4690      	mov	r8, r2
  30a7da:	469a      	mov	sl, r3
  30a7dc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30a7de:	46c0      	nop			(mov r8, r8)
  30a7e0:	0036946a 	.word	0x0036946a
  30a7e4:	fff48de8 	.word	0xfff48de8
  30a7e8:	00000161 	.word	0x00000161
  30a7ec:	000034a4 	.word	0x000034a4
  30a7f0:	00000165 	.word	0x00000165
  30a7f4:	fff48f00 	.word	0xfff48f00
  30a7f8:	00000169 	.word	0x00000169
  30a7fc:	00000504 	.word	0x00000504
