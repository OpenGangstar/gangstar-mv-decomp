/* _ZN9Character19finishedStopDrivingEv
 * Character::finishedStopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57125
 * Address: 0x00315311  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57125
 * Status: analysis listing
 */

00315310 <_ZN9Character19finishedStopDrivingEv>:
  315310:	b570      	push	{r4, r5, r6, lr}
  315312:	4b47      	ldr	r3, [pc, #284]	(315430 <_ZN9Character19finishedStopDrivingEv+0x120>)
  315314:	4d47      	ldr	r5, [pc, #284]	(315434 <_ZN9Character19finishedStopDrivingEv+0x124>)
  315316:	2201      	movs	r2, #1
  315318:	b084      	sub	sp, #16
  31531a:	54c2      	strb	r2, [r0, r3]
  31531c:	447d      	add	r5, pc
  31531e:	1c04      	adds	r4, r0, #0
  315320:	f7f7 f8a6 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  315324:	2800      	cmp	r0, #0
  315326:	d154      	bne.n	3153d2 <_ZN9Character19finishedStopDrivingEv+0xc2>
  315328:	4d43      	ldr	r5, [pc, #268]	(315438 <_ZN9Character19finishedStopDrivingEv+0x128>)
  31532a:	5963      	ldr	r3, [r4, r5]
  31532c:	0199      	lsls	r1, r3, #6
  31532e:	d500      	bpl.n	315332 <_ZN9Character19finishedStopDrivingEv+0x22>
  315330:	e073      	b.n	31541a <_ZN9Character19finishedStopDrivingEv+0x10a>
  315332:	4a42      	ldr	r2, [pc, #264]	(31543c <_ZN9Character19finishedStopDrivingEv+0x12c>)
  315334:	4013      	ands	r3, r2
  315336:	4a40      	ldr	r2, [pc, #256]	(315438 <_ZN9Character19finishedStopDrivingEv+0x128>)
  315338:	50a3      	str	r3, [r4, r2]
  31533a:	0059      	lsls	r1, r3, #1
  31533c:	d500      	bpl.n	315340 <_ZN9Character19finishedStopDrivingEv+0x30>
  31533e:	e068      	b.n	315412 <_ZN9Character19finishedStopDrivingEv+0x102>
  315340:	25ab      	movs	r5, #171
  315342:	1c20      	adds	r0, r4, #0
  315344:	00ed      	lsls	r5, r5, #3
  315346:	f7fb fbbd 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  31534a:	5960      	ldr	r0, [r4, r5]
  31534c:	2200      	movs	r2, #0
  31534e:	2800      	cmp	r0, #0
  315350:	d009      	beq.n	315366 <_ZN9Character19finishedStopDrivingEv+0x56>
  315352:	6803      	ldr	r3, [r0, #0]
  315354:	6fdb      	ldr	r3, [r3, #124]
  315356:	4798      	blx	r3
  315358:	2800      	cmp	r0, #0
  31535a:	d038      	beq.n	3153ce <_ZN9Character19finishedStopDrivingEv+0xbe>
  31535c:	5962      	ldr	r2, [r4, r5]
  31535e:	4b38      	ldr	r3, [pc, #224]	(315440 <_ZN9Character19finishedStopDrivingEv+0x130>)
  315360:	5cd3      	ldrb	r3, [r2, r3]
  315362:	2b00      	cmp	r3, #0
  315364:	d130      	bne.n	3153c8 <_ZN9Character19finishedStopDrivingEv+0xb8>
  315366:	2392      	movs	r3, #146
  315368:	005b      	lsls	r3, r3, #1
  31536a:	5cd5      	ldrb	r5, [r2, r3]
  31536c:	6822      	ldr	r2, [r4, #0]
  31536e:	2384      	movs	r3, #132
  315370:	005b      	lsls	r3, r3, #1
  315372:	58d3      	ldr	r3, [r2, r3]
  315374:	1c20      	adds	r0, r4, #0
  315376:	2100      	movs	r1, #0
  315378:	4798      	blx	r3
  31537a:	6823      	ldr	r3, [r4, #0]
  31537c:	1c20      	adds	r0, r4, #0
  31537e:	2100      	movs	r1, #0
  315380:	6adb      	ldr	r3, [r3, #44]
  315382:	4798      	blx	r3
  315384:	238c      	movs	r3, #140
  315386:	00db      	lsls	r3, r3, #3
  315388:	58e2      	ldr	r2, [r4, r3]
  31538a:	210c      	movs	r1, #12
  31538c:	1c20      	adds	r0, r4, #0
  31538e:	438a      	bics	r2, r1
  315390:	50e2      	str	r2, [r4, r3]
  315392:	f7ff ff47 	bl	315224 <_ZN9Character15reparentToWorldEv>
  315396:	4b28      	ldr	r3, [pc, #160]	(315438 <_ZN9Character19finishedStopDrivingEv+0x128>)
  315398:	4a2a      	ldr	r2, [pc, #168]	(315444 <_ZN9Character19finishedStopDrivingEv+0x134>)
  31539a:	58e1      	ldr	r1, [r4, r3]
  31539c:	400a      	ands	r2, r1
  31539e:	50e2      	str	r2, [r4, r3]
  3153a0:	2d00      	cmp	r5, #0
  3153a2:	d00f      	beq.n	3153c4 <_ZN9Character19finishedStopDrivingEv+0xb4>
  3153a4:	2106      	movs	r1, #6
  3153a6:	6822      	ldr	r2, [r4, #0]
  3153a8:	9100      	str	r1, [sp, #0]
  3153aa:	217d      	movs	r1, #125
  3153ac:	9101      	str	r1, [sp, #4]
  3153ae:	23c4      	movs	r3, #196
  3153b0:	2100      	movs	r1, #0
  3153b2:	005b      	lsls	r3, r3, #1
  3153b4:	9102      	str	r1, [sp, #8]
  3153b6:	58d5      	ldr	r5, [r2, r3]
  3153b8:	22fe      	movs	r2, #254
  3153ba:	1c20      	adds	r0, r4, #0
  3153bc:	2186      	movs	r1, #134
  3153be:	0592      	lsls	r2, r2, #22
  3153c0:	2300      	movs	r3, #0
  3153c2:	47a8      	blx	r5
  3153c4:	b004      	add	sp, #16
  3153c6:	bd70      	pop	{r4, r5, r6, pc}
  3153c8:	1c10      	adds	r0, r2, #0
  3153ca:	f032 fcfb 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  3153ce:	5962      	ldr	r2, [r4, r5]
  3153d0:	e7c9      	b.n	315366 <_ZN9Character19finishedStopDrivingEv+0x56>
  3153d2:	6823      	ldr	r3, [r4, #0]
  3153d4:	2686      	movs	r6, #134
  3153d6:	0076      	lsls	r6, r6, #1
  3153d8:	599b      	ldr	r3, [r3, r6]
  3153da:	1c20      	adds	r0, r4, #0
  3153dc:	4798      	blx	r3
  3153de:	2800      	cmp	r0, #0
  3153e0:	d0a2      	beq.n	315328 <_ZN9Character19finishedStopDrivingEv+0x18>
  3153e2:	6823      	ldr	r3, [r4, #0]
  3153e4:	1c20      	adds	r0, r4, #0
  3153e6:	599b      	ldr	r3, [r3, r6]
  3153e8:	4798      	blx	r3
  3153ea:	f78c fc59 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  3153ee:	283e      	cmp	r0, #62
  3153f0:	d19a      	bne.n	315328 <_ZN9Character19finishedStopDrivingEv+0x18>
  3153f2:	4b15      	ldr	r3, [pc, #84]	(315448 <_ZN9Character19finishedStopDrivingEv+0x138>)
  3153f4:	58eb      	ldr	r3, [r5, r3]
  3153f6:	681e      	ldr	r6, [r3, #0]
  3153f8:	4b14      	ldr	r3, [pc, #80]	(31544c <_ZN9Character19finishedStopDrivingEv+0x13c>)
  3153fa:	58eb      	ldr	r3, [r5, r3]
  3153fc:	6818      	ldr	r0, [r3, #0]
  3153fe:	2390      	movs	r3, #144
  315400:	6802      	ldr	r2, [r0, #0]
  315402:	58d3      	ldr	r3, [r2, r3]
  315404:	4798      	blx	r3
  315406:	2104      	movs	r1, #4
  315408:	1c02      	adds	r2, r0, #0
  31540a:	1c30      	adds	r0, r6, #0
  31540c:	f7b2 fe0e 	bl	2c802c <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>
  315410:	e78a      	b.n	315328 <_ZN9Character19finishedStopDrivingEv+0x18>
  315412:	490f      	ldr	r1, [pc, #60]	(315450 <_ZN9Character19finishedStopDrivingEv+0x140>)
  315414:	400b      	ands	r3, r1
  315416:	50a3      	str	r3, [r4, r2]
  315418:	e792      	b.n	315340 <_ZN9Character19finishedStopDrivingEv+0x30>
  31541a:	23ab      	movs	r3, #171
  31541c:	00db      	lsls	r3, r3, #3
  31541e:	58e0      	ldr	r0, [r4, r3]
  315420:	1c21      	adds	r1, r4, #0
  315422:	f030 fb77 	bl	345b14 <_ZN7Vehicle15removePassengerEP9Character>
  315426:	5963      	ldr	r3, [r4, r5]
  315428:	4a0a      	ldr	r2, [pc, #40]	(315454 <_ZN9Character19finishedStopDrivingEv+0x144>)
  31542a:	4013      	ands	r3, r2
  31542c:	5163      	str	r3, [r4, r5]
  31542e:	e780      	b.n	315332 <_ZN9Character19finishedStopDrivingEv+0x22>
  315430:	00000679 	.word	0x00000679
  315434:	0035e868 	.word	0x0035e868
  315438:	00000584 	.word	0x00000584
  31543c:	ff7ffbff 	.word	0xff7ffbff
  315440:	000003fb 	.word	0x000003fb
  315444:	fffeffff 	.word	0xfffeffff
  315448:	00001224 	.word	0x00001224
  31544c:	00002844 	.word	0x00002844
  315450:	bfffffff 	.word	0xbfffffff
  315454:	fdffffff 	.word	0xfdffffff
