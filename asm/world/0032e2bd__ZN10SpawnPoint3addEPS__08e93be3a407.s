/* _ZN10SpawnPoint3addEPS_
 * SpawnPoint::add(SpawnPoint*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62408
 * Address: 0x0032e2bd  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62408
 * Status: analysis listing
 */

0032e2bc <_ZN10SpawnPoint3addEPS_>:
  32e2bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  32e2be:	4657      	mov	r7, sl
  32e2c0:	464e      	mov	r6, r9
  32e2c2:	4645      	mov	r5, r8
  32e2c4:	b4e0      	push	{r5, r6, r7}
  32e2c6:	4c27      	ldr	r4, [pc, #156]	(32e364 <_ZN10SpawnPoint3addEPS_+0xa8>)
  32e2c8:	4e27      	ldr	r6, [pc, #156]	(32e368 <_ZN10SpawnPoint3addEPS_+0xac>)
  32e2ca:	b086      	sub	sp, #24
  32e2cc:	447c      	add	r4, pc
  32e2ce:	59a3      	ldr	r3, [r4, r6]
  32e2d0:	4a26      	ldr	r2, [pc, #152]	(32e36c <_ZN10SpawnPoint3addEPS_+0xb0>)
  32e2d2:	9003      	str	r0, [sp, #12]
  32e2d4:	6899      	ldr	r1, [r3, #8]
  32e2d6:	681d      	ldr	r5, [r3, #0]
  32e2d8:	1b48      	subs	r0, r1, r5
  32e2da:	1080      	asrs	r0, r0, #2
  32e2dc:	4290      	cmp	r0, r2
  32e2de:	d82f      	bhi.n	32e340 <_ZN10SpawnPoint3addEPS_+0x84>
  32e2e0:	685b      	ldr	r3, [r3, #4]
  32e2e2:	1b5a      	subs	r2, r3, r5
  32e2e4:	4692      	mov	sl, r2
  32e2e6:	1092      	asrs	r2, r2, #2
  32e2e8:	4698      	mov	r8, r3
  32e2ea:	4691      	mov	r9, r2
  32e2ec:	2d00      	cmp	r5, #0
  32e2ee:	d033      	beq.n	32e358 <_ZN10SpawnPoint3addEPS_+0x9c>
  32e2f0:	20fa      	movs	r0, #250
  32e2f2:	0140      	lsls	r0, r0, #5
  32e2f4:	f753 f9d8 	bl	2816a8 <_Z11CustomAllocj>
  32e2f8:	1c07      	adds	r7, r0, #0
  32e2fa:	4545      	cmp	r5, r8
  32e2fc:	d003      	beq.n	32e306 <_ZN10SpawnPoint3addEPS_+0x4a>
  32e2fe:	1c29      	adds	r1, r5, #0
  32e300:	4652      	mov	r2, sl
  32e302:	f750 ecd4 	blx	27ecac <_stack+0x1fecac>
  32e306:	59a3      	ldr	r3, [r4, r6]
  32e308:	2100      	movs	r1, #0
  32e30a:	6818      	ldr	r0, [r3, #0]
  32e30c:	f753 f854 	bl	2813b8 <_Z10CustomFreePvi>
  32e310:	464a      	mov	r2, r9
  32e312:	0093      	lsls	r3, r2, #2
  32e314:	22fa      	movs	r2, #250
  32e316:	0152      	lsls	r2, r2, #5
  32e318:	18b9      	adds	r1, r7, r2
  32e31a:	59a2      	ldr	r2, [r4, r6]
  32e31c:	18fb      	adds	r3, r7, r3
  32e31e:	6017      	str	r7, [r2, #0]
  32e320:	6053      	str	r3, [r2, #4]
  32e322:	6091      	str	r1, [r2, #8]
  32e324:	4299      	cmp	r1, r3
  32e326:	d00e      	beq.n	32e346 <_ZN10SpawnPoint3addEPS_+0x8a>
  32e328:	9a03      	ldr	r2, [sp, #12]
  32e32a:	601a      	str	r2, [r3, #0]
  32e32c:	59a3      	ldr	r3, [r4, r6]
  32e32e:	685a      	ldr	r2, [r3, #4]
  32e330:	3204      	adds	r2, #4
  32e332:	605a      	str	r2, [r3, #4]
  32e334:	b006      	add	sp, #24
  32e336:	bc1c      	pop	{r2, r3, r4}
  32e338:	4690      	mov	r8, r2
  32e33a:	4699      	mov	r9, r3
  32e33c:	46a2      	mov	sl, r4
  32e33e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32e340:	685b      	ldr	r3, [r3, #4]
  32e342:	4299      	cmp	r1, r3
  32e344:	d1f0      	bne.n	32e328 <_ZN10SpawnPoint3addEPS_+0x6c>
  32e346:	2301      	movs	r3, #1
  32e348:	9300      	str	r3, [sp, #0]
  32e34a:	9301      	str	r3, [sp, #4]
  32e34c:	59a0      	ldr	r0, [r4, r6]
  32e34e:	aa03      	add	r2, sp, #12
  32e350:	ab05      	add	r3, sp, #20
  32e352:	f7ff ff2f 	bl	32e1b4 <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  32e356:	e7ed      	b.n	32e334 <_ZN10SpawnPoint3addEPS_+0x78>
  32e358:	20fa      	movs	r0, #250
  32e35a:	0140      	lsls	r0, r0, #5
  32e35c:	f753 f9a4 	bl	2816a8 <_Z11CustomAllocj>
  32e360:	1c07      	adds	r7, r0, #0
  32e362:	e7d5      	b.n	32e310 <_ZN10SpawnPoint3addEPS_+0x54>
  32e364:	003458b8 	.word	0x003458b8
  32e368:	00001c28 	.word	0x00001c28
  32e36c:	000007cf 	.word	0x000007cf
