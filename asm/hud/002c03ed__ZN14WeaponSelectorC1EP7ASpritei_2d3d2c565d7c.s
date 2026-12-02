/* _ZN14WeaponSelectorC1EP7ASpritei
 * WeaponSelector::WeaponSelector(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57211
 * Address: 0x002c03ed  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57211
 * Status: analysis listing
 */

002c03ec <_ZN14WeaponSelectorC1EP7ASpritei>:
  2c03ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c03ee:	b083      	sub	sp, #12
  2c03f0:	2301      	movs	r3, #1
  2c03f2:	9300      	str	r3, [sp, #0]
  2c03f4:	4d21      	ldr	r5, [pc, #132]	(2c047c <_ZN14WeaponSelectorC1EP7ASpritei+0x90>)
  2c03f6:	2306      	movs	r3, #6
  2c03f8:	1c04      	adds	r4, r0, #0
  2c03fa:	1c0e      	adds	r6, r1, #0
  2c03fc:	f7f8 fe8a 	bl	2b9114 <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2c0400:	4b1f      	ldr	r3, [pc, #124]	(2c0480 <_ZN14WeaponSelectorC1EP7ASpritei+0x94>)
  2c0402:	447d      	add	r5, pc
  2c0404:	491f      	ldr	r1, [pc, #124]	(2c0484 <_ZN14WeaponSelectorC1EP7ASpritei+0x98>)
  2c0406:	58eb      	ldr	r3, [r5, r3]
  2c0408:	202c      	movs	r0, #44
  2c040a:	1869      	adds	r1, r5, r1
  2c040c:	1c1a      	adds	r2, r3, #0
  2c040e:	3370      	adds	r3, #112
  2c0410:	60a3      	str	r3, [r4, #8]
  2c0412:	2300      	movs	r3, #0
  2c0414:	6623      	str	r3, [r4, #96]
  2c0416:	23fa      	movs	r3, #250
  2c0418:	00db      	lsls	r3, r3, #3
  2c041a:	63a3      	str	r3, [r4, #56]
  2c041c:	23fa      	movs	r3, #250
  2c041e:	3208      	adds	r2, #8
  2c0420:	009b      	lsls	r3, r3, #2
  2c0422:	6022      	str	r2, [r4, #0]
  2c0424:	63e3      	str	r3, [r4, #60]
  2c0426:	324c      	adds	r2, #76
  2c0428:	2364      	movs	r3, #100
  2c042a:	6062      	str	r2, [r4, #4]
  2c042c:	6363      	str	r3, [r4, #52]
  2c042e:	2218      	movs	r2, #24
  2c0430:	2301      	movs	r3, #1
  2c0432:	f7c1 f875 	bl	281520 <_Z11CustomAllocjPKcii>
  2c0436:	1c05      	adds	r5, r0, #0
  2c0438:	f0a2 fe02 	bl	363040 <_ZN10AnimObjectC1Ev>
  2c043c:	6665      	str	r5, [r4, #100]
  2c043e:	62ae      	str	r6, [r5, #40]
  2c0440:	6e60      	ldr	r0, [r4, #100]
  2c0442:	210f      	movs	r1, #15
  2c0444:	f0a2 fe52 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c0448:	6920      	ldr	r0, [r4, #16]
  2c044a:	490f      	ldr	r1, [pc, #60]	(2c0488 <_ZN14WeaponSelectorC1EP7ASpritei+0x9c>)
  2c044c:	f7be ea2a 	blx	27e8a4 <_stack+0x1fe8a4>
  2c0450:	490e      	ldr	r1, [pc, #56]	(2c048c <_ZN14WeaponSelectorC1EP7ASpritei+0xa0>)
  2c0452:	1c06      	adds	r6, r0, #0
  2c0454:	6960      	ldr	r0, [r4, #20]
  2c0456:	f7be ea26 	blx	27e8a4 <_stack+0x1fe8a4>
  2c045a:	490b      	ldr	r1, [pc, #44]	(2c0488 <_ZN14WeaponSelectorC1EP7ASpritei+0x9c>)
  2c045c:	1c05      	adds	r5, r0, #0
  2c045e:	69a0      	ldr	r0, [r4, #24]
  2c0460:	f7be edbc 	blx	27efdc <_stack+0x1fefdc>
  2c0464:	4909      	ldr	r1, [pc, #36]	(2c048c <_ZN14WeaponSelectorC1EP7ASpritei+0xa0>)
  2c0466:	1c07      	adds	r7, r0, #0
  2c0468:	69e0      	ldr	r0, [r4, #28]
  2c046a:	f7be edb8 	blx	27efdc <_stack+0x1fefdc>
  2c046e:	b003      	add	sp, #12
  2c0470:	6126      	str	r6, [r4, #16]
  2c0472:	6165      	str	r5, [r4, #20]
  2c0474:	61a7      	str	r7, [r4, #24]
  2c0476:	61e0      	str	r0, [r4, #28]
  2c0478:	1c20      	adds	r0, r4, #0
  2c047a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c047c:	003b3782 	.word	0x003b3782
  2c0480:	00002730 	.word	0x00002730
  2c0484:	fff461fc 	.word	0xfff461fc
  2c0488:	41c80000 	.word	0x41c80000
  2c048c:	41a00000 	.word	0x41a00000
