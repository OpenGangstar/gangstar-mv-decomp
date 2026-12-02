/* _ZN8ArmorBar6updateEd
 * ArmorBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53768
 * Address: 0x002b92ad  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53768
 * Status: analysis listing
 */

002b92ac <_ZN8ArmorBar6updateEd>:
  2b92ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b92ae:	b083      	sub	sp, #12
  2b92b0:	4d19      	ldr	r5, [pc, #100]	(2b9318 <_ZN8ArmorBar6updateEd+0x6c>)
  2b92b2:	9200      	str	r2, [sp, #0]
  2b92b4:	9301      	str	r3, [sp, #4]
  2b92b6:	4b19      	ldr	r3, [pc, #100]	(2b931c <_ZN8ArmorBar6updateEd+0x70>)
  2b92b8:	447d      	add	r5, pc
  2b92ba:	1c04      	adds	r4, r0, #0
  2b92bc:	58eb      	ldr	r3, [r5, r3]
  2b92be:	681a      	ldr	r2, [r3, #0]
  2b92c0:	2a00      	cmp	r2, #0
  2b92c2:	d024      	beq.n	2b930e <_ZN8ArmorBar6updateEd+0x62>
  2b92c4:	23b0      	movs	r3, #176
  2b92c6:	00db      	lsls	r3, r3, #3
  2b92c8:	58d6      	ldr	r6, [r2, r3]
  2b92ca:	6d87      	ldr	r7, [r0, #88]
  2b92cc:	21c8      	movs	r1, #200
  2b92ce:	4249      	negs	r1, r1
  2b92d0:	1c38      	adds	r0, r7, #0
  2b92d2:	4370      	muls	r0, r6
  2b92d4:	f7c5 ea92 	blx	27e7fc <_stack+0x1fe7fc>
  2b92d8:	19c7      	adds	r7, r0, r7
  2b92da:	6627      	str	r7, [r4, #96]
  2b92dc:	2e00      	cmp	r6, #0
  2b92de:	dd11      	ble.n	2b9304 <_ZN8ArmorBar6updateEd+0x58>
  2b92e0:	4b0f      	ldr	r3, [pc, #60]	(2b9320 <_ZN8ArmorBar6updateEd+0x74>)
  2b92e2:	58eb      	ldr	r3, [r5, r3]
  2b92e4:	681b      	ldr	r3, [r3, #0]
  2b92e6:	685a      	ldr	r2, [r3, #4]
  2b92e8:	68db      	ldr	r3, [r3, #12]
  2b92ea:	429a      	cmp	r2, r3
  2b92ec:	d00a      	beq.n	2b9304 <_ZN8ArmorBar6updateEd+0x58>
  2b92ee:	68e2      	ldr	r2, [r4, #12]
  2b92f0:	2301      	movs	r3, #1
  2b92f2:	4313      	orrs	r3, r2
  2b92f4:	60e3      	str	r3, [r4, #12]
  2b92f6:	1c20      	adds	r0, r4, #0
  2b92f8:	9a00      	ldr	r2, [sp, #0]
  2b92fa:	9b01      	ldr	r3, [sp, #4]
  2b92fc:	f000 fe5c 	bl	2b9fb8 <_ZN5Gauge6updateEd>
  2b9300:	b003      	add	sp, #12
  2b9302:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b9304:	68e3      	ldr	r3, [r4, #12]
  2b9306:	2201      	movs	r2, #1
  2b9308:	4393      	bics	r3, r2
  2b930a:	60e3      	str	r3, [r4, #12]
  2b930c:	e7f3      	b.n	2b92f6 <_ZN8ArmorBar6updateEd+0x4a>
  2b930e:	68c3      	ldr	r3, [r0, #12]
  2b9310:	2201      	movs	r2, #1
  2b9312:	4393      	bics	r3, r2
  2b9314:	60c3      	str	r3, [r0, #12]
  2b9316:	e7f3      	b.n	2b9300 <_ZN8ArmorBar6updateEd+0x54>
  2b9318:	003ba8cc 	.word	0x003ba8cc
  2b931c:	00002844 	.word	0x00002844
  2b9320:	000034a4 	.word	0x000034a4
