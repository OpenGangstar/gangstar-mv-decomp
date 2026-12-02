/* _ZN14WeaponSelector12processTouchEl
 * WeaponSelector::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70678
 * Address: 0x002c029d  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70678
 * Status: analysis listing
 */

002c029c <_ZN14WeaponSelector12processTouchEl>:
  2c029c:	b570      	push	{r4, r5, r6, lr}
  2c029e:	4c1e      	ldr	r4, [pc, #120]	(2c0318 <_ZN14WeaponSelector12processTouchEl+0x7c>)
  2c02a0:	68c3      	ldr	r3, [r0, #12]
  2c02a2:	b088      	sub	sp, #32
  2c02a4:	447c      	add	r4, pc
  2c02a6:	1c05      	adds	r5, r0, #0
  2c02a8:	07da      	lsls	r2, r3, #31
  2c02aa:	d518      	bpl.n	2c02de <_ZN14WeaponSelector12processTouchEl+0x42>
  2c02ac:	2602      	movs	r6, #2
  2c02ae:	401e      	ands	r6, r3
  2c02b0:	d117      	bne.n	2c02e2 <_ZN14WeaponSelector12processTouchEl+0x46>
  2c02b2:	4b1a      	ldr	r3, [pc, #104]	(2c031c <_ZN14WeaponSelector12processTouchEl+0x80>)
  2c02b4:	6daa      	ldr	r2, [r5, #88]
  2c02b6:	4669      	mov	r1, sp
  2c02b8:	58e3      	ldr	r3, [r4, r3]
  2c02ba:	9602      	str	r6, [sp, #8]
  2c02bc:	9203      	str	r2, [sp, #12]
  2c02be:	6818      	ldr	r0, [r3, #0]
  2c02c0:	230d      	movs	r3, #13
  2c02c2:	9301      	str	r3, [sp, #4]
  2c02c4:	4b16      	ldr	r3, [pc, #88]	(2c0320 <_ZN14WeaponSelector12processTouchEl+0x84>)
  2c02c6:	58e3      	ldr	r3, [r4, r3]
  2c02c8:	3308      	adds	r3, #8
  2c02ca:	9300      	str	r3, [sp, #0]
  2c02cc:	f0b0 fe96 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2c02d0:	66ae      	str	r6, [r5, #104]
  2c02d2:	68eb      	ldr	r3, [r5, #12]
  2c02d4:	07da      	lsls	r2, r3, #31
  2c02d6:	d502      	bpl.n	2c02de <_ZN14WeaponSelector12processTouchEl+0x42>
  2c02d8:	2202      	movs	r2, #2
  2c02da:	4313      	orrs	r3, r2
  2c02dc:	60eb      	str	r3, [r5, #12]
  2c02de:	b008      	add	sp, #32
  2c02e0:	bd70      	pop	{r4, r5, r6, pc}
  2c02e2:	4b10      	ldr	r3, [pc, #64]	(2c0324 <_ZN14WeaponSelector12processTouchEl+0x88>)
  2c02e4:	58e3      	ldr	r3, [r4, r3]
  2c02e6:	6818      	ldr	r0, [r3, #0]
  2c02e8:	6803      	ldr	r3, [r0, #0]
  2c02ea:	6d1b      	ldr	r3, [r3, #80]
  2c02ec:	4798      	blx	r3
  2c02ee:	2800      	cmp	r0, #0
  2c02f0:	d000      	beq.n	2c02f4 <_ZN14WeaponSelector12processTouchEl+0x58>
  2c02f2:	66a8      	str	r0, [r5, #104]
  2c02f4:	4b09      	ldr	r3, [pc, #36]	(2c031c <_ZN14WeaponSelector12processTouchEl+0x80>)
  2c02f6:	a904      	add	r1, sp, #16
  2c02f8:	6daa      	ldr	r2, [r5, #88]
  2c02fa:	58e3      	ldr	r3, [r4, r3]
  2c02fc:	60ca      	str	r2, [r1, #12]
  2c02fe:	6818      	ldr	r0, [r3, #0]
  2c0300:	230d      	movs	r3, #13
  2c0302:	604b      	str	r3, [r1, #4]
  2c0304:	4b06      	ldr	r3, [pc, #24]	(2c0320 <_ZN14WeaponSelector12processTouchEl+0x84>)
  2c0306:	58e3      	ldr	r3, [r4, r3]
  2c0308:	3308      	adds	r3, #8
  2c030a:	9304      	str	r3, [sp, #16]
  2c030c:	2301      	movs	r3, #1
  2c030e:	608b      	str	r3, [r1, #8]
  2c0310:	f0b0 fe74 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2c0314:	e7dd      	b.n	2c02d2 <_ZN14WeaponSelector12processTouchEl+0x36>
  2c0316:	46c0      	nop			(mov r8, r8)
  2c0318:	003b38e0 	.word	0x003b38e0
  2c031c:	00000504 	.word	0x00000504
  2c0320:	00001724 	.word	0x00001724
  2c0324:	00000554 	.word	0x00000554
