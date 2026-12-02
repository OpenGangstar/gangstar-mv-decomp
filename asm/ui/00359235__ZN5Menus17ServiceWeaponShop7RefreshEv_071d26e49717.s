/* _ZN5Menus17ServiceWeaponShop7RefreshEv
 * Menus::ServiceWeaponShop::Refresh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53456
 * Address: 0x00359235  Size: 0x218
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53456
 * Status: analysis listing
 */

00359234 <_ZN5Menus17ServiceWeaponShop7RefreshEv>:
  359234:	b5f0      	push	{r4, r5, r6, r7, lr}
  359236:	465f      	mov	r7, fp
  359238:	4656      	mov	r6, sl
  35923a:	464d      	mov	r5, r9
  35923c:	4644      	mov	r4, r8
  35923e:	b4f0      	push	{r4, r5, r6, r7}
  359240:	4c78      	ldr	r4, [pc, #480]	(359424 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1f0>)
  359242:	4979      	ldr	r1, [pc, #484]	(359428 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1f4>)
  359244:	b099      	sub	sp, #100
  359246:	447c      	add	r4, pc
  359248:	5863      	ldr	r3, [r4, r1]
  35924a:	9003      	str	r0, [sp, #12]
  35924c:	910b      	str	r1, [sp, #44]
  35924e:	681b      	ldr	r3, [r3, #0]
  359250:	9317      	str	r3, [sp, #92]
  359252:	f7fc fe43 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359256:	23f6      	movs	r3, #246
  359258:	005b      	lsls	r3, r3, #1
  35925a:	58c3      	ldr	r3, [r0, r3]
  35925c:	2200      	movs	r2, #0
  35925e:	4691      	mov	r9, r2
  359260:	2b03      	cmp	r3, #3
  359262:	dc00      	bgt.n	359266 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x32>
  359264:	e0ce      	b.n	359404 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1d0>
  359266:	22f4      	movs	r2, #244
  359268:	0052      	lsls	r2, r2, #1
  35926a:	5882      	ldr	r2, [r0, r2]
  35926c:	68d1      	ldr	r1, [r2, #12]
  35926e:	4689      	mov	r9, r1
  359270:	2b10      	cmp	r3, #16
  359272:	dc00      	bgt.n	359276 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x42>
  359274:	e0c6      	b.n	359404 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1d0>
  359276:	6c11      	ldr	r1, [r2, #64]
  359278:	910a      	str	r1, [sp, #40]
  35927a:	2100      	movs	r1, #0
  35927c:	9105      	str	r1, [sp, #20]
  35927e:	2b12      	cmp	r3, #18
  359280:	dd01      	ble.n	359286 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x52>
  359282:	6c92      	ldr	r2, [r2, #72]
  359284:	9205      	str	r2, [sp, #20]
  359286:	4648      	mov	r0, r9
  359288:	f004 ff60 	bl	35e14c <_ZN7Widgets4Shop5ResetEv>
  35928c:	4b67      	ldr	r3, [pc, #412]	(35942c <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1f8>)
  35928e:	2500      	movs	r5, #0
  359290:	46cb      	mov	fp, r9
  359292:	58e3      	ldr	r3, [r4, r3]
  359294:	681b      	ldr	r3, [r3, #0]
  359296:	9304      	str	r3, [sp, #16]
  359298:	4b65      	ldr	r3, [pc, #404]	(359430 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1fc>)
  35929a:	9a04      	ldr	r2, [sp, #16]
  35929c:	58e3      	ldr	r3, [r4, r3]
  35929e:	3204      	adds	r2, #4
  3592a0:	920d      	str	r2, [sp, #52]
  3592a2:	681b      	ldr	r3, [r3, #0]
  3592a4:	9307      	str	r3, [sp, #28]
  3592a6:	4b63      	ldr	r3, [pc, #396]	(359434 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x200>)
  3592a8:	4698      	mov	r8, r3
  3592aa:	4b63      	ldr	r3, [pc, #396]	(359438 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x204>)
  3592ac:	4647      	mov	r7, r8
  3592ae:	18e3      	adds	r3, r4, r3
  3592b0:	930c      	str	r3, [sp, #48]
  3592b2:	4b62      	ldr	r3, [pc, #392]	(35943c <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x208>)
  3592b4:	18e3      	adds	r3, r4, r3
  3592b6:	9308      	str	r3, [sp, #32]
  3592b8:	4b61      	ldr	r3, [pc, #388]	(359440 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x20c>)
  3592ba:	18e3      	adds	r3, r4, r3
  3592bc:	9309      	str	r3, [sp, #36]
  3592be:	9805      	ldr	r0, [sp, #20]
  3592c0:	f004 ff3c 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  3592c4:	9907      	ldr	r1, [sp, #28]
  3592c6:	42a9      	cmp	r1, r5
  3592c8:	dd55      	ble.n	359376 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x142>
  3592ca:	0086      	lsls	r6, r0, #2
  3592cc:	1976      	adds	r6, r6, r5
  3592ce:	59e2      	ldr	r2, [r4, r7]
  3592d0:	00b3      	lsls	r3, r6, #2
  3592d2:	4698      	mov	r8, r3
  3592d4:	199b      	adds	r3, r3, r6
  3592d6:	009b      	lsls	r3, r3, #2
  3592d8:	1c19      	adds	r1, r3, #0
  3592da:	4692      	mov	sl, r2
  3592dc:	4451      	add	r1, sl
  3592de:	6808      	ldr	r0, [r1, #0]
  3592e0:	4699      	mov	r9, r3
  3592e2:	f725 ed56 	blx	27ed90 <_stack+0x1fed90>
  3592e6:	9a03      	ldr	r2, [sp, #12]
  3592e8:	6f11      	ldr	r1, [r2, #112]
  3592ea:	f725 ef50 	blx	27f18c <_stack+0x1ff18c>
  3592ee:	f725 eb52 	blx	27e994 <_stack+0x1fe994>
  3592f2:	9903      	ldr	r1, [sp, #12]
  3592f4:	9006      	str	r0, [sp, #24]
  3592f6:	2274      	movs	r2, #116
  3592f8:	5c8b      	ldrb	r3, [r1, r2]
  3592fa:	2b00      	cmp	r3, #0
  3592fc:	d109      	bne.n	359312 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xde>
  3592fe:	4653      	mov	r3, sl
  359300:	444b      	add	r3, r9
  359302:	7c1a      	ldrb	r2, [r3, #16]
  359304:	2301      	movs	r3, #1
  359306:	4053      	eors	r3, r2
  359308:	061b      	lsls	r3, r3, #24
  35930a:	2204      	movs	r2, #4
  35930c:	4692      	mov	sl, r2
  35930e:	2b00      	cmp	r3, #0
  359310:	d006      	beq.n	359320 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xec>
  359312:	4b4c      	ldr	r3, [pc, #304]	(359444 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x210>)
  359314:	9904      	ldr	r1, [sp, #16]
  359316:	58cb      	ldr	r3, [r1, r3]
  359318:	2b00      	cmp	r3, #0
  35931a:	d061      	beq.n	3593e0 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1ac>
  35931c:	2306      	movs	r3, #6
  35931e:	469a      	mov	sl, r3
  359320:	59e2      	ldr	r2, [r4, r7]
  359322:	4641      	mov	r1, r8
  359324:	198b      	adds	r3, r1, r6
  359326:	009b      	lsls	r3, r3, #2
  359328:	18d3      	adds	r3, r2, r3
  35932a:	685a      	ldr	r2, [r3, #4]
  35932c:	889b      	ldrh	r3, [r3, #4]
  35932e:	2b85      	cmp	r3, #133
  359330:	d03d      	beq.n	3593ae <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x17a>
  359332:	59e2      	ldr	r2, [r4, r7]
  359334:	4641      	mov	r1, r8
  359336:	198b      	adds	r3, r1, r6
  359338:	009b      	lsls	r3, r3, #2
  35933a:	18d3      	adds	r3, r2, r3
  35933c:	4651      	mov	r1, sl
  35933e:	68da      	ldr	r2, [r3, #12]
  359340:	9b08      	ldr	r3, [sp, #32]
  359342:	07c9      	lsls	r1, r1, #31
  359344:	d500      	bpl.n	359348 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x114>
  359346:	9b0c      	ldr	r3, [sp, #48]
  359348:	a90f      	add	r1, sp, #60
  35934a:	4689      	mov	r9, r1
  35934c:	1c08      	adds	r0, r1, #0
  35934e:	9909      	ldr	r1, [sp, #36]
  359350:	f725 edc6 	blx	27eee0 <_stack+0x1feee0>
  359354:	59e3      	ldr	r3, [r4, r7]
  359356:	4446      	add	r6, r8
  359358:	00b6      	lsls	r6, r6, #2
  35935a:	199e      	adds	r6, r3, r6
  35935c:	4651      	mov	r1, sl
  35935e:	464b      	mov	r3, r9
  359360:	68b2      	ldr	r2, [r6, #8]
  359362:	4658      	mov	r0, fp
  359364:	9300      	str	r3, [sp, #0]
  359366:	9101      	str	r1, [sp, #4]
  359368:	9b06      	ldr	r3, [sp, #24]
  35936a:	1c29      	adds	r1, r5, #0
  35936c:	3501      	adds	r5, #1
  35936e:	f007 f81b 	bl	3603a8 <_ZN7Widgets4Shop7SetItemEiiiPKci>
  359372:	2d04      	cmp	r5, #4
  359374:	d1a3      	bne.n	3592be <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x8a>
  359376:	465a      	mov	r2, fp
  359378:	6813      	ldr	r3, [r2, #0]
  35937a:	4658      	mov	r0, fp
  35937c:	699b      	ldr	r3, [r3, #24]
  35937e:	4798      	blx	r3
  359380:	990a      	ldr	r1, [sp, #40]
  359382:	680b      	ldr	r3, [r1, #0]
  359384:	1c08      	adds	r0, r1, #0
  359386:	699b      	ldr	r3, [r3, #24]
  359388:	4798      	blx	r3
  35938a:	9a05      	ldr	r2, [sp, #20]
  35938c:	6813      	ldr	r3, [r2, #0]
  35938e:	1c10      	adds	r0, r2, #0
  359390:	699b      	ldr	r3, [r3, #24]
  359392:	4798      	blx	r3
  359394:	990b      	ldr	r1, [sp, #44]
  359396:	9a17      	ldr	r2, [sp, #92]
  359398:	5863      	ldr	r3, [r4, r1]
  35939a:	681b      	ldr	r3, [r3, #0]
  35939c:	429a      	cmp	r2, r3
  35939e:	d13f      	bne.n	359420 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1ec>
  3593a0:	b019      	add	sp, #100
  3593a2:	bc3c      	pop	{r2, r3, r4, r5}
  3593a4:	4690      	mov	r8, r2
  3593a6:	4699      	mov	r9, r3
  3593a8:	46a2      	mov	sl, r4
  3593aa:	46ab      	mov	fp, r5
  3593ac:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3593ae:	1412      	asrs	r2, r2, #16
  3593b0:	2a01      	cmp	r2, #1
  3593b2:	d01d      	beq.n	3593f0 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1bc>
  3593b4:	2a02      	cmp	r2, #2
  3593b6:	d1bc      	bne.n	359332 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xfe>
  3593b8:	9b04      	ldr	r3, [sp, #16]
  3593ba:	980d      	ldr	r0, [sp, #52]
  3593bc:	685a      	ldr	r2, [r3, #4]
  3593be:	2380      	movs	r3, #128
  3593c0:	58d3      	ldr	r3, [r2, r3]
  3593c2:	4798      	blx	r3
  3593c4:	9904      	ldr	r1, [sp, #16]
  3593c6:	2384      	movs	r3, #132
  3593c8:	4681      	mov	r9, r0
  3593ca:	684a      	ldr	r2, [r1, #4]
  3593cc:	980d      	ldr	r0, [sp, #52]
  3593ce:	58d3      	ldr	r3, [r2, r3]
  3593d0:	4798      	blx	r3
  3593d2:	4581      	cmp	r9, r0
  3593d4:	d1ad      	bne.n	359332 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xfe>
  3593d6:	4652      	mov	r2, sl
  3593d8:	2301      	movs	r3, #1
  3593da:	439a      	bics	r2, r3
  3593dc:	4692      	mov	sl, r2
  3593de:	e7a8      	b.n	359332 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xfe>
  3593e0:	1c08      	adds	r0, r1, #0
  3593e2:	f7ce f949 	bl	327678 <_ZNK6Player15isRichAsCroesusEv>
  3593e6:	2800      	cmp	r0, #0
  3593e8:	d010      	beq.n	35940c <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1d8>
  3593ea:	2207      	movs	r2, #7
  3593ec:	4692      	mov	sl, r2
  3593ee:	e797      	b.n	359320 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xec>
  3593f0:	9904      	ldr	r1, [sp, #16]
  3593f2:	23b0      	movs	r3, #176
  3593f4:	00db      	lsls	r3, r3, #3
  3593f6:	58cb      	ldr	r3, [r1, r3]
  3593f8:	2bc8      	cmp	r3, #200
  3593fa:	d19a      	bne.n	359332 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xfe>
  3593fc:	4653      	mov	r3, sl
  3593fe:	4393      	bics	r3, r2
  359400:	469a      	mov	sl, r3
  359402:	e796      	b.n	359332 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xfe>
  359404:	2200      	movs	r2, #0
  359406:	920a      	str	r2, [sp, #40]
  359408:	9205      	str	r2, [sp, #20]
  35940a:	e73c      	b.n	359286 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x52>
  35940c:	4b0e      	ldr	r3, [pc, #56]	(359448 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x214>)
  35940e:	9a04      	ldr	r2, [sp, #16]
  359410:	9906      	ldr	r1, [sp, #24]
  359412:	58d3      	ldr	r3, [r2, r3]
  359414:	4299      	cmp	r1, r3
  359416:	dd00      	ble.n	35941a <_ZN5Menus17ServiceWeaponShop7RefreshEv+0x1e6>
  359418:	e780      	b.n	35931c <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xe8>
  35941a:	2207      	movs	r2, #7
  35941c:	4692      	mov	sl, r2
  35941e:	e77f      	b.n	359320 <_ZN5Menus17ServiceWeaponShop7RefreshEv+0xec>
  359420:	f725 ea16 	blx	27e850 <_stack+0x1fe850>
  359424:	0031a93e 	.word	0x0031a93e
  359428:	00002ec8 	.word	0x00002ec8
  35942c:	00002844 	.word	0x00002844
  359430:	00000b60 	.word	0x00000b60
  359434:	000018f0 	.word	0x000018f0
  359438:	fff4fdbc 	.word	0xfff4fdbc
  35943c:	fff87614 	.word	0xfff87614
  359440:	fff4f930 	.word	0xfff4f930
  359444:	00000754 	.word	0x00000754
  359448:	0000074c 	.word	0x0000074c
