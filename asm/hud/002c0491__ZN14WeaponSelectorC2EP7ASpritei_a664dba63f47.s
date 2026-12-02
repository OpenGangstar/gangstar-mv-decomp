/* _ZN14WeaponSelectorC2EP7ASpritei
 * WeaponSelector::WeaponSelector(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46905
 * Address: 0x002c0491  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46905
 * Status: analysis listing
 */

002c0490 <_ZN14WeaponSelectorC2EP7ASpritei>:
  2c0490:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c0492:	b083      	sub	sp, #12
  2c0494:	2301      	movs	r3, #1
  2c0496:	9300      	str	r3, [sp, #0]
  2c0498:	4d21      	ldr	r5, [pc, #132]	(2c0520 <_ZN14WeaponSelectorC2EP7ASpritei+0x90>)
  2c049a:	2306      	movs	r3, #6
  2c049c:	1c04      	adds	r4, r0, #0
  2c049e:	1c0e      	adds	r6, r1, #0
  2c04a0:	f7f8 fe38 	bl	2b9114 <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2c04a4:	4b1f      	ldr	r3, [pc, #124]	(2c0524 <_ZN14WeaponSelectorC2EP7ASpritei+0x94>)
  2c04a6:	447d      	add	r5, pc
  2c04a8:	491f      	ldr	r1, [pc, #124]	(2c0528 <_ZN14WeaponSelectorC2EP7ASpritei+0x98>)
  2c04aa:	58eb      	ldr	r3, [r5, r3]
  2c04ac:	202c      	movs	r0, #44
  2c04ae:	1869      	adds	r1, r5, r1
  2c04b0:	1c1a      	adds	r2, r3, #0
  2c04b2:	3370      	adds	r3, #112
  2c04b4:	60a3      	str	r3, [r4, #8]
  2c04b6:	2300      	movs	r3, #0
  2c04b8:	6623      	str	r3, [r4, #96]
  2c04ba:	23fa      	movs	r3, #250
  2c04bc:	00db      	lsls	r3, r3, #3
  2c04be:	63a3      	str	r3, [r4, #56]
  2c04c0:	23fa      	movs	r3, #250
  2c04c2:	3208      	adds	r2, #8
  2c04c4:	009b      	lsls	r3, r3, #2
  2c04c6:	6022      	str	r2, [r4, #0]
  2c04c8:	63e3      	str	r3, [r4, #60]
  2c04ca:	324c      	adds	r2, #76
  2c04cc:	2364      	movs	r3, #100
  2c04ce:	6062      	str	r2, [r4, #4]
  2c04d0:	6363      	str	r3, [r4, #52]
  2c04d2:	2218      	movs	r2, #24
  2c04d4:	2301      	movs	r3, #1
  2c04d6:	f7c1 f823 	bl	281520 <_Z11CustomAllocjPKcii>
  2c04da:	1c05      	adds	r5, r0, #0
  2c04dc:	f0a2 fdb0 	bl	363040 <_ZN10AnimObjectC1Ev>
  2c04e0:	6665      	str	r5, [r4, #100]
  2c04e2:	62ae      	str	r6, [r5, #40]
  2c04e4:	6e60      	ldr	r0, [r4, #100]
  2c04e6:	210f      	movs	r1, #15
  2c04e8:	f0a2 fe00 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c04ec:	6920      	ldr	r0, [r4, #16]
  2c04ee:	490f      	ldr	r1, [pc, #60]	(2c052c <_ZN14WeaponSelectorC2EP7ASpritei+0x9c>)
  2c04f0:	f7be e9d8 	blx	27e8a4 <_stack+0x1fe8a4>
  2c04f4:	490e      	ldr	r1, [pc, #56]	(2c0530 <_ZN14WeaponSelectorC2EP7ASpritei+0xa0>)
  2c04f6:	1c06      	adds	r6, r0, #0
  2c04f8:	6960      	ldr	r0, [r4, #20]
  2c04fa:	f7be e9d4 	blx	27e8a4 <_stack+0x1fe8a4>
  2c04fe:	490b      	ldr	r1, [pc, #44]	(2c052c <_ZN14WeaponSelectorC2EP7ASpritei+0x9c>)
  2c0500:	1c05      	adds	r5, r0, #0
  2c0502:	69a0      	ldr	r0, [r4, #24]
  2c0504:	f7be ed6a 	blx	27efdc <_stack+0x1fefdc>
  2c0508:	4909      	ldr	r1, [pc, #36]	(2c0530 <_ZN14WeaponSelectorC2EP7ASpritei+0xa0>)
  2c050a:	1c07      	adds	r7, r0, #0
  2c050c:	69e0      	ldr	r0, [r4, #28]
  2c050e:	f7be ed66 	blx	27efdc <_stack+0x1fefdc>
  2c0512:	b003      	add	sp, #12
  2c0514:	6126      	str	r6, [r4, #16]
  2c0516:	6165      	str	r5, [r4, #20]
  2c0518:	61a7      	str	r7, [r4, #24]
  2c051a:	61e0      	str	r0, [r4, #28]
  2c051c:	1c20      	adds	r0, r4, #0
  2c051e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c0520:	003b36de 	.word	0x003b36de
  2c0524:	00002730 	.word	0x00002730
  2c0528:	fff461fc 	.word	0xfff461fc
  2c052c:	41c80000 	.word	0x41c80000
  2c0530:	41a00000 	.word	0x41a00000
