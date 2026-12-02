/* _ZN7DayTime19setAmbientLightNameEPKc
 * DayTime::setAmbientLightName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50761
 * Address: 0x00320231  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50761
 * Status: analysis listing
 */

00320230 <_ZN7DayTime19setAmbientLightNameEPKc>:
  320230:	b5f0      	push	{r4, r5, r6, r7, lr}
  320232:	4657      	mov	r7, sl
  320234:	4646      	mov	r6, r8
  320236:	b4c0      	push	{r6, r7}
  320238:	4c31      	ldr	r4, [pc, #196]	(320300 <_ZN7DayTime19setAmbientLightNameEPKc+0xd0>)
  32023a:	1c0a      	adds	r2, r1, #0
  32023c:	4931      	ldr	r1, [pc, #196]	(320304 <_ZN7DayTime19setAmbientLightNameEPKc+0xd4>)
  32023e:	447c      	add	r4, pc
  320240:	b093      	sub	sp, #76
  320242:	5863      	ldr	r3, [r4, r1]
  320244:	4688      	mov	r8, r1
  320246:	4930      	ldr	r1, [pc, #192]	(320308 <_ZN7DayTime19setAmbientLightNameEPKc+0xd8>)
  320248:	681b      	ldr	r3, [r3, #0]
  32024a:	af01      	add	r7, sp, #4
  32024c:	1861      	adds	r1, r4, r1
  32024e:	1c05      	adds	r5, r0, #0
  320250:	1c38      	adds	r0, r7, #0
  320252:	9311      	str	r3, [sp, #68]
  320254:	f75e ee44 	blx	27eee0 <_stack+0x1feee0>
  320258:	4b2c      	ldr	r3, [pc, #176]	(32030c <_ZN7DayTime19setAmbientLightNameEPKc+0xdc>)
  32025a:	1c39      	adds	r1, r7, #0
  32025c:	58e6      	ldr	r6, [r4, r3]
  32025e:	6830      	ldr	r0, [r6, #0]
  320260:	f0ca fa48 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  320264:	4682      	mov	sl, r0
  320266:	2800      	cmp	r0, #0
  320268:	d040      	beq.n	3202ec <_ZN7DayTime19setAmbientLightNameEPKc+0xbc>
  32026a:	2388      	movs	r3, #136
  32026c:	005b      	lsls	r3, r3, #1
  32026e:	58eb      	ldr	r3, [r5, r3]
  320270:	4553      	cmp	r3, sl
  320272:	d030      	beq.n	3202d6 <_ZN7DayTime19setAmbientLightNameEPKc+0xa6>
  320274:	2b00      	cmp	r3, #0
  320276:	d025      	beq.n	3202c4 <_ZN7DayTime19setAmbientLightNameEPKc+0x94>
  320278:	2298      	movs	r2, #152
  32027a:	0052      	lsls	r2, r2, #1
  32027c:	5898      	ldr	r0, [r3, r2]
  32027e:	2800      	cmp	r0, #0
  320280:	d002      	beq.n	320288 <_ZN7DayTime19setAmbientLightNameEPKc+0x58>
  320282:	6803      	ldr	r3, [r0, #0]
  320284:	3301      	adds	r3, #1
  320286:	6003      	str	r3, [r0, #0]
  320288:	228c      	movs	r2, #140
  32028a:	0052      	lsls	r2, r2, #1
  32028c:	1952      	adds	r2, r2, r5
  32028e:	4694      	mov	ip, r2
  320290:	1c02      	adds	r2, r0, #0
  320292:	3214      	adds	r2, #20
  320294:	4663      	mov	r3, ip
  320296:	cac2      	ldmia	r2!, {r1, r6, r7}
  320298:	c3c2      	stmia	r3!, {r1, r6, r7}
  32029a:	6812      	ldr	r2, [r2, #0]
  32029c:	601a      	str	r2, [r3, #0]
  32029e:	6803      	ldr	r3, [r0, #0]
  3202a0:	3b01      	subs	r3, #1
  3202a2:	6003      	str	r3, [r0, #0]
  3202a4:	2b00      	cmp	r3, #0
  3202a6:	d10d      	bne.n	3202c4 <_ZN7DayTime19setAmbientLightNameEPKc+0x94>
  3202a8:	2354      	movs	r3, #84
  3202aa:	5cc3      	ldrb	r3, [r0, r3]
  3202ac:	2b00      	cmp	r3, #0
  3202ae:	d105      	bne.n	3202bc <_ZN7DayTime19setAmbientLightNameEPKc+0x8c>
  3202b0:	4b17      	ldr	r3, [pc, #92]	(320310 <_ZN7DayTime19setAmbientLightNameEPKc+0xe0>)
  3202b2:	6d02      	ldr	r2, [r0, #80]
  3202b4:	58e3      	ldr	r3, [r4, r3]
  3202b6:	6819      	ldr	r1, [r3, #0]
  3202b8:	6011      	str	r1, [r2, #0]
  3202ba:	601a      	str	r2, [r3, #0]
  3202bc:	2300      	movs	r3, #0
  3202be:	6503      	str	r3, [r0, #80]
  3202c0:	f761 f8b0 	bl	281424 <_ZdlPv>
  3202c4:	238a      	movs	r3, #138
  3202c6:	22fa      	movs	r2, #250
  3202c8:	005b      	lsls	r3, r3, #1
  3202ca:	0092      	lsls	r2, r2, #2
  3202cc:	50ea      	str	r2, [r5, r3]
  3202ce:	2388      	movs	r3, #136
  3202d0:	005b      	lsls	r3, r3, #1
  3202d2:	4652      	mov	r2, sl
  3202d4:	50ea      	str	r2, [r5, r3]
  3202d6:	4646      	mov	r6, r8
  3202d8:	59a3      	ldr	r3, [r4, r6]
  3202da:	9a11      	ldr	r2, [sp, #68]
  3202dc:	681b      	ldr	r3, [r3, #0]
  3202de:	429a      	cmp	r2, r3
  3202e0:	d10c      	bne.n	3202fc <_ZN7DayTime19setAmbientLightNameEPKc+0xcc>
  3202e2:	b013      	add	sp, #76
  3202e4:	bc0c      	pop	{r2, r3}
  3202e6:	4690      	mov	r8, r2
  3202e8:	469a      	mov	sl, r3
  3202ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3202ec:	4b09      	ldr	r3, [pc, #36]	(320314 <_ZN7DayTime19setAmbientLightNameEPKc+0xe4>)
  3202ee:	6830      	ldr	r0, [r6, #0]
  3202f0:	58e3      	ldr	r3, [r4, r3]
  3202f2:	6819      	ldr	r1, [r3, #0]
  3202f4:	f0ca f9fe 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3202f8:	4682      	mov	sl, r0
  3202fa:	e7b6      	b.n	32026a <_ZN7DayTime19setAmbientLightNameEPKc+0x3a>
  3202fc:	f75e eaa8 	blx	27e850 <_stack+0x1fe850>
  320300:	00353946 	.word	0x00353946
  320304:	00002ec8 	.word	0x00002ec8
  320308:	fff49c84 	.word	0xfff49c84
  32030c:	00000bfc 	.word	0x00000bfc
  320310:	00002c10 	.word	0x00002c10
  320314:	00001d50 	.word	0x00001d50
