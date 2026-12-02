/* _ZN17GameObjectManager19GetMetatypeFromNameEPKc
 * GameObjectManager::GetMetatypeFromName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46148
 * Address: 0x0029e29d  Size: 0x10c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46148
 * Status: analysis listing
 */

0029e29c <_ZN17GameObjectManager19GetMetatypeFromNameEPKc>:
  29e29c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29e29e:	465f      	mov	r7, fp
  29e2a0:	4656      	mov	r6, sl
  29e2a2:	464d      	mov	r5, r9
  29e2a4:	4644      	mov	r4, r8
  29e2a6:	b4f0      	push	{r4, r5, r6, r7}
  29e2a8:	4a38      	ldr	r2, [pc, #224]	(29e38c <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xf0>)
  29e2aa:	4c39      	ldr	r4, [pc, #228]	(29e390 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xf4>)
  29e2ac:	4b39      	ldr	r3, [pc, #228]	(29e394 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xf8>)
  29e2ae:	4693      	mov	fp, r2
  29e2b0:	44fb      	add	fp, pc
  29e2b2:	44a5      	add	sp, r4
  29e2b4:	1c06      	adds	r6, r0, #0
  29e2b6:	4658      	mov	r0, fp
  29e2b8:	9305      	str	r3, [sp, #20]
  29e2ba:	58c3      	ldr	r3, [r0, r3]
  29e2bc:	9104      	str	r1, [sp, #16]
  29e2be:	4936      	ldr	r1, [pc, #216]	(29e398 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xfc>)
  29e2c0:	681b      	ldr	r3, [r3, #0]
  29e2c2:	4469      	add	r1, sp
  29e2c4:	600b      	str	r3, [r1, #0]
  29e2c6:	2381      	movs	r3, #129
  29e2c8:	00db      	lsls	r3, r3, #3
  29e2ca:	58f2      	ldr	r2, [r6, r3]
  29e2cc:	2a00      	cmp	r2, #0
  29e2ce:	dd56      	ble.n	29e37e <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xe2>
  29e2d0:	4932      	ldr	r1, [pc, #200]	(29e39c <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0x100>)
  29e2d2:	2001      	movs	r0, #1
  29e2d4:	4240      	negs	r0, r0
  29e2d6:	9101      	str	r1, [sp, #4]
  29e2d8:	4931      	ldr	r1, [pc, #196]	(29e3a0 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0x104>)
  29e2da:	2282      	movs	r2, #130
  29e2dc:	2400      	movs	r4, #0
  29e2de:	9003      	str	r0, [sp, #12]
  29e2e0:	00d0      	lsls	r0, r2, #3
  29e2e2:	9402      	str	r4, [sp, #8]
  29e2e4:	af0b      	add	r7, sp, #44
  29e2e6:	ad07      	add	r5, sp, #28
  29e2e8:	4680      	mov	r8, r0
  29e2ea:	468a      	mov	sl, r1
  29e2ec:	4699      	mov	r9, r3
  29e2ee:	4640      	mov	r0, r8
  29e2f0:	5832      	ldr	r2, [r6, r0]
  29e2f2:	4650      	mov	r0, sl
  29e2f4:	5831      	ldr	r1, [r6, r0]
  29e2f6:	00a3      	lsls	r3, r4, #2
  29e2f8:	58d2      	ldr	r2, [r2, r3]
  29e2fa:	1c38      	adds	r0, r7, #0
  29e2fc:	58cb      	ldr	r3, [r1, r3]
  29e2fe:	2101      	movs	r1, #1
  29e300:	f0cb f85a 	bl	3693b8 <_ZN12BufferStreamC1EiiPv>
  29e304:	1c28      	adds	r0, r5, #0
  29e306:	1c39      	adds	r1, r7, #0
  29e308:	2200      	movs	r2, #0
  29e30a:	f0cb fb1f 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  29e30e:	1c28      	adds	r0, r5, #0
  29e310:	f0cb f9a8 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e314:	3001      	adds	r0, #1
  29e316:	d013      	beq.n	29e340 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xa4>
  29e318:	1c28      	adds	r0, r5, #0
  29e31a:	f0cb f9a3 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e31e:	9000      	str	r0, [sp, #0]
  29e320:	1c38      	adds	r0, r7, #0
  29e322:	f0ca fe55 	bl	368fd0 <_ZNK12BufferStream6GetPtrEv>
  29e326:	9a00      	ldr	r2, [sp, #0]
  29e328:	9b02      	ldr	r3, [sp, #8]
  29e32a:	1c01      	adds	r1, r0, #0
  29e32c:	429a      	cmp	r2, r3
  29e32e:	dd07      	ble.n	29e340 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xa4>
  29e330:	9804      	ldr	r0, [sp, #16]
  29e332:	f7e0 e878 	blx	27e424 <_stack+0x1fe424>
  29e336:	2800      	cmp	r0, #0
  29e338:	d102      	bne.n	29e340 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xa4>
  29e33a:	9800      	ldr	r0, [sp, #0]
  29e33c:	9403      	str	r4, [sp, #12]
  29e33e:	9002      	str	r0, [sp, #8]
  29e340:	9a01      	ldr	r2, [sp, #4]
  29e342:	4659      	mov	r1, fp
  29e344:	1c38      	adds	r0, r7, #0
  29e346:	588b      	ldr	r3, [r1, r2]
  29e348:	3401      	adds	r4, #1
  29e34a:	3308      	adds	r3, #8
  29e34c:	602b      	str	r3, [r5, #0]
  29e34e:	f0ca fedf 	bl	369110 <_ZN12BufferStreamD1Ev>
  29e352:	4648      	mov	r0, r9
  29e354:	5833      	ldr	r3, [r6, r0]
  29e356:	42a3      	cmp	r3, r4
  29e358:	dcc9      	bgt.n	29e2ee <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0x52>
  29e35a:	9a05      	ldr	r2, [sp, #20]
  29e35c:	4659      	mov	r1, fp
  29e35e:	9803      	ldr	r0, [sp, #12]
  29e360:	588b      	ldr	r3, [r1, r2]
  29e362:	490d      	ldr	r1, [pc, #52]	(29e398 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xfc>)
  29e364:	4469      	add	r1, sp
  29e366:	680a      	ldr	r2, [r1, #0]
  29e368:	681b      	ldr	r3, [r3, #0]
  29e36a:	429a      	cmp	r2, r3
  29e36c:	d10b      	bne.n	29e386 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xea>
  29e36e:	4b0d      	ldr	r3, [pc, #52]	(29e3a4 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0x108>)
  29e370:	449d      	add	sp, r3
  29e372:	bc3c      	pop	{r2, r3, r4, r5}
  29e374:	4690      	mov	r8, r2
  29e376:	4699      	mov	r9, r3
  29e378:	46a2      	mov	sl, r4
  29e37a:	46ab      	mov	fp, r5
  29e37c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29e37e:	2201      	movs	r2, #1
  29e380:	4252      	negs	r2, r2
  29e382:	9203      	str	r2, [sp, #12]
  29e384:	e7e9      	b.n	29e35a <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0xbe>
  29e386:	f7e0 ea64 	blx	27e850 <_stack+0x1fe850>
  29e38a:	46c0      	nop			(mov r8, r8)
  29e38c:	003d58d4 	.word	0x003d58d4
  29e390:	fffffbac 	.word	0xfffffbac
  29e394:	00002ec8 	.word	0x00002ec8
  29e398:	0000044c 	.word	0x0000044c
  29e39c:	00002348 	.word	0x00002348
  29e3a0:	0000040c 	.word	0x0000040c
  29e3a4:	00000454 	.word	0x00000454
