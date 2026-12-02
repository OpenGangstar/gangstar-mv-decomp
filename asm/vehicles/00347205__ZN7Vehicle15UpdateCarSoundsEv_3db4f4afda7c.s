/* _ZN7Vehicle15UpdateCarSoundsEv
 * Vehicle::UpdateCarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52244
 * Address: 0x00347205  Size: 0x1b6
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52244
 * Status: analysis listing
 */

00347204 <_ZN7Vehicle15UpdateCarSoundsEv>:
  347204:	b5f0      	push	{r4, r5, r6, r7, lr}
  347206:	4647      	mov	r7, r8
  347208:	b480      	push	{r7}
  34720a:	26ea      	movs	r6, #234
  34720c:	25f2      	movs	r5, #242
  34720e:	006d      	lsls	r5, r5, #1
  347210:	0076      	lsls	r6, r6, #1
  347212:	5983      	ldr	r3, [r0, r6]
  347214:	5942      	ldr	r2, [r0, r5]
  347216:	1c04      	adds	r4, r0, #0
  347218:	601a      	str	r2, [r3, #0]
  34721a:	5947      	ldr	r7, [r0, r5]
  34721c:	2f01      	cmp	r7, #1
  34721e:	d005      	beq.n	34722c <_ZN7Vehicle15UpdateCarSoundsEv+0x28>
  347220:	2f02      	cmp	r7, #2
  347222:	d100      	bne.n	347226 <_ZN7Vehicle15UpdateCarSoundsEv+0x22>
  347224:	e0a4      	b.n	347370 <_ZN7Vehicle15UpdateCarSoundsEv+0x16c>
  347226:	bc04      	pop	{r2}
  347228:	4690      	mov	r8, r2
  34722a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34722c:	5983      	ldr	r3, [r0, r6]
  34722e:	22fc      	movs	r2, #252
  347230:	0052      	lsls	r2, r2, #1
  347232:	4698      	mov	r8, r3
  347234:	23fe      	movs	r3, #254
  347236:	005b      	lsls	r3, r3, #1
  347238:	5880      	ldr	r0, [r0, r2]
  34723a:	58e1      	ldr	r1, [r4, r3]
  34723c:	f737 ef3a 	blx	27f0b4 <_stack+0x1ff0b4>
  347240:	23f8      	movs	r3, #248
  347242:	005b      	lsls	r3, r3, #1
  347244:	1c05      	adds	r5, r0, #0
  347246:	58e0      	ldr	r0, [r4, r3]
  347248:	f737 eda2 	blx	27ed90 <_stack+0x1fed90>
  34724c:	1c01      	adds	r1, r0, #0
  34724e:	1c28      	adds	r0, r5, #0
  347250:	f737 ef9c 	blx	27f18c <_stack+0x1ff18c>
  347254:	f737 eb9e 	blx	27e994 <_stack+0x1fe994>
  347258:	23f6      	movs	r3, #246
  34725a:	005b      	lsls	r3, r3, #1
  34725c:	58e3      	ldr	r3, [r4, r3]
  34725e:	18c0      	adds	r0, r0, r3
  347260:	4643      	mov	r3, r8
  347262:	6098      	str	r0, [r3, #8]
  347264:	23f4      	movs	r3, #244
  347266:	005b      	lsls	r3, r3, #1
  347268:	59a2      	ldr	r2, [r4, r6]
  34726a:	5ce3      	ldrb	r3, [r4, r3]
  34726c:	7113      	strb	r3, [r2, #4]
  34726e:	23ca      	movs	r3, #202
  347270:	005b      	lsls	r3, r3, #1
  347272:	59a2      	ldr	r2, [r4, r6]
  347274:	58e3      	ldr	r3, [r4, r3]
  347276:	6113      	str	r3, [r2, #16]
  347278:	2382      	movs	r3, #130
  34727a:	009b      	lsls	r3, r3, #2
  34727c:	58e2      	ldr	r2, [r4, r3]
  34727e:	2a00      	cmp	r2, #0
  347280:	d045      	beq.n	34730e <_ZN7Vehicle15UpdateCarSoundsEv+0x10a>
  347282:	2280      	movs	r2, #128
  347284:	0092      	lsls	r2, r2, #2
  347286:	58a2      	ldr	r2, [r4, r2]
  347288:	59a1      	ldr	r1, [r4, r6]
  34728a:	60ca      	str	r2, [r1, #12]
  34728c:	58e2      	ldr	r2, [r4, r3]
  34728e:	2382      	movs	r3, #130
  347290:	3a01      	subs	r2, #1
  347292:	009b      	lsls	r3, r3, #2
  347294:	50e2      	str	r2, [r4, r3]
  347296:	2a00      	cmp	r2, #0
  347298:	db73      	blt.n	347382 <_ZN7Vehicle15UpdateCarSoundsEv+0x17e>
  34729a:	23f4      	movs	r3, #244
  34729c:	005b      	lsls	r3, r3, #1
  34729e:	5ce3      	ldrb	r3, [r4, r3]
  3472a0:	2b00      	cmp	r3, #0
  3472a2:	d108      	bne.n	3472b6 <_ZN7Vehicle15UpdateCarSoundsEv+0xb2>
  3472a4:	23e4      	movs	r3, #228
  3472a6:	5ce3      	ldrb	r3, [r4, r3]
  3472a8:	2b00      	cmp	r3, #0
  3472aa:	d104      	bne.n	3472b6 <_ZN7Vehicle15UpdateCarSoundsEv+0xb2>
  3472ac:	23ea      	movs	r3, #234
  3472ae:	005b      	lsls	r3, r3, #1
  3472b0:	58e3      	ldr	r3, [r4, r3]
  3472b2:	2201      	movs	r2, #1
  3472b4:	60da      	str	r2, [r3, #12]
  3472b6:	25ea      	movs	r5, #234
  3472b8:	006d      	lsls	r5, r5, #1
  3472ba:	5963      	ldr	r3, [r4, r5]
  3472bc:	22fe      	movs	r2, #254
  3472be:	0592      	lsls	r2, r2, #22
  3472c0:	615a      	str	r2, [r3, #20]
  3472c2:	5963      	ldr	r3, [r4, r5]
  3472c4:	2683      	movs	r6, #131
  3472c6:	00b6      	lsls	r6, r6, #2
  3472c8:	689a      	ldr	r2, [r3, #8]
  3472ca:	61da      	str	r2, [r3, #28]
  3472cc:	5963      	ldr	r3, [r4, r5]
  3472ce:	689a      	ldr	r2, [r3, #8]
  3472d0:	619a      	str	r2, [r3, #24]
  3472d2:	23e8      	movs	r3, #232
  3472d4:	005b      	lsls	r3, r3, #1
  3472d6:	58e0      	ldr	r0, [r4, r3]
  3472d8:	5961      	ldr	r1, [r4, r5]
  3472da:	f023 fdf9 	bl	36aed0 <_ZN9CarSounds6UpdateEP18CarSoundParameters>
  3472de:	23ca      	movs	r3, #202
  3472e0:	005b      	lsls	r3, r3, #1
  3472e2:	58e0      	ldr	r0, [r4, r3]
  3472e4:	f737 ed54 	blx	27ed90 <_stack+0x1fed90>
  3472e8:	5962      	ldr	r2, [r4, r5]
  3472ea:	51a0      	str	r0, [r4, r6]
  3472ec:	23f0      	movs	r3, #240
  3472ee:	6891      	ldr	r1, [r2, #8]
  3472f0:	005b      	lsls	r3, r3, #1
  3472f2:	50e1      	str	r1, [r4, r3]
  3472f4:	68d2      	ldr	r2, [r2, #12]
  3472f6:	2380      	movs	r3, #128
  3472f8:	009b      	lsls	r3, r3, #2
  3472fa:	50e2      	str	r2, [r4, r3]
  3472fc:	23f4      	movs	r3, #244
  3472fe:	005b      	lsls	r3, r3, #1
  347300:	5ce2      	ldrb	r2, [r4, r3]
  347302:	2a00      	cmp	r2, #0
  347304:	d100      	bne.n	347308 <_ZN7Vehicle15UpdateCarSoundsEv+0x104>
  347306:	e78e      	b.n	347226 <_ZN7Vehicle15UpdateCarSoundsEv+0x22>
  347308:	2200      	movs	r2, #0
  34730a:	54e2      	strb	r2, [r4, r3]
  34730c:	e78b      	b.n	347226 <_ZN7Vehicle15UpdateCarSoundsEv+0x22>
  34730e:	6e63      	ldr	r3, [r4, #100]
  347310:	2b01      	cmp	r3, #1
  347312:	d047      	beq.n	3473a4 <_ZN7Vehicle15UpdateCarSoundsEv+0x1a0>
  347314:	2500      	movs	r5, #0
  347316:	2b03      	cmp	r3, #3
  347318:	d106      	bne.n	347328 <_ZN7Vehicle15UpdateCarSoundsEv+0x124>
  34731a:	23c0      	movs	r3, #192
  34731c:	005b      	lsls	r3, r3, #1
  34731e:	58e5      	ldr	r5, [r4, r3]
  347320:	086d      	lsrs	r5, r5, #1
  347322:	402f      	ands	r7, r5
  347324:	063d      	lsls	r5, r7, #24
  347326:	0e2d      	lsrs	r5, r5, #24
  347328:	23ca      	movs	r3, #202
  34732a:	005b      	lsls	r3, r3, #1
  34732c:	58e0      	ldr	r0, [r4, r3]
  34732e:	f737 ed30 	blx	27ed90 <_stack+0x1fed90>
  347332:	2683      	movs	r6, #131
  347334:	00b6      	lsls	r6, r6, #2
  347336:	1c01      	adds	r1, r0, #0
  347338:	59a0      	ldr	r0, [r4, r6]
  34733a:	f737 e922 	blx	27e580 <_stack+0x1fe580>
  34733e:	2800      	cmp	r0, #0
  347340:	d001      	beq.n	347346 <_ZN7Vehicle15UpdateCarSoundsEv+0x142>
  347342:	2d00      	cmp	r5, #0
  347344:	d120      	bne.n	347388 <_ZN7Vehicle15UpdateCarSoundsEv+0x184>
  347346:	23ea      	movs	r3, #234
  347348:	005b      	lsls	r3, r3, #1
  34734a:	58e3      	ldr	r3, [r4, r3]
  34734c:	2200      	movs	r2, #0
  34734e:	60da      	str	r2, [r3, #12]
  347350:	22ea      	movs	r2, #234
  347352:	0052      	lsls	r2, r2, #1
  347354:	58a1      	ldr	r1, [r4, r2]
  347356:	2380      	movs	r3, #128
  347358:	009b      	lsls	r3, r3, #2
  34735a:	58e2      	ldr	r2, [r4, r3]
  34735c:	68cb      	ldr	r3, [r1, #12]
  34735e:	429a      	cmp	r2, r3
  347360:	d027      	beq.n	3473b2 <_ZN7Vehicle15UpdateCarSoundsEv+0x1ae>
  347362:	2381      	movs	r3, #129
  347364:	009b      	lsls	r3, r3, #2
  347366:	58e2      	ldr	r2, [r4, r3]
  347368:	2382      	movs	r3, #130
  34736a:	009b      	lsls	r3, r3, #2
  34736c:	50e2      	str	r2, [r4, r3]
  34736e:	e78e      	b.n	34728e <_ZN7Vehicle15UpdateCarSoundsEv+0x8a>
  347370:	23e8      	movs	r3, #232
  347372:	005b      	lsls	r3, r3, #1
  347374:	58c0      	ldr	r0, [r0, r3]
  347376:	59a1      	ldr	r1, [r4, r6]
  347378:	f023 fdaa 	bl	36aed0 <_ZN9CarSounds6UpdateEP18CarSoundParameters>
  34737c:	2300      	movs	r3, #0
  34737e:	5163      	str	r3, [r4, r5]
  347380:	e751      	b.n	347226 <_ZN7Vehicle15UpdateCarSoundsEv+0x22>
  347382:	2200      	movs	r2, #0
  347384:	50e2      	str	r2, [r4, r3]
  347386:	e788      	b.n	34729a <_ZN7Vehicle15UpdateCarSoundsEv+0x96>
  347388:	23ea      	movs	r3, #234
  34738a:	005b      	lsls	r3, r3, #1
  34738c:	58e3      	ldr	r3, [r4, r3]
  34738e:	689a      	ldr	r2, [r3, #8]
  347390:	2a00      	cmp	r2, #0
  347392:	d0db      	beq.n	34734c <_ZN7Vehicle15UpdateCarSoundsEv+0x148>
  347394:	22f4      	movs	r2, #244
  347396:	0052      	lsls	r2, r2, #1
  347398:	5ca2      	ldrb	r2, [r4, r2]
  34739a:	2a00      	cmp	r2, #0
  34739c:	d1d6      	bne.n	34734c <_ZN7Vehicle15UpdateCarSoundsEv+0x148>
  34739e:	2201      	movs	r2, #1
  3473a0:	60da      	str	r2, [r3, #12]
  3473a2:	e7d5      	b.n	347350 <_ZN7Vehicle15UpdateCarSoundsEv+0x14c>
  3473a4:	22c0      	movs	r2, #192
  3473a6:	0052      	lsls	r2, r2, #1
  3473a8:	58a5      	ldr	r5, [r4, r2]
  3473aa:	402b      	ands	r3, r5
  3473ac:	061d      	lsls	r5, r3, #24
  3473ae:	0e2d      	lsrs	r5, r5, #24
  3473b0:	e7ba      	b.n	347328 <_ZN7Vehicle15UpdateCarSoundsEv+0x124>
  3473b2:	2382      	movs	r3, #130
  3473b4:	009b      	lsls	r3, r3, #2
  3473b6:	58e2      	ldr	r2, [r4, r3]
  3473b8:	e769      	b.n	34728e <_ZN7Vehicle15UpdateCarSoundsEv+0x8a>
