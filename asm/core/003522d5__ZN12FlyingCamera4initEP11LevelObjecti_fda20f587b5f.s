/* _ZN12FlyingCamera4initEP11LevelObjecti
 * FlyingCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57640
 * Address: 0x003522d5  Size: 0x1a0
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57640
 * Status: analysis listing
 */

003522d4 <_ZN12FlyingCamera4initEP11LevelObjecti>:
  3522d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3522d6:	4657      	mov	r7, sl
  3522d8:	464e      	mov	r6, r9
  3522da:	4645      	mov	r5, r8
  3522dc:	b4e0      	push	{r5, r6, r7}
  3522de:	1c04      	adds	r4, r0, #0
  3522e0:	2200      	movs	r2, #0
  3522e2:	b09c      	sub	sp, #112
  3522e4:	1c0e      	adds	r6, r1, #0
  3522e6:	f7fd fec5 	bl	350074 <_ZN6Camera4initEP11LevelObjecti>
  3522ea:	6865      	ldr	r5, [r4, #4]
  3522ec:	2200      	movs	r2, #0
  3522ee:	2380      	movs	r3, #128
  3522f0:	54e2      	strb	r2, [r4, r3]
  3522f2:	2d00      	cmp	r5, #0
  3522f4:	d100      	bne.n	3522f8 <_ZN12FlyingCamera4initEP11LevelObjecti+0x24>
  3522f6:	e0b5      	b.n	352464 <_ZN12FlyingCamera4initEP11LevelObjecti+0x190>
  3522f8:	692b      	ldr	r3, [r5, #16]
  3522fa:	2b00      	cmp	r3, #0
  3522fc:	d100      	bne.n	352300 <_ZN12FlyingCamera4initEP11LevelObjecti+0x2c>
  3522fe:	e0b1      	b.n	352464 <_ZN12FlyingCamera4initEP11LevelObjecti+0x190>
  352300:	2300      	movs	r3, #0
  352302:	6763      	str	r3, [r4, #116]
  352304:	23ed      	movs	r3, #237
  352306:	009b      	lsls	r3, r3, #2
  352308:	58e8      	ldr	r0, [r5, r3]
  35230a:	469a      	mov	sl, r3
  35230c:	f72c ed40 	blx	27ed90 <_stack+0x1fed90>
  352310:	63a0      	str	r0, [r4, #56]
  352312:	682b      	ldr	r3, [r5, #0]
  352314:	af19      	add	r7, sp, #100
  352316:	1c38      	adds	r0, r7, #0
  352318:	1c29      	adds	r1, r5, #0
  35231a:	6ddb      	ldr	r3, [r3, #92]
  35231c:	4798      	blx	r3
  35231e:	68bb      	ldr	r3, [r7, #8]
  352320:	6861      	ldr	r1, [r4, #4]
  352322:	af16      	add	r7, sp, #88
  352324:	65a3      	str	r3, [r4, #88]
  352326:	680b      	ldr	r3, [r1, #0]
  352328:	1c38      	adds	r0, r7, #0
  35232a:	6e9b      	ldr	r3, [r3, #104]
  35232c:	4798      	blx	r3
  35232e:	6865      	ldr	r5, [r4, #4]
  352330:	23f0      	movs	r3, #240
  352332:	009b      	lsls	r3, r3, #2
  352334:	58e8      	ldr	r0, [r5, r3]
  352336:	f72c ed2c 	blx	27ed90 <_stack+0x1fed90>
  35233a:	6879      	ldr	r1, [r7, #4]
  35233c:	4680      	mov	r8, r0
  35233e:	f72c ef26 	blx	27f18c <_stack+0x1ff18c>
  352342:	68b9      	ldr	r1, [r7, #8]
  352344:	4681      	mov	r9, r0
  352346:	4640      	mov	r0, r8
  352348:	f72c ef20 	blx	27f18c <_stack+0x1ff18c>
  35234c:	9916      	ldr	r1, [sp, #88]
  35234e:	1c07      	adds	r7, r0, #0
  352350:	4640      	mov	r0, r8
  352352:	f72c ef1c 	blx	27f18c <_stack+0x1ff18c>
  352356:	464b      	mov	r3, r9
  352358:	6463      	str	r3, [r4, #68]
  35235a:	23ef      	movs	r3, #239
  35235c:	64a7      	str	r7, [r4, #72]
  35235e:	009b      	lsls	r3, r3, #2
  352360:	6420      	str	r0, [r4, #64]
  352362:	58e8      	ldr	r0, [r5, r3]
  352364:	f72c ed14 	blx	27ed90 <_stack+0x1fed90>
  352368:	64a0      	str	r0, [r4, #72]
  35236a:	682b      	ldr	r3, [r5, #0]
  35236c:	af13      	add	r7, sp, #76
  35236e:	1c38      	adds	r0, r7, #0
  352370:	6ddb      	ldr	r3, [r3, #92]
  352372:	1c29      	adds	r1, r5, #0
  352374:	4798      	blx	r3
  352376:	6c61      	ldr	r1, [r4, #68]
  352378:	6878      	ldr	r0, [r7, #4]
  35237a:	f72c ee30 	blx	27efdc <_stack+0x1fefdc>
  35237e:	6ca1      	ldr	r1, [r4, #72]
  352380:	4680      	mov	r8, r0
  352382:	68b8      	ldr	r0, [r7, #8]
  352384:	f72c ee2a 	blx	27efdc <_stack+0x1fefdc>
  352388:	6c21      	ldr	r1, [r4, #64]
  35238a:	1c07      	adds	r7, r0, #0
  35238c:	9813      	ldr	r0, [sp, #76]
  35238e:	f72c ee26 	blx	27efdc <_stack+0x1fefdc>
  352392:	ad10      	add	r5, sp, #64
  352394:	4643      	mov	r3, r8
  352396:	606b      	str	r3, [r5, #4]
  352398:	60af      	str	r7, [r5, #8]
  35239a:	1c29      	adds	r1, r5, #0
  35239c:	9010      	str	r0, [sp, #64]
  35239e:	1c20      	adds	r0, r4, #0
  3523a0:	f7fd fdf2 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  3523a4:	6833      	ldr	r3, [r6, #0]
  3523a6:	ad0d      	add	r5, sp, #52
  3523a8:	1c28      	adds	r0, r5, #0
  3523aa:	1c31      	adds	r1, r6, #0
  3523ac:	6ddb      	ldr	r3, [r3, #92]
  3523ae:	4798      	blx	r3
  3523b0:	9b0d      	ldr	r3, [sp, #52]
  3523b2:	1c31      	adds	r1, r6, #0
  3523b4:	65e3      	str	r3, [r4, #92]
  3523b6:	686b      	ldr	r3, [r5, #4]
  3523b8:	6623      	str	r3, [r4, #96]
  3523ba:	68ab      	ldr	r3, [r5, #8]
  3523bc:	ad0a      	add	r5, sp, #40
  3523be:	1c28      	adds	r0, r5, #0
  3523c0:	6663      	str	r3, [r4, #100]
  3523c2:	6833      	ldr	r3, [r6, #0]
  3523c4:	ae07      	add	r6, sp, #28
  3523c6:	6e9b      	ldr	r3, [r3, #104]
  3523c8:	4798      	blx	r3
  3523ca:	9b0a      	ldr	r3, [sp, #40]
  3523cc:	6861      	ldr	r1, [r4, #4]
  3523ce:	1c30      	adds	r0, r6, #0
  3523d0:	66a3      	str	r3, [r4, #104]
  3523d2:	686b      	ldr	r3, [r5, #4]
  3523d4:	66e3      	str	r3, [r4, #108]
  3523d6:	68ab      	ldr	r3, [r5, #8]
  3523d8:	6723      	str	r3, [r4, #112]
  3523da:	680b      	ldr	r3, [r1, #0]
  3523dc:	6e9b      	ldr	r3, [r3, #104]
  3523de:	4798      	blx	r3
  3523e0:	6865      	ldr	r5, [r4, #4]
  3523e2:	4653      	mov	r3, sl
  3523e4:	58e8      	ldr	r0, [r5, r3]
  3523e6:	f72c ecd4 	blx	27ed90 <_stack+0x1fed90>
  3523ea:	6871      	ldr	r1, [r6, #4]
  3523ec:	2380      	movs	r3, #128
  3523ee:	061b      	lsls	r3, r3, #24
  3523f0:	18c9      	adds	r1, r1, r3
  3523f2:	1c07      	adds	r7, r0, #0
  3523f4:	f72c eeca 	blx	27f18c <_stack+0x1ff18c>
  3523f8:	68b1      	ldr	r1, [r6, #8]
  3523fa:	2380      	movs	r3, #128
  3523fc:	061b      	lsls	r3, r3, #24
  3523fe:	18c9      	adds	r1, r1, r3
  352400:	4680      	mov	r8, r0
  352402:	1c38      	adds	r0, r7, #0
  352404:	f72c eec2 	blx	27f18c <_stack+0x1ff18c>
  352408:	9907      	ldr	r1, [sp, #28]
  35240a:	2380      	movs	r3, #128
  35240c:	061b      	lsls	r3, r3, #24
  35240e:	18c9      	adds	r1, r1, r3
  352410:	1c06      	adds	r6, r0, #0
  352412:	1c38      	adds	r0, r7, #0
  352414:	f72c eeba 	blx	27f18c <_stack+0x1ff18c>
  352418:	4643      	mov	r3, r8
  35241a:	6523      	str	r3, [r4, #80]
  35241c:	23ee      	movs	r3, #238
  35241e:	6566      	str	r6, [r4, #84]
  352420:	009b      	lsls	r3, r3, #2
  352422:	64e0      	str	r0, [r4, #76]
  352424:	58e8      	ldr	r0, [r5, r3]
  352426:	f72c ecb4 	blx	27ed90 <_stack+0x1fed90>
  35242a:	6560      	str	r0, [r4, #84]
  35242c:	682b      	ldr	r3, [r5, #0]
  35242e:	ae04      	add	r6, sp, #16
  352430:	1c30      	adds	r0, r6, #0
  352432:	6ddb      	ldr	r3, [r3, #92]
  352434:	1c29      	adds	r1, r5, #0
  352436:	4798      	blx	r3
  352438:	6d21      	ldr	r1, [r4, #80]
  35243a:	6870      	ldr	r0, [r6, #4]
  35243c:	f72c edce 	blx	27efdc <_stack+0x1fefdc>
  352440:	6d61      	ldr	r1, [r4, #84]
  352442:	1c07      	adds	r7, r0, #0
  352444:	68b0      	ldr	r0, [r6, #8]
  352446:	f72c edca 	blx	27efdc <_stack+0x1fefdc>
  35244a:	6ce1      	ldr	r1, [r4, #76]
  35244c:	1c06      	adds	r6, r0, #0
  35244e:	9804      	ldr	r0, [sp, #16]
  352450:	f72c edc4 	blx	27efdc <_stack+0x1fefdc>
  352454:	ad01      	add	r5, sp, #4
  352456:	9001      	str	r0, [sp, #4]
  352458:	606f      	str	r7, [r5, #4]
  35245a:	60ae      	str	r6, [r5, #8]
  35245c:	1c20      	adds	r0, r4, #0
  35245e:	1c29      	adds	r1, r5, #0
  352460:	f7fd fd8a 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  352464:	2300      	movs	r3, #0
  352466:	b01c      	add	sp, #112
  352468:	63e3      	str	r3, [r4, #60]
  35246a:	bc1c      	pop	{r2, r3, r4}
  35246c:	4690      	mov	r8, r2
  35246e:	4699      	mov	r9, r3
  352470:	46a2      	mov	sl, r4
  352472:	bdf0      	pop	{r4, r5, r6, r7, pc}
