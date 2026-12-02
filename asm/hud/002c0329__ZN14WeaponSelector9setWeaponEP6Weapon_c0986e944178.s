/* _ZN14WeaponSelector9setWeaponEP6Weapon
 * WeaponSelector::setWeapon(Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56626
 * Address: 0x002c0329  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56626
 * Status: analysis listing
 */

002c0328 <_ZN14WeaponSelector9setWeaponEP6Weapon>:
  2c0328:	b570      	push	{r4, r5, r6, lr}
  2c032a:	4c2e      	ldr	r4, [pc, #184]	(2c03e4 <_ZN14WeaponSelector9setWeaponEP6Weapon+0xbc>)
  2c032c:	1c05      	adds	r5, r0, #0
  2c032e:	6601      	str	r1, [r0, #96]
  2c0330:	447c      	add	r4, pc
  2c0332:	2900      	cmp	r1, #0
  2c0334:	d004      	beq.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c0336:	1c08      	adds	r0, r1, #0
  2c0338:	f005 f8f4 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c033c:	280f      	cmp	r0, #15
  2c033e:	d900      	bls.n	2c0342 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x1a>
  2c0340:	bd70      	pop	{r4, r5, r6, pc}
  2c0342:	4b29      	ldr	r3, [pc, #164]	(2c03e8 <_ZN14WeaponSelector9setWeaponEP6Weapon+0xc0>)
  2c0344:	0080      	lsls	r0, r0, #2
  2c0346:	18e4      	adds	r4, r4, r3
  2c0348:	5823      	ldr	r3, [r4, r0]
  2c034a:	191c      	adds	r4, r3, r4
  2c034c:	46a7      	mov	pc, r4
  2c034e:	6e68      	ldr	r0, [r5, #100]
  2c0350:	2118      	movs	r1, #24
  2c0352:	f0a2 fecb 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c0356:	e7f3      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c0358:	6e68      	ldr	r0, [r5, #100]
  2c035a:	210f      	movs	r1, #15
  2c035c:	f0a2 fec6 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c0360:	e7ee      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c0362:	6e68      	ldr	r0, [r5, #100]
  2c0364:	2137      	movs	r1, #55
  2c0366:	f0a2 fec1 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c036a:	e7e9      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c036c:	6e68      	ldr	r0, [r5, #100]
  2c036e:	2110      	movs	r1, #16
  2c0370:	f0a2 febc 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c0374:	e7e4      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c0376:	6e68      	ldr	r0, [r5, #100]
  2c0378:	213b      	movs	r1, #59
  2c037a:	f0a2 feb7 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c037e:	e7df      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c0380:	6e68      	ldr	r0, [r5, #100]
  2c0382:	2117      	movs	r1, #23
  2c0384:	f0a2 feb2 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c0388:	e7da      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c038a:	6e68      	ldr	r0, [r5, #100]
  2c038c:	2115      	movs	r1, #21
  2c038e:	f0a2 fead 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c0392:	e7d5      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c0394:	6e68      	ldr	r0, [r5, #100]
  2c0396:	2111      	movs	r1, #17
  2c0398:	f0a2 fea8 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c039c:	e7d0      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c039e:	6e68      	ldr	r0, [r5, #100]
  2c03a0:	2116      	movs	r1, #22
  2c03a2:	f0a2 fea3 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c03a6:	e7cb      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c03a8:	6e68      	ldr	r0, [r5, #100]
  2c03aa:	2112      	movs	r1, #18
  2c03ac:	f0a2 fe9e 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c03b0:	e7c6      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c03b2:	6e68      	ldr	r0, [r5, #100]
  2c03b4:	2138      	movs	r1, #56
  2c03b6:	f0a2 fe99 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c03ba:	e7c1      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c03bc:	6e68      	ldr	r0, [r5, #100]
  2c03be:	2113      	movs	r1, #19
  2c03c0:	f0a2 fe94 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c03c4:	e7bc      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c03c6:	6e68      	ldr	r0, [r5, #100]
  2c03c8:	2139      	movs	r1, #57
  2c03ca:	f0a2 fe8f 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c03ce:	e7b7      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c03d0:	6e68      	ldr	r0, [r5, #100]
  2c03d2:	213a      	movs	r1, #58
  2c03d4:	f0a2 fe8a 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c03d8:	e7b2      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c03da:	6e68      	ldr	r0, [r5, #100]
  2c03dc:	2114      	movs	r1, #20
  2c03de:	f0a2 fe85 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2c03e2:	e7ad      	b.n	2c0340 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x18>
  2c03e4:	003b3854 	.word	0x003b3854
  2c03e8:	fff461bc 	.word	0xfff461bc
