/* _ZN7EnvZone4LoadERKN7Structs7EnvZoneE
 * EnvZone::Load(Structs::EnvZone const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69522
 * Address: 0x00321361  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69522
 * Status: analysis listing
 */

00321360 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE>:
  321360:	b5f0      	push	{r4, r5, r6, r7, lr}
  321362:	465f      	mov	r7, fp
  321364:	4656      	mov	r6, sl
  321366:	464d      	mov	r5, r9
  321368:	4644      	mov	r4, r8
  32136a:	b4f0      	push	{r4, r5, r6, r7}
  32136c:	1c04      	adds	r4, r0, #0
  32136e:	b083      	sub	sp, #12
  321370:	6f08      	ldr	r0, [r1, #112]
  321372:	1c0d      	adds	r5, r1, #0
  321374:	f75d ed0c 	blx	27ed90 <_stack+0x1fed90>
  321378:	1c07      	adds	r7, r0, #0
  32137a:	6f68      	ldr	r0, [r5, #116]
  32137c:	f75d ed08 	blx	27ed90 <_stack+0x1fed90>
  321380:	4680      	mov	r8, r0
  321382:	6fa8      	ldr	r0, [r5, #120]
  321384:	f75d ed04 	blx	27ed90 <_stack+0x1fed90>
  321388:	4682      	mov	sl, r0
  32138a:	6e68      	ldr	r0, [r5, #100]
  32138c:	f75d ed00 	blx	27ed90 <_stack+0x1fed90>
  321390:	4681      	mov	r9, r0
  321392:	6ea8      	ldr	r0, [r5, #104]
  321394:	f75d ecfc 	blx	27ed90 <_stack+0x1fed90>
  321398:	4683      	mov	fp, r0
  32139a:	6ee8      	ldr	r0, [r5, #108]
  32139c:	f75d ecf8 	blx	27ed90 <_stack+0x1fed90>
  3213a0:	4643      	mov	r3, r8
  3213a2:	6323      	str	r3, [r4, #48]
  3213a4:	4653      	mov	r3, sl
  3213a6:	6363      	str	r3, [r4, #52]
  3213a8:	464b      	mov	r3, r9
  3213aa:	63a3      	str	r3, [r4, #56]
  3213ac:	465b      	mov	r3, fp
  3213ae:	63e3      	str	r3, [r4, #60]
  3213b0:	62e7      	str	r7, [r4, #44]
  3213b2:	6420      	str	r0, [r4, #64]
  3213b4:	2390      	movs	r3, #144
  3213b6:	5ce8      	ldrb	r0, [r5, r3]
  3213b8:	238c      	movs	r3, #140
  3213ba:	5ce9      	ldrb	r1, [r5, r3]
  3213bc:	2388      	movs	r3, #136
  3213be:	5cea      	ldrb	r2, [r5, r3]
  3213c0:	2384      	movs	r3, #132
  3213c2:	58ef      	ldr	r7, [r5, r3]
  3213c4:	2347      	movs	r3, #71
  3213c6:	4e2f      	ldr	r6, [pc, #188]	(321484 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x124>)
  3213c8:	54e7      	strb	r7, [r4, r3]
  3213ca:	2344      	movs	r3, #68
  3213cc:	54e0      	strb	r0, [r4, r3]
  3213ce:	2345      	movs	r3, #69
  3213d0:	54e1      	strb	r1, [r4, r3]
  3213d2:	2346      	movs	r3, #70
  3213d4:	54e2      	strb	r2, [r4, r3]
  3213d6:	6d6f      	ldr	r7, [r5, #84]
  3213d8:	6e28      	ldr	r0, [r5, #96]
  3213da:	6de9      	ldr	r1, [r5, #92]
  3213dc:	234b      	movs	r3, #75
  3213de:	6daa      	ldr	r2, [r5, #88]
  3213e0:	54e7      	strb	r7, [r4, r3]
  3213e2:	2348      	movs	r3, #72
  3213e4:	54e0      	strb	r0, [r4, r3]
  3213e6:	2349      	movs	r3, #73
  3213e8:	54e1      	strb	r1, [r4, r3]
  3213ea:	234a      	movs	r3, #74
  3213ec:	54e2      	strb	r2, [r4, r3]
  3213ee:	6c2f      	ldr	r7, [r5, #64]
  3213f0:	6ce8      	ldr	r0, [r5, #76]
  3213f2:	6ca9      	ldr	r1, [r5, #72]
  3213f4:	234f      	movs	r3, #79
  3213f6:	6c6a      	ldr	r2, [r5, #68]
  3213f8:	54e7      	strb	r7, [r4, r3]
  3213fa:	234c      	movs	r3, #76
  3213fc:	54e0      	strb	r0, [r4, r3]
  3213fe:	234d      	movs	r3, #77
  321400:	54e1      	strb	r1, [r4, r3]
  321402:	234e      	movs	r3, #78
  321404:	2101      	movs	r1, #1
  321406:	54e2      	strb	r2, [r4, r3]
  321408:	4249      	negs	r1, r1
  32140a:	ab01      	add	r3, sp, #4
  32140c:	2200      	movs	r2, #0
  32140e:	701a      	strb	r2, [r3, #0]
  321410:	705a      	strb	r2, [r3, #1]
  321412:	709a      	strb	r2, [r3, #2]
  321414:	70d9      	strb	r1, [r3, #3]
  321416:	9f01      	ldr	r7, [sp, #4]
  321418:	1c22      	adds	r2, r4, #0
  32141a:	3247      	adds	r2, #71
  32141c:	2300      	movs	r3, #0
  32141e:	1c08      	adds	r0, r1, #0
  321420:	447e      	add	r6, pc
  321422:	1c19      	adds	r1, r3, #0
  321424:	3110      	adds	r1, #16
  321426:	0089      	lsls	r1, r1, #2
  321428:	1861      	adds	r1, r4, r1
  32142a:	6849      	ldr	r1, [r1, #4]
  32142c:	42b9      	cmp	r1, r7
  32142e:	d01d      	beq.n	32146c <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x10c>
  321430:	3301      	adds	r3, #1
  321432:	3204      	adds	r2, #4
  321434:	2b03      	cmp	r3, #3
  321436:	d1f4      	bne.n	321422 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0xc2>
  321438:	4b13      	ldr	r3, [pc, #76]	(321488 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x128>)
  32143a:	6fe9      	ldr	r1, [r5, #124]
  32143c:	58f6      	ldr	r6, [r6, r3]
  32143e:	6830      	ldr	r0, [r6, #0]
  321440:	f760 fafe 	bl	281a40 <_ZN11FileManager17_GetIdFromDvdNameEPKc>
  321444:	2380      	movs	r3, #128
  321446:	6520      	str	r0, [r4, #80]
  321448:	6830      	ldr	r0, [r6, #0]
  32144a:	58e9      	ldr	r1, [r5, r3]
  32144c:	f760 faf8 	bl	281a40 <_ZN11FileManager17_GetIdFromDvdNameEPKc>
  321450:	6560      	str	r0, [r4, #84]
  321452:	2800      	cmp	r0, #0
  321454:	db12      	blt.n	32147c <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x11c>
  321456:	6d2b      	ldr	r3, [r5, #80]
  321458:	2b00      	cmp	r3, #0
  32145a:	d000      	beq.n	32145e <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0xfe>
  32145c:	6623      	str	r3, [r4, #96]
  32145e:	b003      	add	sp, #12
  321460:	bc3c      	pop	{r2, r3, r4, r5}
  321462:	4690      	mov	r8, r2
  321464:	4699      	mov	r9, r3
  321466:	46a2      	mov	sl, r4
  321468:	46ab      	mov	fp, r5
  32146a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32146c:	1e51      	subs	r1, r2, #1
  32146e:	7008      	strb	r0, [r1, #0]
  321470:	1e91      	subs	r1, r2, #2
  321472:	7008      	strb	r0, [r1, #0]
  321474:	1ed1      	subs	r1, r2, #3
  321476:	7010      	strb	r0, [r2, #0]
  321478:	7008      	strb	r0, [r1, #0]
  32147a:	e7d9      	b.n	321430 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0xd0>
  32147c:	6d23      	ldr	r3, [r4, #80]
  32147e:	6563      	str	r3, [r4, #84]
  321480:	e7e9      	b.n	321456 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0xf6>
  321482:	46c0      	nop			(mov r8, r8)
  321484:	00352764 	.word	0x00352764
  321488:	00002900 	.word	0x00002900
