/* _ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE
 * RenderFX::Load(char const*, gameswf::player_context*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55023
 * Address: 0x003b34d9  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55023
 * Status: analysis listing
 */

003b34d8 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE>:
  3b34d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b34da:	4657      	mov	r7, sl
  3b34dc:	4646      	mov	r6, r8
  3b34de:	b4c0      	push	{r6, r7}
  3b34e0:	4e48      	ldr	r6, [pc, #288]	(3b3604 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x12c>)
  3b34e2:	1c17      	adds	r7, r2, #0
  3b34e4:	4a48      	ldr	r2, [pc, #288]	(3b3608 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x130>)
  3b34e6:	447e      	add	r6, pc
  3b34e8:	b08d      	sub	sp, #52
  3b34ea:	58b3      	ldr	r3, [r6, r2]
  3b34ec:	1c05      	adds	r5, r0, #0
  3b34ee:	1c0c      	adds	r4, r1, #0
  3b34f0:	681b      	ldr	r3, [r3, #0]
  3b34f2:	4692      	mov	sl, r2
  3b34f4:	930b      	str	r3, [sp, #44]
  3b34f6:	2f00      	cmp	r7, #0
  3b34f8:	d100      	bne.n	3b34fc <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x24>
  3b34fa:	e07c      	b.n	3b35f6 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x11e>
  3b34fc:	1c28      	adds	r0, r5, #0
  3b34fe:	3044      	adds	r0, #68
  3b3500:	1c21      	adds	r1, r4, #0
  3b3502:	f7d4 f8c7 	bl	387694 <_ZN7gameswf9tu_stringaSEPKc>
  3b3506:	2100      	movs	r1, #0
  3b3508:	20e0      	movs	r0, #224
  3b350a:	f7c4 f9e1 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b350e:	1c39      	adds	r1, r7, #0
  3b3510:	4680      	mov	r8, r0
  3b3512:	f7d6 f9d5 	bl	3898c0 <_ZN7gameswf6playerC1EPNS_14player_contextE>
  3b3516:	1c28      	adds	r0, r5, #0
  3b3518:	3038      	adds	r0, #56
  3b351a:	4641      	mov	r1, r8
  3b351c:	f7fd fe4a 	bl	3b11b4 <_ZN7gameswf9smart_ptrINS_6playerEE7set_refEPS1_>
  3b3520:	6baa      	ldr	r2, [r5, #56]
  3b3522:	2394      	movs	r3, #148
  3b3524:	af06      	add	r7, sp, #24
  3b3526:	50d5      	str	r5, [r2, r3]
  3b3528:	2301      	movs	r3, #1
  3b352a:	703b      	strb	r3, [r7, #0]
  3b352c:	2300      	movs	r3, #0
  3b352e:	707b      	strb	r3, [r7, #1]
  3b3530:	1c20      	adds	r0, r4, #0
  3b3532:	f6ca efae 	blx	27e490 <_stack+0x1fe490>
  3b3536:	1822      	adds	r2, r4, r0
  3b3538:	4294      	cmp	r4, r2
  3b353a:	d93b      	bls.n	3b35b4 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0xdc>
  3b353c:	1b12      	subs	r2, r2, r4
  3b353e:	3201      	adds	r2, #1
  3b3540:	2a00      	cmp	r2, #0
  3b3542:	dd14      	ble.n	3b356e <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x96>
  3b3544:	ab01      	add	r3, sp, #4
  3b3546:	4698      	mov	r8, r3
  3b3548:	1c18      	adds	r0, r3, #0
  3b354a:	1c21      	adds	r1, r4, #0
  3b354c:	f7c3 fd50 	bl	376ff0 <_ZN7gameswf9tu_stringC1EPKci>
  3b3550:	4642      	mov	r2, r8
  3b3552:	2300      	movs	r3, #0
  3b3554:	56d3      	ldrsb	r3, [r2, r3]
  3b3556:	4669      	mov	r1, sp
  3b3558:	6ba8      	ldr	r0, [r5, #56]
  3b355a:	3105      	adds	r1, #5
  3b355c:	3301      	adds	r3, #1
  3b355e:	d034      	beq.n	3b35ca <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0xf2>
  3b3560:	f7d4 f8b4 	bl	3876cc <_ZN7gameswf6player11set_workdirEPKc>
  3b3564:	4642      	mov	r2, r8
  3b3566:	2300      	movs	r3, #0
  3b3568:	56d3      	ldrsb	r3, [r2, r3]
  3b356a:	3301      	adds	r3, #1
  3b356c:	d036      	beq.n	3b35dc <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x104>
  3b356e:	2300      	movs	r3, #0
  3b3570:	56fb      	ldrsb	r3, [r7, r3]
  3b3572:	3301      	adds	r3, #1
  3b3574:	d03a      	beq.n	3b35ec <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x114>
  3b3576:	6ba9      	ldr	r1, [r5, #56]
  3b3578:	4668      	mov	r0, sp
  3b357a:	1c22      	adds	r2, r4, #0
  3b357c:	f7d9 f844 	bl	38c608 <_ZN7gameswf6player9load_fileEPKc>
  3b3580:	1c28      	adds	r0, r5, #0
  3b3582:	303c      	adds	r0, #60
  3b3584:	9900      	ldr	r1, [sp, #0]
  3b3586:	f7c8 f845 	bl	37b614 <_ZN7gameswf9smart_ptrINS_4rootEE7set_refEPS1_>
  3b358a:	9800      	ldr	r0, [sp, #0]
  3b358c:	2800      	cmp	r0, #0
  3b358e:	d001      	beq.n	3b3594 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0xbc>
  3b3590:	f7c8 f836 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b3594:	6beb      	ldr	r3, [r5, #60]
  3b3596:	1c28      	adds	r0, r5, #0
  3b3598:	6919      	ldr	r1, [r3, #16]
  3b359a:	f7fd fabb 	bl	3b0b14 <_ZN8RenderFX10SetContextEPN7gameswf9characterE>
  3b359e:	4652      	mov	r2, sl
  3b35a0:	58b3      	ldr	r3, [r6, r2]
  3b35a2:	9a0b      	ldr	r2, [sp, #44]
  3b35a4:	681b      	ldr	r3, [r3, #0]
  3b35a6:	429a      	cmp	r2, r3
  3b35a8:	d129      	bne.n	3b35fe <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x126>
  3b35aa:	b00d      	add	sp, #52
  3b35ac:	bc0c      	pop	{r2, r3}
  3b35ae:	4690      	mov	r8, r2
  3b35b0:	469a      	mov	sl, r3
  3b35b2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b35b4:	7813      	ldrb	r3, [r2, #0]
  3b35b6:	061b      	lsls	r3, r3, #24
  3b35b8:	161b      	asrs	r3, r3, #24
  3b35ba:	2b2f      	cmp	r3, #47
  3b35bc:	d0be      	beq.n	3b353c <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x64>
  3b35be:	2b5c      	cmp	r3, #92
  3b35c0:	d0bc      	beq.n	3b353c <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x64>
  3b35c2:	3a01      	subs	r2, #1
  3b35c4:	4294      	cmp	r4, r2
  3b35c6:	d9f5      	bls.n	3b35b4 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0xdc>
  3b35c8:	e7b8      	b.n	3b353c <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x64>
  3b35ca:	4643      	mov	r3, r8
  3b35cc:	68d9      	ldr	r1, [r3, #12]
  3b35ce:	f7d4 f87d 	bl	3876cc <_ZN7gameswf6player11set_workdirEPKc>
  3b35d2:	4642      	mov	r2, r8
  3b35d4:	2300      	movs	r3, #0
  3b35d6:	56d3      	ldrsb	r3, [r2, r3]
  3b35d8:	3301      	adds	r3, #1
  3b35da:	d1c8      	bne.n	3b356e <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x96>
  3b35dc:	68d0      	ldr	r0, [r2, #12]
  3b35de:	6891      	ldr	r1, [r2, #8]
  3b35e0:	f7c4 f940 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b35e4:	2300      	movs	r3, #0
  3b35e6:	56fb      	ldrsb	r3, [r7, r3]
  3b35e8:	3301      	adds	r3, #1
  3b35ea:	d1c4      	bne.n	3b3576 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x9e>
  3b35ec:	68f8      	ldr	r0, [r7, #12]
  3b35ee:	68b9      	ldr	r1, [r7, #8]
  3b35f0:	f7c4 f938 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b35f4:	e7bf      	b.n	3b3576 <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x9e>
  3b35f6:	4b05      	ldr	r3, [pc, #20]	(3b360c <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x134>)
  3b35f8:	58f3      	ldr	r3, [r6, r3]
  3b35fa:	681f      	ldr	r7, [r3, #0]
  3b35fc:	e77e      	b.n	3b34fc <_ZN8RenderFX4LoadEPKcPN7gameswf14player_contextE+0x24>
  3b35fe:	f6cb e928 	blx	27e850 <_stack+0x1fe850>
  3b3602:	46c0      	nop			(mov r8, r8)
  3b3604:	002c069e 	.word	0x002c069e
  3b3608:	00002ec8 	.word	0x00002ec8
  3b360c:	000034b0 	.word	0x000034b0
