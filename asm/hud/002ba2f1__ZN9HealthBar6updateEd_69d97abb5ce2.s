/* _ZN9HealthBar6updateEd
 * HealthBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64493
 * Address: 0x002ba2f1  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: HealthBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64493
 * Status: analysis listing
 */

002ba2f0 <_ZN9HealthBar6updateEd>:
  2ba2f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ba2f2:	4647      	mov	r7, r8
  2ba2f4:	b480      	push	{r7}
  2ba2f6:	b082      	sub	sp, #8
  2ba2f8:	491a      	ldr	r1, [pc, #104]	(2ba364 <_ZN9HealthBar6updateEd+0x74>)
  2ba2fa:	9200      	str	r2, [sp, #0]
  2ba2fc:	9301      	str	r3, [sp, #4]
  2ba2fe:	4b1a      	ldr	r3, [pc, #104]	(2ba368 <_ZN9HealthBar6updateEd+0x78>)
  2ba300:	4479      	add	r1, pc
  2ba302:	1c05      	adds	r5, r0, #0
  2ba304:	58cb      	ldr	r3, [r1, r3]
  2ba306:	681c      	ldr	r4, [r3, #0]
  2ba308:	2c00      	cmp	r4, #0
  2ba30a:	d01f      	beq.n	2ba34c <_ZN9HealthBar6updateEd+0x5c>
  2ba30c:	6862      	ldr	r2, [r4, #4]
  2ba30e:	1d26      	adds	r6, r4, #4
  2ba310:	2384      	movs	r3, #132
  2ba312:	58d3      	ldr	r3, [r2, r3]
  2ba314:	1c30      	adds	r0, r6, #0
  2ba316:	4798      	blx	r3
  2ba318:	2863      	cmp	r0, #99
  2ba31a:	dd1b      	ble.n	2ba354 <_ZN9HealthBar6updateEd+0x64>
  2ba31c:	6862      	ldr	r2, [r4, #4]
  2ba31e:	2384      	movs	r3, #132
  2ba320:	1c30      	adds	r0, r6, #0
  2ba322:	58d3      	ldr	r3, [r2, r3]
  2ba324:	6daf      	ldr	r7, [r5, #88]
  2ba326:	4798      	blx	r3
  2ba328:	6862      	ldr	r2, [r4, #4]
  2ba32a:	2380      	movs	r3, #128
  2ba32c:	4680      	mov	r8, r0
  2ba32e:	58d3      	ldr	r3, [r2, r3]
  2ba330:	1c30      	adds	r0, r6, #0
  2ba332:	4798      	blx	r3
  2ba334:	1c01      	adds	r1, r0, #0
  2ba336:	4640      	mov	r0, r8
  2ba338:	4378      	muls	r0, r7
  2ba33a:	f7c4 ea60 	blx	27e7fc <_stack+0x1fe7fc>
  2ba33e:	9a00      	ldr	r2, [sp, #0]
  2ba340:	9b01      	ldr	r3, [sp, #4]
  2ba342:	1a3f      	subs	r7, r7, r0
  2ba344:	662f      	str	r7, [r5, #96]
  2ba346:	1c28      	adds	r0, r5, #0
  2ba348:	f7ff fe36 	bl	2b9fb8 <_ZN5Gauge6updateEd>
  2ba34c:	b002      	add	sp, #8
  2ba34e:	bc04      	pop	{r2}
  2ba350:	4690      	mov	r8, r2
  2ba352:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ba354:	2201      	movs	r2, #1
  2ba356:	1c28      	adds	r0, r5, #0
  2ba358:	21fa      	movs	r1, #250
  2ba35a:	4252      	negs	r2, r2
  2ba35c:	f7ff fe16 	bl	2b9f8c <_ZN5Gauge12triggerFlashEii>
  2ba360:	e7dc      	b.n	2ba31c <_ZN9HealthBar6updateEd+0x2c>
  2ba362:	46c0      	nop			(mov r8, r8)
  2ba364:	003b9884 	.word	0x003b9884
  2ba368:	00002844 	.word	0x00002844
