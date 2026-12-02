/* _ZN6Player19finishedStopDrivingEv
 * Player::finishedStopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68182
 * Address: 0x003291f9  Size: 0x178
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68182
 * Status: analysis listing
 */

003291f8 <_ZN6Player19finishedStopDrivingEv>:
  3291f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3291fa:	4657      	mov	r7, sl
  3291fc:	464e      	mov	r6, r9
  3291fe:	4645      	mov	r5, r8
  329200:	b4e0      	push	{r5, r6, r7}
  329202:	4d53      	ldr	r5, [pc, #332]	(329350 <_ZN6Player19finishedStopDrivingEv+0x158>)
  329204:	1c04      	adds	r4, r0, #0
  329206:	b084      	sub	sp, #16
  329208:	5940      	ldr	r0, [r0, r5]
  32920a:	2190      	movs	r1, #144
  32920c:	2200      	movs	r2, #0
  32920e:	6803      	ldr	r3, [r0, #0]
  329210:	4e50      	ldr	r6, [pc, #320]	(329354 <_ZN6Player19finishedStopDrivingEv+0x15c>)
  329212:	6b9b      	ldr	r3, [r3, #56]
  329214:	4798      	blx	r3
  329216:	23b1      	movs	r3, #177
  329218:	00db      	lsls	r3, r3, #3
  32921a:	58e3      	ldr	r3, [r4, r3]
  32921c:	5962      	ldr	r2, [r4, r5]
  32921e:	1d25      	adds	r5, r4, #4
  329220:	4698      	mov	r8, r3
  329222:	2392      	movs	r3, #146
  329224:	005b      	lsls	r3, r3, #1
  329226:	1c28      	adds	r0, r5, #0
  329228:	5cd7      	ldrb	r7, [r2, r3]
  32922a:	f7ec f871 	bl	315310 <_ZN9Character19finishedStopDrivingEv>
  32922e:	1c28      	adds	r0, r5, #0
  329230:	447e      	add	r6, pc
  329232:	f7e3 f91d 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  329236:	2800      	cmp	r0, #0
  329238:	d133      	bne.n	3292a2 <_ZN6Player19finishedStopDrivingEv+0xaa>
  32923a:	6823      	ldr	r3, [r4, #0]
  32923c:	1c20      	adds	r0, r4, #0
  32923e:	6c9b      	ldr	r3, [r3, #72]
  329240:	4798      	blx	r3
  329242:	f79c f9e5 	bl	2c5610 <_ZN6Weapon4showEv>
  329246:	4b44      	ldr	r3, [pc, #272]	(329358 <_ZN6Player19finishedStopDrivingEv+0x160>)
  329248:	2201      	movs	r2, #1
  32924a:	4944      	ldr	r1, [pc, #272]	(32935c <_ZN6Player19finishedStopDrivingEv+0x164>)
  32924c:	54e2      	strb	r2, [r4, r3]
  32924e:	23b1      	movs	r3, #177
  329250:	00db      	lsls	r3, r3, #3
  329252:	58e2      	ldr	r2, [r4, r3]
  329254:	400a      	ands	r2, r1
  329256:	50e2      	str	r2, [r4, r3]
  329258:	0693      	lsls	r3, r2, #26
  32925a:	d413      	bmi.n	329284 <_ZN6Player19finishedStopDrivingEv+0x8c>
  32925c:	2f00      	cmp	r7, #0
  32925e:	d15e      	bne.n	32931e <_ZN6Player19finishedStopDrivingEv+0x126>
  329260:	4642      	mov	r2, r8
  329262:	0052      	lsls	r2, r2, #1
  329264:	d40e      	bmi.n	329284 <_ZN6Player19finishedStopDrivingEv+0x8c>
  329266:	6862      	ldr	r2, [r4, #4]
  329268:	2106      	movs	r1, #6
  32926a:	9100      	str	r1, [sp, #0]
  32926c:	23c4      	movs	r3, #196
  32926e:	217d      	movs	r1, #125
  329270:	005b      	lsls	r3, r3, #1
  329272:	9101      	str	r1, [sp, #4]
  329274:	9702      	str	r7, [sp, #8]
  329276:	58d6      	ldr	r6, [r2, r3]
  329278:	22fe      	movs	r2, #254
  32927a:	1c28      	adds	r0, r5, #0
  32927c:	2153      	movs	r1, #83
  32927e:	0592      	lsls	r2, r2, #22
  329280:	2300      	movs	r3, #0
  329282:	47b0      	blx	r6
  329284:	1c28      	adds	r0, r5, #0
  329286:	f7e5 fd9d 	bl	30edc4 <_ZN9Character18updateSubAnimationEv>
  32928a:	23b1      	movs	r3, #177
  32928c:	00db      	lsls	r3, r3, #3
  32928e:	58e1      	ldr	r1, [r4, r3]
  329290:	4a33      	ldr	r2, [pc, #204]	(329360 <_ZN6Player19finishedStopDrivingEv+0x168>)
  329292:	b004      	add	sp, #16
  329294:	400a      	ands	r2, r1
  329296:	50e2      	str	r2, [r4, r3]
  329298:	bc1c      	pop	{r2, r3, r4}
  32929a:	4690      	mov	r8, r2
  32929c:	4699      	mov	r9, r3
  32929e:	46a2      	mov	sl, r4
  3292a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3292a2:	4a30      	ldr	r2, [pc, #192]	(329364 <_ZN6Player19finishedStopDrivingEv+0x16c>)
  3292a4:	6823      	ldr	r3, [r4, #0]
  3292a6:	1c20      	adds	r0, r4, #0
  3292a8:	58a1      	ldr	r1, [r4, r2]
  3292aa:	6f5b      	ldr	r3, [r3, #116]
  3292ac:	4798      	blx	r3
  3292ae:	f759 f8ab 	bl	282408 <_ZN11Application11GetInstanceEv>
  3292b2:	4b2d      	ldr	r3, [pc, #180]	(329368 <_ZN6Player19finishedStopDrivingEv+0x170>)
  3292b4:	58c3      	ldr	r3, [r0, r3]
  3292b6:	4699      	mov	r9, r3
  3292b8:	f7df fd66 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3292bc:	f7dd fd4c 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  3292c0:	2800      	cmp	r0, #0
  3292c2:	d03d      	beq.n	329340 <_ZN6Player19finishedStopDrivingEv+0x148>
  3292c4:	4b29      	ldr	r3, [pc, #164]	(32936c <_ZN6Player19finishedStopDrivingEv+0x174>)
  3292c6:	58f3      	ldr	r3, [r6, r3]
  3292c8:	681b      	ldr	r3, [r3, #0]
  3292ca:	469a      	mov	sl, r3
  3292cc:	26b1      	movs	r6, #177
  3292ce:	00f6      	lsls	r6, r6, #3
  3292d0:	59a3      	ldr	r3, [r4, r6]
  3292d2:	055a      	lsls	r2, r3, #21
  3292d4:	d518      	bpl.n	329308 <_ZN6Player19finishedStopDrivingEv+0x110>
  3292d6:	2100      	movs	r1, #0
  3292d8:	4648      	mov	r0, r9
  3292da:	f798 f801 	bl	2c12e0 <_ZN15CControlManager11exitVehicleEb>
  3292de:	f7df fd53 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3292e2:	f7dd fd39 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  3292e6:	2800      	cmp	r0, #0
  3292e8:	d107      	bne.n	3292fa <_ZN6Player19finishedStopDrivingEv+0x102>
  3292ea:	23b1      	movs	r3, #177
  3292ec:	00db      	lsls	r3, r3, #3
  3292ee:	58e3      	ldr	r3, [r4, r3]
  3292f0:	069a      	lsls	r2, r3, #26
  3292f2:	d402      	bmi.n	3292fa <_ZN6Player19finishedStopDrivingEv+0x102>
  3292f4:	4648      	mov	r0, r9
  3292f6:	f797 ff17 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  3292fa:	239c      	movs	r3, #156
  3292fc:	4652      	mov	r2, sl
  3292fe:	58d3      	ldr	r3, [r2, r3]
  329300:	2b00      	cmp	r3, #0
  329302:	d09a      	beq.n	32923a <_ZN6Player19finishedStopDrivingEv+0x42>
  329304:	665d      	str	r5, [r3, #100]
  329306:	e798      	b.n	32923a <_ZN6Player19finishedStopDrivingEv+0x42>
  329308:	f7df fd3e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32930c:	f7dd fd24 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  329310:	2800      	cmp	r0, #0
  329312:	d1e0      	bne.n	3292d6 <_ZN6Player19finishedStopDrivingEv+0xde>
  329314:	59a3      	ldr	r3, [r4, r6]
  329316:	2101      	movs	r1, #1
  329318:	035a      	lsls	r2, r3, #13
  32931a:	d5dd      	bpl.n	3292d8 <_ZN6Player19finishedStopDrivingEv+0xe0>
  32931c:	e7db      	b.n	3292d6 <_ZN6Player19finishedStopDrivingEv+0xde>
  32931e:	2106      	movs	r1, #6
  329320:	6862      	ldr	r2, [r4, #4]
  329322:	9100      	str	r1, [sp, #0]
  329324:	217d      	movs	r1, #125
  329326:	9101      	str	r1, [sp, #4]
  329328:	23c4      	movs	r3, #196
  32932a:	2100      	movs	r1, #0
  32932c:	9102      	str	r1, [sp, #8]
  32932e:	005b      	lsls	r3, r3, #1
  329330:	58d6      	ldr	r6, [r2, r3]
  329332:	22fe      	movs	r2, #254
  329334:	1c28      	adds	r0, r5, #0
  329336:	2186      	movs	r1, #134
  329338:	0592      	lsls	r2, r2, #22
  32933a:	2300      	movs	r3, #0
  32933c:	47b0      	blx	r6
  32933e:	e7a1      	b.n	329284 <_ZN6Player19finishedStopDrivingEv+0x8c>
  329340:	4b0a      	ldr	r3, [pc, #40]	(32936c <_ZN6Player19finishedStopDrivingEv+0x174>)
  329342:	58f3      	ldr	r3, [r6, r3]
  329344:	681b      	ldr	r3, [r3, #0]
  329346:	1c18      	adds	r0, r3, #0
  329348:	469a      	mov	sl, r3
  32934a:	f78c fa73 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  32934e:	e7bd      	b.n	3292cc <_ZN6Player19finishedStopDrivingEv+0xd4>
  329350:	0000055c 	.word	0x0000055c
  329354:	0034a954 	.word	0x0034a954
  329358:	00000714 	.word	0x00000714
  32935c:	fffeffff 	.word	0xfffeffff
  329360:	ffffefff 	.word	0xffffefff
  329364:	00000724 	.word	0x00000724
  329368:	000179e4 	.word	0x000179e4
  32936c:	000034a4 	.word	0x000034a4
