/* _ZN4MotoC1Ev
 * Moto::Moto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47342
 * Address: 0x003452dd  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47342
 * Status: analysis listing
 */

003452dc <_ZN4MotoC1Ev>:
  3452dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3452de:	4647      	mov	r7, r8
  3452e0:	b480      	push	{r7}
  3452e2:	4e45      	ldr	r6, [pc, #276]	(3453f8 <_ZN4MotoC1Ev+0x11c>)
  3452e4:	1c04      	adds	r4, r0, #0
  3452e6:	f003 fdcd 	bl	348e84 <_ZN7VehicleC2Ev>
  3452ea:	4b44      	ldr	r3, [pc, #272]	(3453fc <_ZN4MotoC1Ev+0x120>)
  3452ec:	447e      	add	r6, pc
  3452ee:	2500      	movs	r5, #0
  3452f0:	58f3      	ldr	r3, [r6, r3]
  3452f2:	4943      	ldr	r1, [pc, #268]	(345400 <_ZN4MotoC1Ev+0x124>)
  3452f4:	2090      	movs	r0, #144
  3452f6:	1c1a      	adds	r2, r3, #0
  3452f8:	33a9      	adds	r3, #169
  3452fa:	33ff      	adds	r3, #255
  3452fc:	62e3      	str	r3, [r4, #44]
  3452fe:	4b41      	ldr	r3, [pc, #260]	(345404 <_ZN4MotoC1Ev+0x128>)
  345300:	3208      	adds	r2, #8
  345302:	6022      	str	r2, [r4, #0]
  345304:	50e5      	str	r5, [r4, r3]
  345306:	2384      	movs	r3, #132
  345308:	00db      	lsls	r3, r3, #3
  34530a:	50e5      	str	r5, [r4, r3]
  34530c:	2385      	movs	r3, #133
  34530e:	00db      	lsls	r3, r3, #3
  345310:	50e5      	str	r5, [r4, r3]
  345312:	4b3d      	ldr	r3, [pc, #244]	(345408 <_ZN4MotoC1Ev+0x12c>)
  345314:	22fc      	movs	r2, #252
  345316:	0592      	lsls	r2, r2, #22
  345318:	50e5      	str	r5, [r4, r3]
  34531a:	3308      	adds	r3, #8
  34531c:	50e5      	str	r5, [r4, r3]
  34531e:	2387      	movs	r3, #135
  345320:	00db      	lsls	r3, r3, #3
  345322:	50e5      	str	r5, [r4, r3]
  345324:	4b39      	ldr	r3, [pc, #228]	(34540c <_ZN4MotoC1Ev+0x130>)
  345326:	50e5      	str	r5, [r4, r3]
  345328:	2389      	movs	r3, #137
  34532a:	00db      	lsls	r3, r3, #3
  34532c:	50e2      	str	r2, [r4, r3]
  34532e:	4a38      	ldr	r2, [pc, #224]	(345410 <_ZN4MotoC1Ev+0x134>)
  345330:	4b38      	ldr	r3, [pc, #224]	(345414 <_ZN4MotoC1Ev+0x138>)
  345332:	50e2      	str	r2, [r4, r3]
  345334:	228a      	movs	r2, #138
  345336:	2300      	movs	r3, #0
  345338:	00d2      	lsls	r2, r2, #3
  34533a:	54a3      	strb	r3, [r4, r2]
  34533c:	2201      	movs	r2, #1
  34533e:	4252      	negs	r2, r2
  345340:	5062      	str	r2, [r4, r1]
  345342:	228b      	movs	r2, #139
  345344:	00d2      	lsls	r2, r2, #3
  345346:	54a3      	strb	r3, [r4, r2]
  345348:	228c      	movs	r2, #140
  34534a:	00d2      	lsls	r2, r2, #3
  34534c:	4932      	ldr	r1, [pc, #200]	(345418 <_ZN4MotoC1Ev+0x13c>)
  34534e:	50a3      	str	r3, [r4, r2]
  345350:	226c      	movs	r2, #108
  345352:	54a3      	strb	r3, [r4, r2]
  345354:	2202      	movs	r2, #2
  345356:	2384      	movs	r3, #132
  345358:	50e2      	str	r2, [r4, r3]
  34535a:	1871      	adds	r1, r6, r1
  34535c:	223e      	movs	r2, #62
  34535e:	2302      	movs	r3, #2
  345360:	f73c f8de 	bl	281520 <_Z11CustomAllocjPKcii>
  345364:	1c06      	adds	r6, r0, #0
  345366:	1c03      	adds	r3, r0, #0
  345368:	3690      	adds	r6, #144
  34536a:	2200      	movs	r2, #0
  34536c:	1c19      	adds	r1, r3, #0
  34536e:	601a      	str	r2, [r3, #0]
  345370:	605a      	str	r2, [r3, #4]
  345372:	721a      	strb	r2, [r3, #8]
  345374:	60dd      	str	r5, [r3, #12]
  345376:	611d      	str	r5, [r3, #16]
  345378:	615d      	str	r5, [r3, #20]
  34537a:	619d      	str	r5, [r3, #24]
  34537c:	61dd      	str	r5, [r3, #28]
  34537e:	621d      	str	r5, [r3, #32]
  345380:	625d      	str	r5, [r3, #36]
  345382:	629d      	str	r5, [r3, #40]
  345384:	62dd      	str	r5, [r3, #44]
  345386:	631d      	str	r5, [r3, #48]
  345388:	3134      	adds	r1, #52
  34538a:	639d      	str	r5, [r3, #56]
  34538c:	63dd      	str	r5, [r3, #60]
  34538e:	641d      	str	r5, [r3, #64]
  345390:	645a      	str	r2, [r3, #68]
  345392:	3348      	adds	r3, #72
  345394:	700a      	strb	r2, [r1, #0]
  345396:	42b3      	cmp	r3, r6
  345398:	d1e8      	bne.n	34536c <_ZN4MotoC1Ev+0x90>
  34539a:	2388      	movs	r3, #136
  34539c:	50e0      	str	r0, [r4, r3]
  34539e:	2384      	movs	r3, #132
  3453a0:	58e3      	ldr	r3, [r4, r3]
  3453a2:	2b00      	cmp	r3, #0
  3453a4:	dd23      	ble.n	3453ee <_ZN4MotoC1Ev+0x112>
  3453a6:	2634      	movs	r6, #52
  3453a8:	2788      	movs	r7, #136
  3453aa:	46b0      	mov	r8, r6
  3453ac:	2100      	movs	r1, #0
  3453ae:	2200      	movs	r2, #0
  3453b0:	2300      	movs	r3, #0
  3453b2:	2684      	movs	r6, #132
  3453b4:	46bc      	mov	ip, r7
  3453b6:	e001      	b.n	3453bc <_ZN4MotoC1Ev+0xe0>
  3453b8:	4667      	mov	r7, ip
  3453ba:	59e0      	ldr	r0, [r4, r7]
  3453bc:	1840      	adds	r0, r0, r1
  3453be:	4647      	mov	r7, r8
  3453c0:	6003      	str	r3, [r0, #0]
  3453c2:	6043      	str	r3, [r0, #4]
  3453c4:	7203      	strb	r3, [r0, #8]
  3453c6:	60c5      	str	r5, [r0, #12]
  3453c8:	6105      	str	r5, [r0, #16]
  3453ca:	6145      	str	r5, [r0, #20]
  3453cc:	6185      	str	r5, [r0, #24]
  3453ce:	61c5      	str	r5, [r0, #28]
  3453d0:	6205      	str	r5, [r0, #32]
  3453d2:	6245      	str	r5, [r0, #36]
  3453d4:	6285      	str	r5, [r0, #40]
  3453d6:	62c5      	str	r5, [r0, #44]
  3453d8:	6305      	str	r5, [r0, #48]
  3453da:	55c3      	strb	r3, [r0, r7]
  3453dc:	6405      	str	r5, [r0, #64]
  3453de:	63c5      	str	r5, [r0, #60]
  3453e0:	6385      	str	r5, [r0, #56]
  3453e2:	6443      	str	r3, [r0, #68]
  3453e4:	59a0      	ldr	r0, [r4, r6]
  3453e6:	3201      	adds	r2, #1
  3453e8:	3148      	adds	r1, #72
  3453ea:	4290      	cmp	r0, r2
  3453ec:	dce4      	bgt.n	3453b8 <_ZN4MotoC1Ev+0xdc>
  3453ee:	1c20      	adds	r0, r4, #0
  3453f0:	bc04      	pop	{r2}
  3453f2:	4690      	mov	r8, r2
  3453f4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3453f6:	46c0      	nop			(mov r8, r8)
  3453f8:	0032e898 	.word	0x0032e898
  3453fc:	000026f0 	.word	0x000026f0
  345400:	00000454 	.word	0x00000454
  345404:	0000041c 	.word	0x0000041c
  345408:	0000042c 	.word	0x0000042c
  34540c:	00000444 	.word	0x00000444
  345410:	3f19999a 	.word	0x3f19999a
  345414:	0000044c 	.word	0x0000044c
  345418:	fff4e8c8 	.word	0xfff4e8c8
