/* _ZN6Player7subCashEi
 * Player::subCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51306
 * Address: 0x00328335  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51306
 * Status: analysis listing
 */

00328334 <_ZN6Player7subCashEi>:
  328334:	b570      	push	{r4, r5, r6, lr}
  328336:	23e9      	movs	r3, #233
  328338:	00db      	lsls	r3, r3, #3
  32833a:	4c0f      	ldr	r4, [pc, #60]	(328378 <_ZN6Player7subCashEi+0x44>)
  32833c:	5cc3      	ldrb	r3, [r0, r3]
  32833e:	447c      	add	r4, pc
  328340:	2b00      	cmp	r3, #0
  328342:	d002      	beq.n	32834a <_ZN6Player7subCashEi+0x16>
  328344:	2900      	cmp	r1, #0
  328346:	db00      	blt.n	32834a <_ZN6Player7subCashEi+0x16>
  328348:	bd70      	pop	{r4, r5, r6, pc}
  32834a:	4b0c      	ldr	r3, [pc, #48]	(32837c <_ZN6Player7subCashEi+0x48>)
  32834c:	1c0d      	adds	r5, r1, #0
  32834e:	58c3      	ldr	r3, [r0, r3]
  328350:	4299      	cmp	r1, r3
  328352:	dc0f      	bgt.n	328374 <_ZN6Player7subCashEi+0x40>
  328354:	4a09      	ldr	r2, [pc, #36]	(32837c <_ZN6Player7subCashEi+0x48>)
  328356:	1b5b      	subs	r3, r3, r5
  328358:	1c29      	adds	r1, r5, #0
  32835a:	5083      	str	r3, [r0, r2]
  32835c:	4b08      	ldr	r3, [pc, #32]	(328380 <_ZN6Player7subCashEi+0x4c>)
  32835e:	58e3      	ldr	r3, [r4, r3]
  328360:	6818      	ldr	r0, [r3, #0]
  328362:	f7a5 f8e9 	bl	2cd538 <_ZN18AchievementManager15recordCashSpentEi>
  328366:	4b07      	ldr	r3, [pc, #28]	(328384 <_ZN6Player7subCashEi+0x50>)
  328368:	1c29      	adds	r1, r5, #0
  32836a:	58e3      	ldr	r3, [r4, r3]
  32836c:	6818      	ldr	r0, [r3, #0]
  32836e:	f78d fbad 	bl	2b5acc <_ZN11CHudManager7subCashEi>
  328372:	e7e9      	b.n	328348 <_ZN6Player7subCashEi+0x14>
  328374:	1c1d      	adds	r5, r3, #0
  328376:	e7ed      	b.n	328354 <_ZN6Player7subCashEi+0x20>
  328378:	0034b846 	.word	0x0034b846
  32837c:	0000074c 	.word	0x0000074c
  328380:	00000950 	.word	0x00000950
  328384:	000034a4 	.word	0x000034a4
