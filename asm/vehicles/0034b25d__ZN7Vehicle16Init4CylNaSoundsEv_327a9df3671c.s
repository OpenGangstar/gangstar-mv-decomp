/* _ZN7Vehicle16Init4CylNaSoundsEv
 * Vehicle::Init4CylNaSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51057
 * Address: 0x0034b25d  Size: 0x300
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51057
 * Status: analysis listing
 */

0034b25c <_ZN7Vehicle16Init4CylNaSoundsEv>:
  34b25c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34b25e:	465f      	mov	r7, fp
  34b260:	4656      	mov	r6, sl
  34b262:	464d      	mov	r5, r9
  34b264:	4644      	mov	r4, r8
  34b266:	b4f0      	push	{r4, r5, r6, r7}
  34b268:	4b9b      	ldr	r3, [pc, #620]	(34b4d8 <_ZN7Vehicle16Init4CylNaSoundsEv+0x27c>)
  34b26a:	499c      	ldr	r1, [pc, #624]	(34b4dc <_ZN7Vehicle16Init4CylNaSoundsEv+0x280>)
  34b26c:	1c05      	adds	r5, r0, #0
  34b26e:	447b      	add	r3, pc
  34b270:	20bc      	movs	r0, #188
  34b272:	b083      	sub	sp, #12
  34b274:	1859      	adds	r1, r3, r1
  34b276:	4a9a      	ldr	r2, [pc, #616]	(34b4e0 <_ZN7Vehicle16Init4CylNaSoundsEv+0x284>)
  34b278:	0080      	lsls	r0, r0, #2
  34b27a:	2301      	movs	r3, #1
  34b27c:	f736 f950 	bl	281520 <_Z11CustomAllocjPKcii>
  34b280:	1c04      	adds	r4, r0, #0
  34b282:	f01e ffa3 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34b286:	2380      	movs	r3, #128
  34b288:	2700      	movs	r7, #0
  34b28a:	009b      	lsls	r3, r3, #2
  34b28c:	20f6      	movs	r0, #246
  34b28e:	22fa      	movs	r2, #250
  34b290:	60a7      	str	r7, [r4, #8]
  34b292:	0041      	lsls	r1, r0, #1
  34b294:	50ef      	str	r7, [r5, r3]
  34b296:	0093      	lsls	r3, r2, #2
  34b298:	4a92      	ldr	r2, [pc, #584]	(34b4e4 <_ZN7Vehicle16Init4CylNaSoundsEv+0x288>)
  34b29a:	506b      	str	r3, [r5, r1]
  34b29c:	469b      	mov	fp, r3
  34b29e:	20f8      	movs	r0, #248
  34b2a0:	26ec      	movs	r6, #236
  34b2a2:	23fa      	movs	r3, #250
  34b2a4:	0076      	lsls	r6, r6, #1
  34b2a6:	468a      	mov	sl, r1
  34b2a8:	011b      	lsls	r3, r3, #4
  34b2aa:	0041      	lsls	r1, r0, #1
  34b2ac:	51ab      	str	r3, [r5, r6]
  34b2ae:	506a      	str	r2, [r5, r1]
  34b2b0:	6023      	str	r3, [r4, #0]
  34b2b2:	4653      	mov	r3, sl
  34b2b4:	58ea      	ldr	r2, [r5, r3]
  34b2b6:	23f0      	movs	r3, #240
  34b2b8:	005b      	lsls	r3, r3, #1
  34b2ba:	6062      	str	r2, [r4, #4]
  34b2bc:	50ea      	str	r2, [r5, r3]
  34b2be:	2301      	movs	r3, #1
  34b2c0:	4689      	mov	r9, r1
  34b2c2:	2001      	movs	r0, #1
  34b2c4:	21ca      	movs	r1, #202
  34b2c6:	425b      	negs	r3, r3
  34b2c8:	004a      	lsls	r2, r1, #1
  34b2ca:	6160      	str	r0, [r4, #20]
  34b2cc:	6123      	str	r3, [r4, #16]
  34b2ce:	58ab      	ldr	r3, [r5, r2]
  34b2d0:	4690      	mov	r8, r2
  34b2d2:	60e3      	str	r3, [r4, #12]
  34b2d4:	2383      	movs	r3, #131
  34b2d6:	58a8      	ldr	r0, [r5, r2]
  34b2d8:	009b      	lsls	r3, r3, #2
  34b2da:	9301      	str	r3, [sp, #4]
  34b2dc:	f733 ed58 	blx	27ed90 <_stack+0x1fed90>
  34b2e0:	9901      	ldr	r1, [sp, #4]
  34b2e2:	23ba      	movs	r3, #186
  34b2e4:	009b      	lsls	r3, r3, #2
  34b2e6:	2201      	movs	r2, #1
  34b2e8:	5068      	str	r0, [r5, r1]
  34b2ea:	54e2      	strb	r2, [r4, r3]
  34b2ec:	4a7e      	ldr	r2, [pc, #504]	(34b4e8 <_ZN7Vehicle16Init4CylNaSoundsEv+0x28c>)
  34b2ee:	23bb      	movs	r3, #187
  34b2f0:	009b      	lsls	r3, r3, #2
  34b2f2:	50e2      	str	r2, [r4, r3]
  34b2f4:	23ae      	movs	r3, #174
  34b2f6:	4a7d      	ldr	r2, [pc, #500]	(34b4ec <_ZN7Vehicle16Init4CylNaSoundsEv+0x290>)
  34b2f8:	005b      	lsls	r3, r3, #1
  34b2fa:	2006      	movs	r0, #6
  34b2fc:	50e0      	str	r0, [r4, r3]
  34b2fe:	23c0      	movs	r3, #192
  34b300:	005b      	lsls	r3, r3, #1
  34b302:	50e2      	str	r2, [r4, r3]
  34b304:	21ce      	movs	r1, #206
  34b306:	23b0      	movs	r3, #176
  34b308:	005b      	lsls	r3, r3, #1
  34b30a:	00c9      	lsls	r1, r1, #3
  34b30c:	50e1      	str	r1, [r4, r3]
  34b30e:	4978      	ldr	r1, [pc, #480]	(34b4f0 <_ZN7Vehicle16Init4CylNaSoundsEv+0x294>)
  34b310:	23b2      	movs	r3, #178
  34b312:	005b      	lsls	r3, r3, #1
  34b314:	50e1      	str	r1, [r4, r3]
  34b316:	23b4      	movs	r3, #180
  34b318:	005b      	lsls	r3, r3, #1
  34b31a:	3902      	subs	r1, #2
  34b31c:	50e1      	str	r1, [r4, r3]
  34b31e:	23b6      	movs	r3, #182
  34b320:	005b      	lsls	r3, r3, #1
  34b322:	3101      	adds	r1, #1
  34b324:	50e1      	str	r1, [r4, r3]
  34b326:	23b8      	movs	r3, #184
  34b328:	005b      	lsls	r3, r3, #1
  34b32a:	3903      	subs	r1, #3
  34b32c:	50e1      	str	r1, [r4, r3]
  34b32e:	23ba      	movs	r3, #186
  34b330:	005b      	lsls	r3, r3, #1
  34b332:	3905      	subs	r1, #5
  34b334:	50e1      	str	r1, [r4, r3]
  34b336:	23c2      	movs	r3, #194
  34b338:	21fa      	movs	r1, #250
  34b33a:	005b      	lsls	r3, r3, #1
  34b33c:	00c9      	lsls	r1, r1, #3
  34b33e:	4869      	ldr	r0, [pc, #420]	(34b4e4 <_ZN7Vehicle16Init4CylNaSoundsEv+0x288>)
  34b340:	50e1      	str	r1, [r4, r3]
  34b342:	23c4      	movs	r3, #196
  34b344:	005b      	lsls	r3, r3, #1
  34b346:	496b      	ldr	r1, [pc, #428]	(34b4f4 <_ZN7Vehicle16Init4CylNaSoundsEv+0x298>)
  34b348:	50e0      	str	r0, [r4, r3]
  34b34a:	23c6      	movs	r3, #198
  34b34c:	005b      	lsls	r3, r3, #1
  34b34e:	486a      	ldr	r0, [pc, #424]	(34b4f8 <_ZN7Vehicle16Init4CylNaSoundsEv+0x29c>)
  34b350:	50e1      	str	r1, [r4, r3]
  34b352:	23c8      	movs	r3, #200
  34b354:	005b      	lsls	r3, r3, #1
  34b356:	50e0      	str	r0, [r4, r3]
  34b358:	4b68      	ldr	r3, [pc, #416]	(34b4fc <_ZN7Vehicle16Init4CylNaSoundsEv+0x2a0>)
  34b35a:	4641      	mov	r1, r8
  34b35c:	4868      	ldr	r0, [pc, #416]	(34b500 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2a4>)
  34b35e:	5063      	str	r3, [r4, r1]
  34b360:	23cc      	movs	r3, #204
  34b362:	005b      	lsls	r3, r3, #1
  34b364:	50e0      	str	r0, [r4, r3]
  34b366:	23d2      	movs	r3, #210
  34b368:	005b      	lsls	r3, r3, #1
  34b36a:	4966      	ldr	r1, [pc, #408]	(34b504 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2a8>)
  34b36c:	50e7      	str	r7, [r4, r3]
  34b36e:	23d4      	movs	r3, #212
  34b370:	005b      	lsls	r3, r3, #1
  34b372:	50e1      	str	r1, [r4, r3]
  34b374:	4964      	ldr	r1, [pc, #400]	(34b508 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2ac>)
  34b376:	23d6      	movs	r3, #214
  34b378:	005b      	lsls	r3, r3, #1
  34b37a:	50e1      	str	r1, [r4, r3]
  34b37c:	23d8      	movs	r3, #216
  34b37e:	219b      	movs	r1, #155
  34b380:	005b      	lsls	r3, r3, #1
  34b382:	0149      	lsls	r1, r1, #5
  34b384:	50e1      	str	r1, [r4, r3]
  34b386:	4961      	ldr	r1, [pc, #388]	(34b50c <_ZN7Vehicle16Init4CylNaSoundsEv+0x2b0>)
  34b388:	23da      	movs	r3, #218
  34b38a:	005b      	lsls	r3, r3, #1
  34b38c:	50e1      	str	r1, [r4, r3]
  34b38e:	4960      	ldr	r1, [pc, #384]	(34b510 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2b4>)
  34b390:	23dc      	movs	r3, #220
  34b392:	005b      	lsls	r3, r3, #1
  34b394:	50e1      	str	r1, [r4, r3]
  34b396:	495f      	ldr	r1, [pc, #380]	(34b514 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2b8>)
  34b398:	23e2      	movs	r3, #226
  34b39a:	005b      	lsls	r3, r3, #1
  34b39c:	50e1      	str	r1, [r4, r3]
  34b39e:	495e      	ldr	r1, [pc, #376]	(34b518 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2bc>)
  34b3a0:	23e4      	movs	r3, #228
  34b3a2:	005b      	lsls	r3, r3, #1
  34b3a4:	50e1      	str	r1, [r4, r3]
  34b3a6:	495d      	ldr	r1, [pc, #372]	(34b51c <_ZN7Vehicle16Init4CylNaSoundsEv+0x2c0>)
  34b3a8:	23e6      	movs	r3, #230
  34b3aa:	005b      	lsls	r3, r3, #1
  34b3ac:	50e1      	str	r1, [r4, r3]
  34b3ae:	495c      	ldr	r1, [pc, #368]	(34b520 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2c4>)
  34b3b0:	23e8      	movs	r3, #232
  34b3b2:	005b      	lsls	r3, r3, #1
  34b3b4:	4680      	mov	r8, r0
  34b3b6:	485b      	ldr	r0, [pc, #364]	(34b524 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2c8>)
  34b3b8:	50e1      	str	r1, [r4, r3]
  34b3ba:	21ea      	movs	r1, #234
  34b3bc:	0049      	lsls	r1, r1, #1
  34b3be:	5060      	str	r0, [r4, r1]
  34b3c0:	59a9      	ldr	r1, [r5, r6]
  34b3c2:	2006      	movs	r0, #6
  34b3c4:	51a1      	str	r1, [r4, r6]
  34b3c6:	21f2      	movs	r1, #242
  34b3c8:	0049      	lsls	r1, r1, #1
  34b3ca:	5060      	str	r0, [r4, r1]
  34b3cc:	2182      	movs	r1, #130
  34b3ce:	0089      	lsls	r1, r1, #2
  34b3d0:	4855      	ldr	r0, [pc, #340]	(34b528 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2cc>)
  34b3d2:	5062      	str	r2, [r4, r1]
  34b3d4:	21f4      	movs	r1, #244
  34b3d6:	0049      	lsls	r1, r1, #1
  34b3d8:	5060      	str	r0, [r4, r1]
  34b3da:	4954      	ldr	r1, [pc, #336]	(34b52c <_ZN7Vehicle16Init4CylNaSoundsEv+0x2d0>)
  34b3dc:	4650      	mov	r0, sl
  34b3de:	5021      	str	r1, [r4, r0]
  34b3e0:	4648      	mov	r0, r9
  34b3e2:	3902      	subs	r1, #2
  34b3e4:	5021      	str	r1, [r4, r0]
  34b3e6:	4852      	ldr	r0, [pc, #328]	(34b530 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2d4>)
  34b3e8:	21fa      	movs	r1, #250
  34b3ea:	0049      	lsls	r1, r1, #1
  34b3ec:	5060      	str	r0, [r4, r1]
  34b3ee:	21fc      	movs	r1, #252
  34b3f0:	0049      	lsls	r1, r1, #1
  34b3f2:	3802      	subs	r0, #2
  34b3f4:	5060      	str	r0, [r4, r1]
  34b3f6:	21fe      	movs	r1, #254
  34b3f8:	0049      	lsls	r1, r1, #1
  34b3fa:	3801      	subs	r0, #1
  34b3fc:	5060      	str	r0, [r4, r1]
  34b3fe:	9901      	ldr	r1, [sp, #4]
  34b400:	4658      	mov	r0, fp
  34b402:	5060      	str	r0, [r4, r1]
  34b404:	4837      	ldr	r0, [pc, #220]	(34b4e4 <_ZN7Vehicle16Init4CylNaSoundsEv+0x288>)
  34b406:	2184      	movs	r1, #132
  34b408:	0089      	lsls	r1, r1, #2
  34b40a:	5060      	str	r0, [r4, r1]
  34b40c:	4839      	ldr	r0, [pc, #228]	(34b4f4 <_ZN7Vehicle16Init4CylNaSoundsEv+0x298>)
  34b40e:	2185      	movs	r1, #133
  34b410:	0089      	lsls	r1, r1, #2
  34b412:	5060      	str	r0, [r4, r1]
  34b414:	4838      	ldr	r0, [pc, #224]	(34b4f8 <_ZN7Vehicle16Init4CylNaSoundsEv+0x29c>)
  34b416:	2186      	movs	r1, #134
  34b418:	0089      	lsls	r1, r1, #2
  34b41a:	5060      	str	r0, [r4, r1]
  34b41c:	2187      	movs	r1, #135
  34b41e:	20fa      	movs	r0, #250
  34b420:	0089      	lsls	r1, r1, #2
  34b422:	0140      	lsls	r0, r0, #5
  34b424:	5060      	str	r0, [r4, r1]
  34b426:	2188      	movs	r1, #136
  34b428:	4640      	mov	r0, r8
  34b42a:	0089      	lsls	r1, r1, #2
  34b42c:	5060      	str	r0, [r4, r1]
  34b42e:	218b      	movs	r1, #139
  34b430:	0089      	lsls	r1, r1, #2
  34b432:	4840      	ldr	r0, [pc, #256]	(34b534 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2d8>)
  34b434:	5067      	str	r7, [r4, r1]
  34b436:	218c      	movs	r1, #140
  34b438:	0089      	lsls	r1, r1, #2
  34b43a:	5060      	str	r0, [r4, r1]
  34b43c:	483e      	ldr	r0, [pc, #248]	(34b538 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2dc>)
  34b43e:	218d      	movs	r1, #141
  34b440:	0089      	lsls	r1, r1, #2
  34b442:	5060      	str	r0, [r4, r1]
  34b444:	483d      	ldr	r0, [pc, #244]	(34b53c <_ZN7Vehicle16Init4CylNaSoundsEv+0x2e0>)
  34b446:	218e      	movs	r1, #142
  34b448:	0089      	lsls	r1, r1, #2
  34b44a:	5060      	str	r0, [r4, r1]
  34b44c:	483c      	ldr	r0, [pc, #240]	(34b540 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2e4>)
  34b44e:	218f      	movs	r1, #143
  34b450:	0089      	lsls	r1, r1, #2
  34b452:	5060      	str	r0, [r4, r1]
  34b454:	483b      	ldr	r0, [pc, #236]	(34b544 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2e8>)
  34b456:	2190      	movs	r1, #144
  34b458:	0089      	lsls	r1, r1, #2
  34b45a:	5060      	str	r0, [r4, r1]
  34b45c:	483a      	ldr	r0, [pc, #232]	(34b548 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2ec>)
  34b45e:	2193      	movs	r1, #147
  34b460:	0089      	lsls	r1, r1, #2
  34b462:	5060      	str	r0, [r4, r1]
  34b464:	2194      	movs	r1, #148
  34b466:	20d8      	movs	r0, #216
  34b468:	0089      	lsls	r1, r1, #2
  34b46a:	0100      	lsls	r0, r0, #4
  34b46c:	5060      	str	r0, [r4, r1]
  34b46e:	4837      	ldr	r0, [pc, #220]	(34b54c <_ZN7Vehicle16Init4CylNaSoundsEv+0x2f0>)
  34b470:	2195      	movs	r1, #149
  34b472:	0089      	lsls	r1, r1, #2
  34b474:	5060      	str	r0, [r4, r1]
  34b476:	4836      	ldr	r0, [pc, #216]	(34b550 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2f4>)
  34b478:	2196      	movs	r1, #150
  34b47a:	0089      	lsls	r1, r1, #2
  34b47c:	5060      	str	r0, [r4, r1]
  34b47e:	4835      	ldr	r0, [pc, #212]	(34b554 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2f8>)
  34b480:	2197      	movs	r1, #151
  34b482:	0089      	lsls	r1, r1, #2
  34b484:	5060      	str	r0, [r4, r1]
  34b486:	59a8      	ldr	r0, [r5, r6]
  34b488:	2198      	movs	r1, #152
  34b48a:	0089      	lsls	r1, r1, #2
  34b48c:	5060      	str	r0, [r4, r1]
  34b48e:	219b      	movs	r1, #155
  34b490:	0089      	lsls	r1, r1, #2
  34b492:	5467      	strb	r7, [r4, r1]
  34b494:	21a2      	movs	r1, #162
  34b496:	0089      	lsls	r1, r1, #2
  34b498:	2001      	movs	r0, #1
  34b49a:	5460      	strb	r0, [r4, r1]
  34b49c:	482e      	ldr	r0, [pc, #184]	(34b558 <_ZN7Vehicle16Init4CylNaSoundsEv+0x2fc>)
  34b49e:	21a3      	movs	r1, #163
  34b4a0:	0089      	lsls	r1, r1, #2
  34b4a2:	5060      	str	r0, [r4, r1]
  34b4a4:	21a4      	movs	r1, #164
  34b4a6:	0089      	lsls	r1, r1, #2
  34b4a8:	5062      	str	r2, [r4, r1]
  34b4aa:	22a5      	movs	r2, #165
  34b4ac:	0092      	lsls	r2, r2, #2
  34b4ae:	54a7      	strb	r7, [r4, r2]
  34b4b0:	22a8      	movs	r2, #168
  34b4b2:	0092      	lsls	r2, r2, #2
  34b4b4:	54a7      	strb	r7, [r4, r2]
  34b4b6:	1c21      	adds	r1, r4, #0
  34b4b8:	58e8      	ldr	r0, [r5, r3]
  34b4ba:	f01f ffc7 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34b4be:	1c20      	adds	r0, r4, #0
  34b4c0:	f020 fa52 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34b4c4:	1c20      	adds	r0, r4, #0
  34b4c6:	f735 ffad 	bl	281424 <_ZdlPv>
  34b4ca:	b003      	add	sp, #12
  34b4cc:	bc3c      	pop	{r2, r3, r4, r5}
  34b4ce:	4690      	mov	r8, r2
  34b4d0:	4699      	mov	r9, r3
  34b4d2:	46a2      	mov	sl, r4
  34b4d4:	46ab      	mov	fp, r5
  34b4d6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34b4d8:	00328916 	.word	0x00328916
  34b4dc:	fff4eccc 	.word	0xfff4eccc
  34b4e0:	000011b8 	.word	0x000011b8
  34b4e4:	00000bb8 	.word	0x00000bb8
  34b4e8:	3dcccccd 	.word	0x3dcccccd
  34b4ec:	42c80000 	.word	0x42c80000
  34b4f0:	00000673 	.word	0x00000673
  34b4f4:	00001194 	.word	0x00001194
  34b4f8:	00001964 	.word	0x00001964
  34b4fc:	00001f52 	.word	0x00001f52
  34b500:	00002215 	.word	0x00002215
  34b504:	00000887 	.word	0x00000887
  34b508:	00000d9e 	.word	0x00000d9e
  34b50c:	0000191c 	.word	0x0000191c
  34b510:	00001de9 	.word	0x00001de9
  34b514:	00000af3 	.word	0x00000af3
  34b518:	00001027 	.word	0x00001027
  34b51c:	00001644 	.word	0x00001644
  34b520:	00001b49 	.word	0x00001b49
  34b524:	00001e89 	.word	0x00001e89
  34b528:	00000669 	.word	0x00000669
  34b52c:	0000066e 	.word	0x0000066e
  34b530:	0000066d 	.word	0x0000066d
  34b534:	0000051d 	.word	0x0000051d
  34b538:	00000b96 	.word	0x00000b96
  34b53c:	00000f07 	.word	0x00000f07
  34b540:	000013ff 	.word	0x000013ff
  34b544:	00001c99 	.word	0x00001c99
  34b548:	00000774 	.word	0x00000774
  34b54c:	000010ad 	.word	0x000010ad
  34b550:	000016e3 	.word	0x000016e3
  34b554:	00001e4b 	.word	0x00001e4b
  34b558:	00000674 	.word	0x00000674
