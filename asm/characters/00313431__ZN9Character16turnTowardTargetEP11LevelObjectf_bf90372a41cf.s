/* _ZN9Character16turnTowardTargetEP11LevelObjectf
 * Character::turnTowardTarget(LevelObject*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67224
 * Address: 0x00313431  Size: 0x120
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67224
 * Status: analysis listing
 */

00313430 <_ZN9Character16turnTowardTargetEP11LevelObjectf>:
  313430:	b5f0      	push	{r4, r5, r6, r7, lr}
  313432:	4657      	mov	r7, sl
  313434:	464e      	mov	r6, r9
  313436:	4645      	mov	r5, r8
  313438:	b4e0      	push	{r5, r6, r7}
  31343a:	6803      	ldr	r3, [r0, #0]
  31343c:	b094      	sub	sp, #80
  31343e:	1c04      	adds	r4, r0, #0
  313440:	ad0e      	add	r5, sp, #56
  313442:	1c0e      	adds	r6, r1, #0
  313444:	1c28      	adds	r0, r5, #0
  313446:	6ddb      	ldr	r3, [r3, #92]
  313448:	1c21      	adds	r1, r4, #0
  31344a:	4691      	mov	r9, r2
  31344c:	4798      	blx	r3
  31344e:	6833      	ldr	r3, [r6, #0]
  313450:	af0b      	add	r7, sp, #44
  313452:	1c38      	adds	r0, r7, #0
  313454:	6ddb      	ldr	r3, [r3, #92]
  313456:	1c31      	adds	r1, r6, #0
  313458:	4798      	blx	r3
  31345a:	6879      	ldr	r1, [r7, #4]
  31345c:	6868      	ldr	r0, [r5, #4]
  31345e:	f76b ea22 	blx	27e8a4 <_stack+0x1fe8a4>
  313462:	68b9      	ldr	r1, [r7, #8]
  313464:	4680      	mov	r8, r0
  313466:	68a8      	ldr	r0, [r5, #8]
  313468:	f76b ea1c 	blx	27e8a4 <_stack+0x1fe8a4>
  31346c:	990b      	ldr	r1, [sp, #44]
  31346e:	1c06      	adds	r6, r0, #0
  313470:	980e      	ldr	r0, [sp, #56]
  313472:	f76b ea18 	blx	27e8a4 <_stack+0x1fe8a4>
  313476:	ad11      	add	r5, sp, #68
  313478:	4643      	mov	r3, r8
  31347a:	606b      	str	r3, [r5, #4]
  31347c:	60ae      	str	r6, [r5, #8]
  31347e:	9011      	str	r0, [sp, #68]
  313480:	1c28      	adds	r0, r5, #0
  313482:	f77c fcf9 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  313486:	6823      	ldr	r3, [r4, #0]
  313488:	ae08      	add	r6, sp, #32
  31348a:	1c30      	adds	r0, r6, #0
  31348c:	6e5b      	ldr	r3, [r3, #100]
  31348e:	1c21      	adds	r1, r4, #0
  313490:	4798      	blx	r3
  313492:	9911      	ldr	r1, [sp, #68]
  313494:	9808      	ldr	r0, [sp, #32]
  313496:	f76b ee7a 	blx	27f18c <_stack+0x1ff18c>
  31349a:	6869      	ldr	r1, [r5, #4]
  31349c:	1c07      	adds	r7, r0, #0
  31349e:	6870      	ldr	r0, [r6, #4]
  3134a0:	f76b ee74 	blx	27f18c <_stack+0x1ff18c>
  3134a4:	1c01      	adds	r1, r0, #0
  3134a6:	1c38      	adds	r0, r7, #0
  3134a8:	f76b ed98 	blx	27efdc <_stack+0x1fefdc>
  3134ac:	68a9      	ldr	r1, [r5, #8]
  3134ae:	1c07      	adds	r7, r0, #0
  3134b0:	68b0      	ldr	r0, [r6, #8]
  3134b2:	f76b ee6c 	blx	27f18c <_stack+0x1ff18c>
  3134b6:	1c01      	adds	r1, r0, #0
  3134b8:	1c38      	adds	r0, r7, #0
  3134ba:	f76b ed90 	blx	27efdc <_stack+0x1fefdc>
  3134be:	2100      	movs	r1, #0
  3134c0:	1c05      	adds	r5, r0, #0
  3134c2:	f76b e9ba 	blx	27e838 <_stack+0x1fe838>
  3134c6:	2800      	cmp	r0, #0
  3134c8:	d134      	bne.n	313534 <_ZN9Character16turnTowardTargetEP11LevelObjectf+0x104>
  3134ca:	4e1d      	ldr	r6, [pc, #116]	(313540 <_ZN9Character16turnTowardTargetEP11LevelObjectf+0x110>)
  3134cc:	6924      	ldr	r4, [r4, #16]
  3134ce:	229c      	movs	r2, #156
  3134d0:	af04      	add	r7, sp, #16
  3134d2:	6823      	ldr	r3, [r4, #0]
  3134d4:	1c20      	adds	r0, r4, #0
  3134d6:	589a      	ldr	r2, [r3, r2]
  3134d8:	4692      	mov	sl, r2
  3134da:	2298      	movs	r2, #152
  3134dc:	589b      	ldr	r3, [r3, r2]
  3134de:	4798      	blx	r3
  3134e0:	4649      	mov	r1, r9
  3134e2:	4680      	mov	r8, r0
  3134e4:	1c30      	adds	r0, r6, #0
  3134e6:	f76b ee52 	blx	27f18c <_stack+0x1ff18c>
  3134ea:	4916      	ldr	r1, [pc, #88]	(313544 <_ZN9Character16turnTowardTargetEP11LevelObjectf+0x114>)
  3134ec:	f76b ee4e 	blx	27f18c <_stack+0x1ff18c>
  3134f0:	1c01      	adds	r1, r0, #0
  3134f2:	1c38      	adds	r0, r7, #0
  3134f4:	f7ff feb8 	bl	313268 <_ZN6glitch4core10quaternion3setEfff.clone.1>
  3134f8:	1c3a      	adds	r2, r7, #0
  3134fa:	4668      	mov	r0, sp
  3134fc:	4641      	mov	r1, r8
  3134fe:	f7f8 fc8f 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  313502:	1c20      	adds	r0, r4, #0
  313504:	4669      	mov	r1, sp
  313506:	47d0      	blx	sl
  313508:	1c28      	adds	r0, r5, #0
  31350a:	490f      	ldr	r1, [pc, #60]	(313548 <_ZN9Character16turnTowardTargetEP11LevelObjectf+0x118>)
  31350c:	f76b eb68 	blx	27ebe0 <_stack+0x1febe0>
  313510:	2400      	movs	r4, #0
  313512:	2800      	cmp	r0, #0
  313514:	d007      	beq.n	313526 <_ZN9Character16turnTowardTargetEP11LevelObjectf+0xf6>
  313516:	1c28      	adds	r0, r5, #0
  313518:	490c      	ldr	r1, [pc, #48]	(31354c <_ZN9Character16turnTowardTargetEP11LevelObjectf+0x11c>)
  31351a:	f76b e98e 	blx	27e838 <_stack+0x1fe838>
  31351e:	2800      	cmp	r0, #0
  313520:	d10b      	bne.n	31353a <_ZN9Character16turnTowardTargetEP11LevelObjectf+0x10a>
  313522:	0624      	lsls	r4, r4, #24
  313524:	0e24      	lsrs	r4, r4, #24
  313526:	b014      	add	sp, #80
  313528:	1c20      	adds	r0, r4, #0
  31352a:	bc1c      	pop	{r2, r3, r4}
  31352c:	4690      	mov	r8, r2
  31352e:	4699      	mov	r9, r3
  313530:	46a2      	mov	sl, r4
  313532:	bdf0      	pop	{r4, r5, r6, r7, pc}
  313534:	26fe      	movs	r6, #254
  313536:	05b6      	lsls	r6, r6, #22
  313538:	e7c8      	b.n	3134cc <_ZN9Character16turnTowardTargetEP11LevelObjectf+0x9c>
  31353a:	2401      	movs	r4, #1
  31353c:	e7f1      	b.n	313522 <_ZN9Character16turnTowardTargetEP11LevelObjectf+0xf2>
  31353e:	46c0      	nop			(mov r8, r8)
  313540:	bf800000 	.word	0xbf800000
  313544:	bc8efa35 	.word	0xbc8efa35
  313548:	3c23d70a 	.word	0x3c23d70a
  31354c:	bc23d70a 	.word	0xbc23d70a
