/* _ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67551
 * Address: 0x002c24ed  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67551
 * Status: analysis listing
 */

002c24ec <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  2c24ec:	b510      	push	{r4, lr}
  2c24ee:	4b1c      	ldr	r3, [pc, #112]	(2c2560 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x74>)
  2c24f0:	68ca      	ldr	r2, [r1, #12]
  2c24f2:	447b      	add	r3, pc
  2c24f4:	2a0b      	cmp	r2, #11
  2c24f6:	d807      	bhi.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c24f8:	4c1a      	ldr	r4, [pc, #104]	(2c2564 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x78>)
  2c24fa:	0092      	lsls	r2, r2, #2
  2c24fc:	191c      	adds	r4, r3, r4
  2c24fe:	58a2      	ldr	r2, [r4, r2]
  2c2500:	1914      	adds	r4, r2, r4
  2c2502:	46a7      	mov	pc, r4
  2c2504:	f7ff ff1c 	bl	2c2340 <_ZN20FlyingControlHandler19handleMiniMapButtonEPK15EvVirtualButton>
  2c2508:	bd10      	pop	{r4, pc}
  2c250a:	f7ff febf 	bl	2c228c <_ZN20FlyingControlHandler17handleRadioButtonEPK15EvVirtualButton>
  2c250e:	e7fb      	b.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c2510:	f7ff ff9e 	bl	2c2450 <_ZN20FlyingControlHandler18handleAttackButtonEPK15EvVirtualButton>
  2c2514:	e7f8      	b.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c2516:	f7ff ff33 	bl	2c2380 <_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton>
  2c251a:	e7f5      	b.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c251c:	4a12      	ldr	r2, [pc, #72]	(2c2568 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x7c>)
  2c251e:	21fe      	movs	r1, #254
  2c2520:	0589      	lsls	r1, r1, #22
  2c2522:	589b      	ldr	r3, [r3, r2]
  2c2524:	681b      	ldr	r3, [r3, #0]
  2c2526:	685a      	ldr	r2, [r3, #4]
  2c2528:	1d18      	adds	r0, r3, #4
  2c252a:	23e0      	movs	r3, #224
  2c252c:	58d3      	ldr	r3, [r2, r3]
  2c252e:	4798      	blx	r3
  2c2530:	e7ea      	b.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c2532:	4a0d      	ldr	r2, [pc, #52]	(2c2568 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x7c>)
  2c2534:	21fe      	movs	r1, #254
  2c2536:	0589      	lsls	r1, r1, #22
  2c2538:	589b      	ldr	r3, [r3, r2]
  2c253a:	681b      	ldr	r3, [r3, #0]
  2c253c:	685a      	ldr	r2, [r3, #4]
  2c253e:	1d18      	adds	r0, r3, #4
  2c2540:	23e4      	movs	r3, #228
  2c2542:	58d3      	ldr	r3, [r2, r3]
  2c2544:	4798      	blx	r3
  2c2546:	e7df      	b.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c2548:	2201      	movs	r2, #1
  2c254a:	f7ff ff6f 	bl	2c242c <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  2c254e:	e7db      	b.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c2550:	2201      	movs	r2, #1
  2c2552:	4252      	negs	r2, r2
  2c2554:	f7ff ff6a 	bl	2c242c <_ZN20FlyingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  2c2558:	e7d6      	b.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c255a:	f7ff febb 	bl	2c22d4 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>
  2c255e:	e7d3      	b.n	2c2508 <_ZN20FlyingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x1c>
  2c2560:	003b1692 	.word	0x003b1692
  2c2564:	fff464f4 	.word	0xfff464f4
  2c2568:	00002844 	.word	0x00002844
