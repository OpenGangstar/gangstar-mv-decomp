/* _ZN7Vehicle11isDoorClearEbP6b2Body
 * Vehicle::isDoorClear(bool, b2Body*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52952
 * Address: 0x003483a5  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52952
 * Status: analysis listing
 */

003483a4 <_ZN7Vehicle11isDoorClearEbP6b2Body>:
  3483a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3483a6:	4657      	mov	r7, sl
  3483a8:	4646      	mov	r6, r8
  3483aa:	b4c0      	push	{r6, r7}
  3483ac:	b097      	sub	sp, #92
  3483ae:	2300      	movs	r3, #0
  3483b0:	9315      	str	r3, [sp, #84]
  3483b2:	6803      	ldr	r3, [r0, #0]
  3483b4:	ae12      	add	r6, sp, #72
  3483b6:	1c04      	adds	r4, r0, #0
  3483b8:	6ddb      	ldr	r3, [r3, #92]
  3483ba:	1c30      	adds	r0, r6, #0
  3483bc:	4688      	mov	r8, r1
  3483be:	1c21      	adds	r1, r4, #0
  3483c0:	4692      	mov	sl, r2
  3483c2:	4798      	blx	r3
  3483c4:	6870      	ldr	r0, [r6, #4]
  3483c6:	2100      	movs	r1, #0
  3483c8:	f736 ee08 	blx	27efdc <_stack+0x1fefdc>
  3483cc:	492a      	ldr	r1, [pc, #168]	(348478 <_ZN7Vehicle11isDoorClearEbP6b2Body+0xd4>)
  3483ce:	1c05      	adds	r5, r0, #0
  3483d0:	68b0      	ldr	r0, [r6, #8]
  3483d2:	f736 ee04 	blx	27efdc <_stack+0x1fefdc>
  3483d6:	2100      	movs	r1, #0
  3483d8:	1c06      	adds	r6, r0, #0
  3483da:	9812      	ldr	r0, [sp, #72]
  3483dc:	f736 edfe 	blx	27efdc <_stack+0x1fefdc>
  3483e0:	af0f      	add	r7, sp, #60
  3483e2:	4642      	mov	r2, r8
  3483e4:	900f      	str	r0, [sp, #60]
  3483e6:	607d      	str	r5, [r7, #4]
  3483e8:	60be      	str	r6, [r7, #8]
  3483ea:	2a00      	cmp	r2, #0
  3483ec:	d03c      	beq.n	348468 <_ZN7Vehicle11isDoorClearEbP6b2Body+0xc4>
  3483ee:	23a8      	movs	r3, #168
  3483f0:	ae0c      	add	r6, sp, #48
  3483f2:	005b      	lsls	r3, r3, #1
  3483f4:	58e1      	ldr	r1, [r4, r3]
  3483f6:	1c30      	adds	r0, r6, #0
  3483f8:	f0a1 f8d2 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3483fc:	6823      	ldr	r3, [r4, #0]
  3483fe:	ad09      	add	r5, sp, #36
  348400:	1c28      	adds	r0, r5, #0
  348402:	6ddb      	ldr	r3, [r3, #92]
  348404:	1c21      	adds	r1, r4, #0
  348406:	4798      	blx	r3
  348408:	6869      	ldr	r1, [r5, #4]
  34840a:	6870      	ldr	r0, [r6, #4]
  34840c:	f736 ea4a 	blx	27e8a4 <_stack+0x1fe8a4>
  348410:	68a9      	ldr	r1, [r5, #8]
  348412:	4680      	mov	r8, r0
  348414:	68b0      	ldr	r0, [r6, #8]
  348416:	f736 ea46 	blx	27e8a4 <_stack+0x1fe8a4>
  34841a:	9909      	ldr	r1, [sp, #36]
  34841c:	1c06      	adds	r6, r0, #0
  34841e:	980c      	ldr	r0, [sp, #48]
  348420:	f736 ea40 	blx	27e8a4 <_stack+0x1fe8a4>
  348424:	ad06      	add	r5, sp, #24
  348426:	4643      	mov	r3, r8
  348428:	aa15      	add	r2, sp, #84
  34842a:	606b      	str	r3, [r5, #4]
  34842c:	60ae      	str	r6, [r5, #8]
  34842e:	2300      	movs	r3, #0
  348430:	9006      	str	r0, [sp, #24]
  348432:	9204      	str	r2, [sp, #16]
  348434:	1c20      	adds	r0, r4, #0
  348436:	1c39      	adds	r1, r7, #0
  348438:	1c2a      	adds	r2, r5, #0
  34843a:	9300      	str	r3, [sp, #0]
  34843c:	9301      	str	r3, [sp, #4]
  34843e:	9302      	str	r3, [sp, #8]
  348440:	9303      	str	r3, [sp, #12]
  348442:	9305      	str	r3, [sp, #20]
  348444:	f757 fbd6 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  348448:	9b15      	ldr	r3, [sp, #84]
  34844a:	2b00      	cmp	r3, #0
  34844c:	d007      	beq.n	34845e <_ZN7Vehicle11isDoorClearEbP6b2Body+0xba>
  34844e:	68db      	ldr	r3, [r3, #12]
  348450:	2000      	movs	r0, #0
  348452:	2b00      	cmp	r3, #0
  348454:	d003      	beq.n	34845e <_ZN7Vehicle11isDoorClearEbP6b2Body+0xba>
  348456:	4652      	mov	r2, sl
  348458:	1ad0      	subs	r0, r2, r3
  34845a:	4243      	negs	r3, r0
  34845c:	4158      	adcs	r0, r3
  34845e:	b017      	add	sp, #92
  348460:	bc0c      	pop	{r2, r3}
  348462:	4690      	mov	r8, r2
  348464:	469a      	mov	sl, r3
  348466:	bdf0      	pop	{r4, r5, r6, r7, pc}
  348468:	23aa      	movs	r3, #170
  34846a:	ae0c      	add	r6, sp, #48
  34846c:	005b      	lsls	r3, r3, #1
  34846e:	58e1      	ldr	r1, [r4, r3]
  348470:	1c30      	adds	r0, r6, #0
  348472:	f0a1 f895 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  348476:	e7c1      	b.n	3483fc <_ZN7Vehicle11isDoorClearEbP6b2Body+0x58>
  348478:	42480000 	.word	0x42480000
