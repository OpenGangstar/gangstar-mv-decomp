/* _ZN9GS3DStuff22loadPerformanceProfileEPKc
 * GS3DStuff::loadPerformanceProfile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57378
 * Address: 0x002911c9  Size: 0x2fc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57378
 * Status: analysis listing
 */

002911c8 <_ZN9GS3DStuff22loadPerformanceProfileEPKc>:
  2911c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2911ca:	465f      	mov	r7, fp
  2911cc:	4656      	mov	r6, sl
  2911ce:	464d      	mov	r5, r9
  2911d0:	4644      	mov	r4, r8
  2911d2:	b4f0      	push	{r4, r5, r6, r7}
  2911d4:	4e9d      	ldr	r6, [pc, #628]	(29144c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x284>)
  2911d6:	4a9e      	ldr	r2, [pc, #632]	(291450 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x288>)
  2911d8:	4c9e      	ldr	r4, [pc, #632]	(291454 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x28c>)
  2911da:	447e      	add	r6, pc
  2911dc:	58b3      	ldr	r3, [r6, r2]
  2911de:	4692      	mov	sl, r2
  2911e0:	4a9d      	ldr	r2, [pc, #628]	(291458 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x290>)
  2911e2:	681b      	ldr	r3, [r3, #0]
  2911e4:	44a5      	add	sp, r4
  2911e6:	446a      	add	r2, sp
  2911e8:	6013      	str	r3, [r2, #0]
  2911ea:	ab05      	add	r3, sp, #20
  2911ec:	4698      	mov	r8, r3
  2911ee:	1c01      	adds	r1, r0, #0
  2911f0:	2201      	movs	r2, #1
  2911f2:	1c18      	adds	r0, r3, #0
  2911f4:	ac01      	add	r4, sp, #4
  2911f6:	4f99      	ldr	r7, [pc, #612]	(29145c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x294>)
  2911f8:	f0d8 fe7c 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  2911fc:	4641      	mov	r1, r8
  2911fe:	2200      	movs	r2, #0
  291200:	1c20      	adds	r0, r4, #0
  291202:	f0d8 fba3 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  291206:	1c20      	adds	r0, r4, #0
  291208:	f0d8 fa2c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29120c:	59f3      	ldr	r3, [r6, r7]
  29120e:	681b      	ldr	r3, [r3, #0]
  291210:	2b00      	cmp	r3, #0
  291212:	dd0c      	ble.n	29122e <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x66>
  291214:	2500      	movs	r5, #0
  291216:	1c20      	adds	r0, r4, #0
  291218:	f0d8 fa24 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29121c:	1c01      	adds	r1, r0, #0
  29121e:	1c20      	adds	r0, r4, #0
  291220:	f0d8 f9fa 	bl	369618 <_ZN10DataStream4SkipEi>
  291224:	59f3      	ldr	r3, [r6, r7]
  291226:	3501      	adds	r5, #1
  291228:	681b      	ldr	r3, [r3, #0]
  29122a:	42ab      	cmp	r3, r5
  29122c:	dcf3      	bgt.n	291216 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x4e>
  29122e:	1c20      	adds	r0, r4, #0
  291230:	f0d8 fa18 	bl	369664 <_ZN10DataStream7ReadIntEv>
  291234:	1c20      	adds	r0, r4, #0
  291236:	f0d8 fb81 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29123a:	4b89      	ldr	r3, [pc, #548]	(291460 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x298>)
  29123c:	58f5      	ldr	r5, [r6, r3]
  29123e:	7028      	strb	r0, [r5, #0]
  291240:	1c20      	adds	r0, r4, #0
  291242:	f0d8 fb7b 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  291246:	7068      	strb	r0, [r5, #1]
  291248:	1c20      	adds	r0, r4, #0
  29124a:	f0d8 fb77 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29124e:	70a8      	strb	r0, [r5, #2]
  291250:	1c20      	adds	r0, r4, #0
  291252:	f0d8 fb73 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  291256:	70e8      	strb	r0, [r5, #3]
  291258:	1c20      	adds	r0, r4, #0
  29125a:	f0d8 fb6f 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29125e:	7128      	strb	r0, [r5, #4]
  291260:	1c20      	adds	r0, r4, #0
  291262:	f0d8 fb6b 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  291266:	7168      	strb	r0, [r5, #5]
  291268:	1c20      	adds	r0, r4, #0
  29126a:	f0d8 fb67 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29126e:	71a8      	strb	r0, [r5, #6]
  291270:	1c20      	adds	r0, r4, #0
  291272:	f0d8 fb63 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  291276:	71e8      	strb	r0, [r5, #7]
  291278:	1c20      	adds	r0, r4, #0
  29127a:	f0d8 fb5f 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29127e:	7228      	strb	r0, [r5, #8]
  291280:	1c20      	adds	r0, r4, #0
  291282:	f0d8 fb5b 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  291286:	7268      	strb	r0, [r5, #9]
  291288:	1c20      	adds	r0, r4, #0
  29128a:	f0d8 f9eb 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29128e:	60e8      	str	r0, [r5, #12]
  291290:	1c20      	adds	r0, r4, #0
  291292:	f0d8 f9e7 	bl	369664 <_ZN10DataStream7ReadIntEv>
  291296:	6128      	str	r0, [r5, #16]
  291298:	1c20      	adds	r0, r4, #0
  29129a:	f0d8 f9e3 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29129e:	6168      	str	r0, [r5, #20]
  2912a0:	1c20      	adds	r0, r4, #0
  2912a2:	f0d8 f9df 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2912a6:	61a8      	str	r0, [r5, #24]
  2912a8:	1c20      	adds	r0, r4, #0
  2912aa:	f0d8 f9db 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2912ae:	61e8      	str	r0, [r5, #28]
  2912b0:	1c20      	adds	r0, r4, #0
  2912b2:	f0d8 f9d7 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2912b6:	6228      	str	r0, [r5, #32]
  2912b8:	1c20      	adds	r0, r4, #0
  2912ba:	f0d8 f9d3 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2912be:	6268      	str	r0, [r5, #36]
  2912c0:	1c20      	adds	r0, r4, #0
  2912c2:	f0d8 fb3b 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  2912c6:	2128      	movs	r1, #40
  2912c8:	5468      	strb	r0, [r5, r1]
  2912ca:	1c20      	adds	r0, r4, #0
  2912cc:	468b      	mov	fp, r1
  2912ce:	f0d8 fb35 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  2912d2:	2329      	movs	r3, #41
  2912d4:	54e8      	strb	r0, [r5, r3]
  2912d6:	4b63      	ldr	r3, [pc, #396]	(291464 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x29c>)
  2912d8:	4963      	ldr	r1, [pc, #396]	(291468 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2a0>)
  2912da:	199b      	adds	r3, r3, r6
  2912dc:	1871      	adds	r1, r6, r1
  2912de:	1c18      	adds	r0, r3, #0
  2912e0:	4699      	mov	r9, r3
  2912e2:	f0e2 fa9d 	bl	373820 <appDebugLog>
  2912e6:	f0e3 f8cd 	bl	374484 <nativeGetDeviceType>
  2912ea:	1c07      	adds	r7, r0, #0
  2912ec:	2801      	cmp	r0, #1
  2912ee:	d100      	bne.n	2912f2 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x12a>
  2912f0:	e065      	b.n	2913be <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x1f6>
  2912f2:	f0e3 f8c7 	bl	374484 <nativeGetDeviceType>
  2912f6:	2802      	cmp	r0, #2
  2912f8:	d100      	bne.n	2912fc <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x134>
  2912fa:	e07c      	b.n	2913f6 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x22e>
  2912fc:	f0e3 f8c2 	bl	374484 <nativeGetDeviceType>
  291300:	2803      	cmp	r0, #3
  291302:	d100      	bne.n	291306 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x13e>
  291304:	e086      	b.n	291414 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x24c>
  291306:	f0e3 f8bd 	bl	374484 <nativeGetDeviceType>
  29130a:	2804      	cmp	r0, #4
  29130c:	d02e      	beq.n	29136c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x1a4>
  29130e:	1c20      	adds	r0, r4, #0
  291310:	f0d8 fea6 	bl	36a060 <_ZN6Stream5CloseEv>
  291314:	4640      	mov	r0, r8
  291316:	f0d7 fed7 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  29131a:	4b54      	ldr	r3, [pc, #336]	(29146c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2a4>)
  29131c:	4640      	mov	r0, r8
  29131e:	58f2      	ldr	r2, [r6, r3]
  291320:	2380      	movs	r3, #128
  291322:	01db      	lsls	r3, r3, #7
  291324:	6013      	str	r3, [r2, #0]
  291326:	4b52      	ldr	r3, [pc, #328]	(291470 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2a8>)
  291328:	58f2      	ldr	r2, [r6, r3]
  29132a:	2380      	movs	r3, #128
  29132c:	029b      	lsls	r3, r3, #10
  29132e:	6013      	str	r3, [r2, #0]
  291330:	4a50      	ldr	r2, [pc, #320]	(291474 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2ac>)
  291332:	58b2      	ldr	r2, [r6, r2]
  291334:	6013      	str	r3, [r2, #0]
  291336:	4b50      	ldr	r3, [pc, #320]	(291478 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2b0>)
  291338:	4a50      	ldr	r2, [pc, #320]	(29147c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2b4>)
  29133a:	58f3      	ldr	r3, [r6, r3]
  29133c:	601a      	str	r2, [r3, #0]
  29133e:	4b50      	ldr	r3, [pc, #320]	(291480 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2b8>)
  291340:	58f3      	ldr	r3, [r6, r3]
  291342:	3308      	adds	r3, #8
  291344:	9301      	str	r3, [sp, #4]
  291346:	f0d8 fe3b 	bl	369fc0 <_ZN9ResStreamD1Ev>
  29134a:	4652      	mov	r2, sl
  29134c:	4942      	ldr	r1, [pc, #264]	(291458 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x290>)
  29134e:	58b3      	ldr	r3, [r6, r2]
  291350:	4469      	add	r1, sp
  291352:	680a      	ldr	r2, [r1, #0]
  291354:	681b      	ldr	r3, [r3, #0]
  291356:	429a      	cmp	r2, r3
  291358:	d000      	beq.n	29135c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x194>
  29135a:	e075      	b.n	291448 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x280>
  29135c:	4b49      	ldr	r3, [pc, #292]	(291484 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2bc>)
  29135e:	449d      	add	sp, r3
  291360:	bc3c      	pop	{r2, r3, r4, r5}
  291362:	4690      	mov	r8, r2
  291364:	4699      	mov	r9, r3
  291366:	46a2      	mov	sl, r4
  291368:	46ab      	mov	fp, r5
  29136a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29136c:	4946      	ldr	r1, [pc, #280]	(291488 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2c0>)
  29136e:	4648      	mov	r0, r9
  291370:	1871      	adds	r1, r6, r1
  291372:	f0e2 fa55 	bl	373820 <appDebugLog>
  291376:	4a45      	ldr	r2, [pc, #276]	(29148c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2c4>)
  291378:	2300      	movs	r3, #0
  29137a:	702b      	strb	r3, [r5, #0]
  29137c:	60ea      	str	r2, [r5, #12]
  29137e:	4a44      	ldr	r2, [pc, #272]	(291490 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2c8>)
  291380:	706b      	strb	r3, [r5, #1]
  291382:	70ab      	strb	r3, [r5, #2]
  291384:	612a      	str	r2, [r5, #16]
  291386:	2206      	movs	r2, #6
  291388:	616a      	str	r2, [r5, #20]
  29138a:	2201      	movs	r2, #1
  29138c:	70eb      	strb	r3, [r5, #3]
  29138e:	712b      	strb	r3, [r5, #4]
  291390:	716b      	strb	r3, [r5, #5]
  291392:	71ab      	strb	r3, [r5, #6]
  291394:	71eb      	strb	r3, [r5, #7]
  291396:	722b      	strb	r3, [r5, #8]
  291398:	726b      	strb	r3, [r5, #9]
  29139a:	61ea      	str	r2, [r5, #28]
  29139c:	622a      	str	r2, [r5, #32]
  29139e:	626a      	str	r2, [r5, #36]
  2913a0:	4659      	mov	r1, fp
  2913a2:	546a      	strb	r2, [r5, r1]
  2913a4:	4a3b      	ldr	r2, [pc, #236]	(291494 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2cc>)
  2913a6:	58b2      	ldr	r2, [r6, r2]
  2913a8:	7013      	strb	r3, [r2, #0]
  2913aa:	4a3b      	ldr	r2, [pc, #236]	(291498 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2d0>)
  2913ac:	58b2      	ldr	r2, [r6, r2]
  2913ae:	7013      	strb	r3, [r2, #0]
  2913b0:	4a3a      	ldr	r2, [pc, #232]	(29149c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2d4>)
  2913b2:	58b2      	ldr	r2, [r6, r2]
  2913b4:	7013      	strb	r3, [r2, #0]
  2913b6:	4a3a      	ldr	r2, [pc, #232]	(2914a0 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2d8>)
  2913b8:	58b2      	ldr	r2, [r6, r2]
  2913ba:	7013      	strb	r3, [r2, #0]
  2913bc:	e7a7      	b.n	29130e <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x146>
  2913be:	4939      	ldr	r1, [pc, #228]	(2914a4 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2dc>)
  2913c0:	4648      	mov	r0, r9
  2913c2:	1871      	adds	r1, r6, r1
  2913c4:	f0e2 fa2c 	bl	373820 <appDebugLog>
  2913c8:	2300      	movs	r3, #0
  2913ca:	702b      	strb	r3, [r5, #0]
  2913cc:	706b      	strb	r3, [r5, #1]
  2913ce:	70eb      	strb	r3, [r5, #3]
  2913d0:	712b      	strb	r3, [r5, #4]
  2913d2:	716b      	strb	r3, [r5, #5]
  2913d4:	71ab      	strb	r3, [r5, #6]
  2913d6:	71eb      	strb	r3, [r5, #7]
  2913d8:	722b      	strb	r3, [r5, #8]
  2913da:	726b      	strb	r3, [r5, #9]
  2913dc:	4b32      	ldr	r3, [pc, #200]	(2914a8 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2e0>)
  2913de:	465a      	mov	r2, fp
  2913e0:	54af      	strb	r7, [r5, r2]
  2913e2:	60eb      	str	r3, [r5, #12]
  2913e4:	4b31      	ldr	r3, [pc, #196]	(2914ac <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2e4>)
  2913e6:	612b      	str	r3, [r5, #16]
  2913e8:	2306      	movs	r3, #6
  2913ea:	616b      	str	r3, [r5, #20]
  2913ec:	2302      	movs	r3, #2
  2913ee:	61eb      	str	r3, [r5, #28]
  2913f0:	622b      	str	r3, [r5, #32]
  2913f2:	626b      	str	r3, [r5, #36]
  2913f4:	e78b      	b.n	29130e <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x146>
  2913f6:	492e      	ldr	r1, [pc, #184]	(2914b0 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2e8>)
  2913f8:	4648      	mov	r0, r9
  2913fa:	1871      	adds	r1, r6, r1
  2913fc:	f0e2 fa10 	bl	373820 <appDebugLog>
  291400:	4b2c      	ldr	r3, [pc, #176]	(2914b4 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2ec>)
  291402:	60eb      	str	r3, [r5, #12]
  291404:	4b2c      	ldr	r3, [pc, #176]	(2914b8 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2f0>)
  291406:	612b      	str	r3, [r5, #16]
  291408:	2300      	movs	r3, #0
  29140a:	702b      	strb	r3, [r5, #0]
  29140c:	70eb      	strb	r3, [r5, #3]
  29140e:	71ab      	strb	r3, [r5, #6]
  291410:	716b      	strb	r3, [r5, #5]
  291412:	e77c      	b.n	29130e <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x146>
  291414:	4929      	ldr	r1, [pc, #164]	(2914bc <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2f4>)
  291416:	4648      	mov	r0, r9
  291418:	1871      	adds	r1, r6, r1
  29141a:	f0e2 fa01 	bl	373820 <appDebugLog>
  29141e:	4a1b      	ldr	r2, [pc, #108]	(29148c <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2c4>)
  291420:	2300      	movs	r3, #0
  291422:	2102      	movs	r1, #2
  291424:	60ea      	str	r2, [r5, #12]
  291426:	4a26      	ldr	r2, [pc, #152]	(2914c0 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x2f8>)
  291428:	702b      	strb	r3, [r5, #0]
  29142a:	706b      	strb	r3, [r5, #1]
  29142c:	612a      	str	r2, [r5, #16]
  29142e:	2201      	movs	r2, #1
  291430:	70ab      	strb	r3, [r5, #2]
  291432:	70eb      	strb	r3, [r5, #3]
  291434:	712b      	strb	r3, [r5, #4]
  291436:	716b      	strb	r3, [r5, #5]
  291438:	71ab      	strb	r3, [r5, #6]
  29143a:	71eb      	strb	r3, [r5, #7]
  29143c:	722b      	strb	r3, [r5, #8]
  29143e:	726b      	strb	r3, [r5, #9]
  291440:	61ea      	str	r2, [r5, #28]
  291442:	622a      	str	r2, [r5, #32]
  291444:	6269      	str	r1, [r5, #36]
  291446:	e7ab      	b.n	2913a0 <_ZN9GS3DStuff22loadPerformanceProfileEPKc+0x1d8>
  291448:	f7ed ea02 	blx	27e850 <_stack+0x1fe850>
  29144c:	003e29aa 	.word	0x003e29aa
  291450:	00002ec8 	.word	0x00002ec8
  291454:	fffffbc4 	.word	0xfffffbc4
  291458:	00000434 	.word	0x00000434
  29145c:	00001948 	.word	0x00001948
  291460:	00001354 	.word	0x00001354
  291464:	fff4489c 	.word	0xfff4489c
  291468:	fff448a8 	.word	0xfff448a8
  29146c:	000006d8 	.word	0x000006d8
  291470:	00002db4 	.word	0x00002db4
  291474:	000028c4 	.word	0x000028c4
  291478:	000024dc 	.word	0x000024dc
  29147c:	0001ffff 	.word	0x0001ffff
  291480:	00002348 	.word	0x00002348
  291484:	0000043c 	.word	0x0000043c
  291488:	fff44950 	.word	0xfff44950
  29148c:	00001770 	.word	0x00001770
  291490:	000032c8 	.word	0x000032c8
  291494:	000010bc 	.word	0x000010bc
  291498:	00002fa4 	.word	0x00002fa4
  29149c:	000034ec 	.word	0x000034ec
  2914a0:	000020a4 	.word	0x000020a4
  2914a4:	fff448dc 	.word	0xfff448dc
  2914a8:	00001964 	.word	0x00001964
  2914ac:	000036b0 	.word	0x000036b0
  2914b0:	fff44904 	.word	0xfff44904
  2914b4:	00002710 	.word	0x00002710
  2914b8:	00007530 	.word	0x00007530
  2914bc:	fff4492c 	.word	0xfff4492c
  2914c0:	00003a98 	.word	0x00003a98
