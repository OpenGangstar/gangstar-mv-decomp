/* _ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf
 * Character::turnToward(glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71455
 * Address: 0x00313331  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71455
 * Status: analysis listing
 */

00313330 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf>:
  313330:	b5f0      	push	{r4, r5, r6, r7, lr}
  313332:	465f      	mov	r7, fp
  313334:	4656      	mov	r6, sl
  313336:	464d      	mov	r5, r9
  313338:	4644      	mov	r4, r8
  31333a:	b4f0      	push	{r4, r5, r6, r7}
  31333c:	6803      	ldr	r3, [r0, #0]
  31333e:	b08f      	sub	sp, #60
  313340:	ad0b      	add	r5, sp, #44
  313342:	1c04      	adds	r4, r0, #0
  313344:	6e5b      	ldr	r3, [r3, #100]
  313346:	1c0f      	adds	r7, r1, #0
  313348:	1c28      	adds	r0, r5, #0
  31334a:	1c21      	adds	r1, r4, #0
  31334c:	4693      	mov	fp, r2
  31334e:	4798      	blx	r3
  313350:	6839      	ldr	r1, [r7, #0]
  313352:	980b      	ldr	r0, [sp, #44]
  313354:	f76b ef1a 	blx	27f18c <_stack+0x1ff18c>
  313358:	6879      	ldr	r1, [r7, #4]
  31335a:	1c06      	adds	r6, r0, #0
  31335c:	6868      	ldr	r0, [r5, #4]
  31335e:	f76b ef16 	blx	27f18c <_stack+0x1ff18c>
  313362:	1c01      	adds	r1, r0, #0
  313364:	1c30      	adds	r0, r6, #0
  313366:	f76b ee3a 	blx	27efdc <_stack+0x1fefdc>
  31336a:	68b9      	ldr	r1, [r7, #8]
  31336c:	1c06      	adds	r6, r0, #0
  31336e:	68a8      	ldr	r0, [r5, #8]
  313370:	f76b ef0c 	blx	27f18c <_stack+0x1ff18c>
  313374:	1c01      	adds	r1, r0, #0
  313376:	1c30      	adds	r0, r6, #0
  313378:	f76b ee30 	blx	27efdc <_stack+0x1fefdc>
  31337c:	2100      	movs	r1, #0
  31337e:	f76b ea5c 	blx	27e838 <_stack+0x1fe838>
  313382:	2800      	cmp	r0, #0
  313384:	d14b      	bne.n	31341e <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0xee>
  313386:	4e27      	ldr	r6, [pc, #156]	(313424 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0xf4>)
  313388:	6925      	ldr	r5, [r4, #16]
  31338a:	229c      	movs	r2, #156
  31338c:	682b      	ldr	r3, [r5, #0]
  31338e:	1c28      	adds	r0, r5, #0
  313390:	589a      	ldr	r2, [r3, r2]
  313392:	4691      	mov	r9, r2
  313394:	2298      	movs	r2, #152
  313396:	589b      	ldr	r3, [r3, r2]
  313398:	4798      	blx	r3
  31339a:	ab04      	add	r3, sp, #16
  31339c:	4682      	mov	sl, r0
  31339e:	4659      	mov	r1, fp
  3133a0:	1c30      	adds	r0, r6, #0
  3133a2:	4698      	mov	r8, r3
  3133a4:	f76b eef2 	blx	27f18c <_stack+0x1ff18c>
  3133a8:	491f      	ldr	r1, [pc, #124]	(313428 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0xf8>)
  3133aa:	f76b eef0 	blx	27f18c <_stack+0x1ff18c>
  3133ae:	1c01      	adds	r1, r0, #0
  3133b0:	4640      	mov	r0, r8
  3133b2:	f7ff ff59 	bl	313268 <_ZN6glitch4core10quaternion3setEfff.clone.1>
  3133b6:	4642      	mov	r2, r8
  3133b8:	4668      	mov	r0, sp
  3133ba:	4651      	mov	r1, sl
  3133bc:	f7f8 fd30 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  3133c0:	1c28      	adds	r0, r5, #0
  3133c2:	4669      	mov	r1, sp
  3133c4:	47c8      	blx	r9
  3133c6:	6823      	ldr	r3, [r4, #0]
  3133c8:	ad08      	add	r5, sp, #32
  3133ca:	1c21      	adds	r1, r4, #0
  3133cc:	6e9b      	ldr	r3, [r3, #104]
  3133ce:	1c28      	adds	r0, r5, #0
  3133d0:	4798      	blx	r3
  3133d2:	6839      	ldr	r1, [r7, #0]
  3133d4:	9808      	ldr	r0, [sp, #32]
  3133d6:	f76b eeda 	blx	27f18c <_stack+0x1ff18c>
  3133da:	6879      	ldr	r1, [r7, #4]
  3133dc:	1c06      	adds	r6, r0, #0
  3133de:	6868      	ldr	r0, [r5, #4]
  3133e0:	f76b eed4 	blx	27f18c <_stack+0x1ff18c>
  3133e4:	1c01      	adds	r1, r0, #0
  3133e6:	1c30      	adds	r0, r6, #0
  3133e8:	f76b edf8 	blx	27efdc <_stack+0x1fefdc>
  3133ec:	68b9      	ldr	r1, [r7, #8]
  3133ee:	1c06      	adds	r6, r0, #0
  3133f0:	68a8      	ldr	r0, [r5, #8]
  3133f2:	f76b eecc 	blx	27f18c <_stack+0x1ff18c>
  3133f6:	1c01      	adds	r1, r0, #0
  3133f8:	1c30      	adds	r0, r6, #0
  3133fa:	f76b edf0 	blx	27efdc <_stack+0x1fefdc>
  3133fe:	490b      	ldr	r1, [pc, #44]	(31342c <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0xfc>)
  313400:	2400      	movs	r4, #0
  313402:	f76b ebee 	blx	27ebe0 <_stack+0x1febe0>
  313406:	2800      	cmp	r0, #0
  313408:	d000      	beq.n	31340c <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0xdc>
  31340a:	2401      	movs	r4, #1
  31340c:	0624      	lsls	r4, r4, #24
  31340e:	b00f      	add	sp, #60
  313410:	0e20      	lsrs	r0, r4, #24
  313412:	bc3c      	pop	{r2, r3, r4, r5}
  313414:	4690      	mov	r8, r2
  313416:	4699      	mov	r9, r3
  313418:	46a2      	mov	sl, r4
  31341a:	46ab      	mov	fp, r5
  31341c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31341e:	26fe      	movs	r6, #254
  313420:	05b6      	lsls	r6, r6, #22
  313422:	e7b1      	b.n	313388 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0x58>
  313424:	bf800000 	.word	0xbf800000
  313428:	bc8efa35 	.word	0xbc8efa35
  31342c:	bf7d70a4 	.word	0xbf7d70a4
