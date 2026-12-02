/* _ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton
 * SniperControlHandler::handleAttackButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59448
 * Address: 0x002c3305  Size: 0xae
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59448
 * Status: analysis listing
 */

002c3304 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton>:
  2c3304:	b570      	push	{r4, r5, r6, lr}
  2c3306:	688b      	ldr	r3, [r1, #8]
  2c3308:	1c04      	adds	r4, r0, #0
  2c330a:	2b02      	cmp	r3, #2
  2c330c:	d025      	beq.n	2c335a <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x56>
  2c330e:	2b03      	cmp	r3, #3
  2c3310:	d022      	beq.n	2c3358 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x54>
  2c3312:	2b01      	cmp	r3, #1
  2c3314:	d012      	beq.n	2c333c <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x38>
  2c3316:	6840      	ldr	r0, [r0, #4]
  2c3318:	259e      	movs	r5, #158
  2c331a:	006d      	lsls	r5, r5, #1
  2c331c:	6803      	ldr	r3, [r0, #0]
  2c331e:	595b      	ldr	r3, [r3, r5]
  2c3320:	4798      	blx	r3
  2c3322:	f002 f965 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  2c3326:	2800      	cmp	r0, #0
  2c3328:	d022      	beq.n	2c3370 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x6c>
  2c332a:	6860      	ldr	r0, [r4, #4]
  2c332c:	239e      	movs	r3, #158
  2c332e:	005b      	lsls	r3, r3, #1
  2c3330:	6802      	ldr	r2, [r0, #0]
  2c3332:	58d3      	ldr	r3, [r2, r3]
  2c3334:	4798      	blx	r3
  2c3336:	2201      	movs	r2, #1
  2c3338:	23a3      	movs	r3, #163
  2c333a:	54c2      	strb	r2, [r0, r3]
  2c333c:	6860      	ldr	r0, [r4, #4]
  2c333e:	239e      	movs	r3, #158
  2c3340:	005b      	lsls	r3, r3, #1
  2c3342:	6802      	ldr	r2, [r0, #0]
  2c3344:	58d3      	ldr	r3, [r2, r3]
  2c3346:	4798      	blx	r3
  2c3348:	f002 f8ec 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c334c:	280f      	cmp	r0, #15
  2c334e:	d003      	beq.n	2c3358 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x54>
  2c3350:	6860      	ldr	r0, [r4, #4]
  2c3352:	2100      	movs	r1, #0
  2c3354:	f054 fe44 	bl	317fe0 <_ZN9Character9useWeaponEb>
  2c3358:	bd70      	pop	{r4, r5, r6, pc}
  2c335a:	6840      	ldr	r0, [r0, #4]
  2c335c:	239e      	movs	r3, #158
  2c335e:	005b      	lsls	r3, r3, #1
  2c3360:	6802      	ldr	r2, [r0, #0]
  2c3362:	58d3      	ldr	r3, [r2, r3]
  2c3364:	4798      	blx	r3
  2c3366:	f002 f8dd 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c336a:	280f      	cmp	r0, #15
  2c336c:	d1f4      	bne.n	2c3358 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x54>
  2c336e:	e7ef      	b.n	2c3350 <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x4c>
  2c3370:	6860      	ldr	r0, [r4, #4]
  2c3372:	6803      	ldr	r3, [r0, #0]
  2c3374:	595b      	ldr	r3, [r3, r5]
  2c3376:	4798      	blx	r3
  2c3378:	f002 f8dc 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c337c:	2800      	cmp	r0, #0
  2c337e:	dcd4      	bgt.n	2c332a <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x26>
  2c3380:	6860      	ldr	r0, [r4, #4]
  2c3382:	6803      	ldr	r3, [r0, #0]
  2c3384:	595b      	ldr	r3, [r3, r5]
  2c3386:	4798      	blx	r3
  2c3388:	1c06      	adds	r6, r0, #0
  2c338a:	6860      	ldr	r0, [r4, #4]
  2c338c:	23a0      	movs	r3, #160
  2c338e:	005b      	lsls	r3, r3, #1
  2c3390:	6802      	ldr	r2, [r0, #0]
  2c3392:	58d3      	ldr	r3, [r2, r3]
  2c3394:	4798      	blx	r3
  2c3396:	1c01      	adds	r1, r0, #0
  2c3398:	1c30      	adds	r0, r6, #0
  2c339a:	f002 fb53 	bl	2c5a44 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  2c339e:	2800      	cmp	r0, #0
  2c33a0:	d1c3      	bne.n	2c332a <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x26>
  2c33a2:	6860      	ldr	r0, [r4, #4]
  2c33a4:	6803      	ldr	r3, [r0, #0]
  2c33a6:	595b      	ldr	r3, [r3, r5]
  2c33a8:	4798      	blx	r3
  2c33aa:	6861      	ldr	r1, [r4, #4]
  2c33ac:	f003 fce8 	bl	2c6d80 <_ZN6Weapon12playDrySoundEP9Character>
  2c33b0:	e7c4      	b.n	2c333c <_ZN20SniperControlHandler18handleAttackButtonEPK15EvVirtualButton+0x38>
