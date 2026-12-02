/* _ZN7Vehicle12HandleLightsEf
 * Vehicle::HandleLights(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49634
 * Address: 0x0034f1e9  Size: 0x234
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49634
 * Status: analysis listing
 */

0034f1e8 <_ZN7Vehicle12HandleLightsEf>:
  34f1e8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  34f1ea:	4657      	mov	r7, sl
  34f1ec:	4646      	mov	r6, r8
  34f1ee:	b4c0      	push	{r6, r7}
  34f1f0:	22b3      	movs	r2, #179
  34f1f2:	0092      	lsls	r2, r2, #2
  34f1f4:	1887      	adds	r7, r0, r2
  34f1f6:	3248      	adds	r2, #72
  34f1f8:	1812      	adds	r2, r2, r0
  34f1fa:	4692      	mov	sl, r2
  34f1fc:	22bc      	movs	r2, #188
  34f1fe:	0092      	lsls	r2, r2, #2
  34f200:	4b83      	ldr	r3, [pc, #524]	(34f410 <_ZN7Vehicle12HandleLightsEf+0x228>)
  34f202:	1886      	adds	r6, r0, r2
  34f204:	4a83      	ldr	r2, [pc, #524]	(34f414 <_ZN7Vehicle12HandleLightsEf+0x22c>)
  34f206:	447b      	add	r3, pc
  34f208:	1c04      	adds	r4, r0, #0
  34f20a:	589d      	ldr	r5, [r3, r2]
  34f20c:	4688      	mov	r8, r1
  34f20e:	1c28      	adds	r0, r5, #0
  34f210:	f7d0 fc8a 	bl	31fb28 <_ZNK7DayTime7getHourEv>
  34f214:	2811      	cmp	r0, #17
  34f216:	dc00      	bgt.n	34f21a <_ZN7Vehicle12HandleLightsEf+0x32>
  34f218:	e0bf      	b.n	34f39a <_ZN7Vehicle12HandleLightsEf+0x1b2>
  34f21a:	2201      	movs	r2, #1
  34f21c:	23a0      	movs	r3, #160
  34f21e:	009b      	lsls	r3, r3, #2
  34f220:	58e1      	ldr	r1, [r4, r3]
  34f222:	23e3      	movs	r3, #227
  34f224:	009b      	lsls	r3, r3, #2
  34f226:	58e0      	ldr	r0, [r4, r3]
  34f228:	2800      	cmp	r0, #0
  34f22a:	d001      	beq.n	34f230 <_ZN7Vehicle12HandleLightsEf+0x48>
  34f22c:	2a00      	cmp	r2, #0
  34f22e:	d147      	bne.n	34f2c0 <_ZN7Vehicle12HandleLightsEf+0xd8>
  34f230:	25c0      	movs	r5, #192
  34f232:	1c30      	adds	r0, r6, #0
  34f234:	2100      	movs	r1, #0
  34f236:	2200      	movs	r2, #0
  34f238:	006d      	lsls	r5, r5, #1
  34f23a:	f7f6 fc1f 	bl	345a7c <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  34f23e:	5963      	ldr	r3, [r4, r5]
  34f240:	2602      	movs	r6, #2
  34f242:	4233      	tst	r3, r6
  34f244:	d152      	bne.n	34f2ec <_ZN7Vehicle12HandleLightsEf+0x104>
  34f246:	1c38      	adds	r0, r7, #0
  34f248:	f7f6 fbfc 	bl	345a44 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv>
  34f24c:	2800      	cmp	r0, #0
  34f24e:	d15b      	bne.n	34f308 <_ZN7Vehicle12HandleLightsEf+0x120>
  34f250:	259f      	movs	r5, #159
  34f252:	00ad      	lsls	r5, r5, #2
  34f254:	5960      	ldr	r0, [r4, r5]
  34f256:	2800      	cmp	r0, #0
  34f258:	d02e      	beq.n	34f2b8 <_ZN7Vehicle12HandleLightsEf+0xd0>
  34f25a:	23c0      	movs	r3, #192
  34f25c:	005b      	lsls	r3, r3, #1
  34f25e:	58e3      	ldr	r3, [r4, r3]
  34f260:	011a      	lsls	r2, r3, #4
  34f262:	d460      	bmi.n	34f326 <_ZN7Vehicle12HandleLightsEf+0x13e>
  34f264:	6803      	ldr	r3, [r0, #0]
  34f266:	2100      	movs	r1, #0
  34f268:	6c9b      	ldr	r3, [r3, #72]
  34f26a:	4798      	blx	r3
  34f26c:	239f      	movs	r3, #159
  34f26e:	009b      	lsls	r3, r3, #2
  34f270:	58e0      	ldr	r0, [r4, r3]
  34f272:	f09a f93f 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34f276:	6803      	ldr	r3, [r0, #0]
  34f278:	4283      	cmp	r3, r0
  34f27a:	d01d      	beq.n	34f2b8 <_ZN7Vehicle12HandleLightsEf+0xd0>
  34f27c:	681b      	ldr	r3, [r3, #0]
  34f27e:	4298      	cmp	r0, r3
  34f280:	d1fc      	bne.n	34f27c <_ZN7Vehicle12HandleLightsEf+0x94>
  34f282:	239f      	movs	r3, #159
  34f284:	009b      	lsls	r3, r3, #2
  34f286:	58e0      	ldr	r0, [r4, r3]
  34f288:	f09a f934 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34f28c:	6803      	ldr	r3, [r0, #0]
  34f28e:	6898      	ldr	r0, [r3, #8]
  34f290:	6803      	ldr	r3, [r0, #0]
  34f292:	6c5b      	ldr	r3, [r3, #68]
  34f294:	4798      	blx	r3
  34f296:	1e04      	subs	r4, r0, #0
  34f298:	d00e      	beq.n	34f2b8 <_ZN7Vehicle12HandleLightsEf+0xd0>
  34f29a:	6823      	ldr	r3, [r4, #0]
  34f29c:	1c20      	adds	r0, r4, #0
  34f29e:	2100      	movs	r1, #0
  34f2a0:	6c1b      	ldr	r3, [r3, #64]
  34f2a2:	4798      	blx	r3
  34f2a4:	6823      	ldr	r3, [r4, #0]
  34f2a6:	6921      	ldr	r1, [r4, #16]
  34f2a8:	1c20      	adds	r0, r4, #0
  34f2aa:	68db      	ldr	r3, [r3, #12]
  34f2ac:	4798      	blx	r3
  34f2ae:	6823      	ldr	r3, [r4, #0]
  34f2b0:	1c20      	adds	r0, r4, #0
  34f2b2:	2100      	movs	r1, #0
  34f2b4:	6c9b      	ldr	r3, [r3, #72]
  34f2b6:	4798      	blx	r3
  34f2b8:	bc0c      	pop	{r2, r3}
  34f2ba:	4690      	mov	r8, r2
  34f2bc:	469a      	mov	sl, r3
  34f2be:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  34f2c0:	2900      	cmp	r1, #0
  34f2c2:	d0b5      	beq.n	34f230 <_ZN7Vehicle12HandleLightsEf+0x48>
  34f2c4:	f78b f838 	bl	2da338 <_ZN16CCarMorphingMesh14getFrontWeightEv>
  34f2c8:	4953      	ldr	r1, [pc, #332]	(34f418 <_ZN7Vehicle12HandleLightsEf+0x230>)
  34f2ca:	1c05      	adds	r5, r0, #0
  34f2cc:	4640      	mov	r0, r8
  34f2ce:	f72f ef5e 	blx	27f18c <_stack+0x1ff18c>
  34f2d2:	f72f eb60 	blx	27e994 <_stack+0x1fe994>
  34f2d6:	1c2a      	adds	r2, r5, #0
  34f2d8:	25c0      	movs	r5, #192
  34f2da:	1c01      	adds	r1, r0, #0
  34f2dc:	006d      	lsls	r5, r5, #1
  34f2de:	1c30      	adds	r0, r6, #0
  34f2e0:	f7ff ff08 	bl	34f0f4 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif>
  34f2e4:	5963      	ldr	r3, [r4, r5]
  34f2e6:	2602      	movs	r6, #2
  34f2e8:	4233      	tst	r3, r6
  34f2ea:	d0ac      	beq.n	34f246 <_ZN7Vehicle12HandleLightsEf+0x5e>
  34f2ec:	1c38      	adds	r0, r7, #0
  34f2ee:	f7f6 fba9 	bl	345a44 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv>
  34f2f2:	2800      	cmp	r0, #0
  34f2f4:	d159      	bne.n	34f3aa <_ZN7Vehicle12HandleLightsEf+0x1c2>
  34f2f6:	5963      	ldr	r3, [r4, r5]
  34f2f8:	401e      	ands	r6, r3
  34f2fa:	2e00      	cmp	r6, #0
  34f2fc:	d1a8      	bne.n	34f250 <_ZN7Vehicle12HandleLightsEf+0x68>
  34f2fe:	1c38      	adds	r0, r7, #0
  34f300:	f7f6 fba0 	bl	345a44 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv>
  34f304:	2800      	cmp	r0, #0
  34f306:	d0a3      	beq.n	34f250 <_ZN7Vehicle12HandleLightsEf+0x68>
  34f308:	1c38      	adds	r0, r7, #0
  34f30a:	2100      	movs	r1, #0
  34f30c:	f7f6 fba4 	bl	345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  34f310:	4650      	mov	r0, sl
  34f312:	2100      	movs	r1, #0
  34f314:	f7f6 fba0 	bl	345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  34f318:	1c38      	adds	r0, r7, #0
  34f31a:	f7f8 fab5 	bl	347888 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv>
  34f31e:	4650      	mov	r0, sl
  34f320:	f7f8 fab2 	bl	347888 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv>
  34f324:	e794      	b.n	34f250 <_ZN7Vehicle12HandleLightsEf+0x68>
  34f326:	238e      	movs	r3, #142
  34f328:	005b      	lsls	r3, r3, #1
  34f32a:	58c3      	ldr	r3, [r0, r3]
  34f32c:	07da      	lsls	r2, r3, #31
  34f32e:	d4c3      	bmi.n	34f2b8 <_ZN7Vehicle12HandleLightsEf+0xd0>
  34f330:	6803      	ldr	r3, [r0, #0]
  34f332:	2101      	movs	r1, #1
  34f334:	6c9b      	ldr	r3, [r3, #72]
  34f336:	4798      	blx	r3
  34f338:	5960      	ldr	r0, [r4, r5]
  34f33a:	f09a f8db 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34f33e:	6803      	ldr	r3, [r0, #0]
  34f340:	4283      	cmp	r3, r0
  34f342:	d01e      	beq.n	34f382 <_ZN7Vehicle12HandleLightsEf+0x19a>
  34f344:	681b      	ldr	r3, [r3, #0]
  34f346:	4298      	cmp	r0, r3
  34f348:	d1fc      	bne.n	34f344 <_ZN7Vehicle12HandleLightsEf+0x15c>
  34f34a:	239f      	movs	r3, #159
  34f34c:	009b      	lsls	r3, r3, #2
  34f34e:	58e0      	ldr	r0, [r4, r3]
  34f350:	f09a f8d0 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34f354:	6803      	ldr	r3, [r0, #0]
  34f356:	6898      	ldr	r0, [r3, #8]
  34f358:	6803      	ldr	r3, [r0, #0]
  34f35a:	6c5b      	ldr	r3, [r3, #68]
  34f35c:	4798      	blx	r3
  34f35e:	1e05      	subs	r5, r0, #0
  34f360:	d00f      	beq.n	34f382 <_ZN7Vehicle12HandleLightsEf+0x19a>
  34f362:	682b      	ldr	r3, [r5, #0]
  34f364:	1c28      	adds	r0, r5, #0
  34f366:	2101      	movs	r1, #1
  34f368:	6c1b      	ldr	r3, [r3, #64]
  34f36a:	4798      	blx	r3
  34f36c:	682b      	ldr	r3, [r5, #0]
  34f36e:	6929      	ldr	r1, [r5, #16]
  34f370:	1c28      	adds	r0, r5, #0
  34f372:	68db      	ldr	r3, [r3, #12]
  34f374:	4798      	blx	r3
  34f376:	682b      	ldr	r3, [r5, #0]
  34f378:	21fe      	movs	r1, #254
  34f37a:	1c28      	adds	r0, r5, #0
  34f37c:	6c9b      	ldr	r3, [r3, #72]
  34f37e:	0589      	lsls	r1, r1, #22
  34f380:	4798      	blx	r3
  34f382:	239f      	movs	r3, #159
  34f384:	009b      	lsls	r3, r3, #2
  34f386:	58e0      	ldr	r0, [r4, r3]
  34f388:	2800      	cmp	r0, #0
  34f38a:	d095      	beq.n	34f2b8 <_ZN7Vehicle12HandleLightsEf+0xd0>
  34f38c:	23c0      	movs	r3, #192
  34f38e:	005b      	lsls	r3, r3, #1
  34f390:	58e3      	ldr	r3, [r4, r3]
  34f392:	011a      	lsls	r2, r3, #4
  34f394:	d500      	bpl.n	34f398 <_ZN7Vehicle12HandleLightsEf+0x1b0>
  34f396:	e78f      	b.n	34f2b8 <_ZN7Vehicle12HandleLightsEf+0xd0>
  34f398:	e764      	b.n	34f264 <_ZN7Vehicle12HandleLightsEf+0x7c>
  34f39a:	1c28      	adds	r0, r5, #0
  34f39c:	f7d0 fbc4 	bl	31fb28 <_ZNK7DayTime7getHourEv>
  34f3a0:	2200      	movs	r2, #0
  34f3a2:	2804      	cmp	r0, #4
  34f3a4:	dd00      	ble.n	34f3a8 <_ZN7Vehicle12HandleLightsEf+0x1c0>
  34f3a6:	e739      	b.n	34f21c <_ZN7Vehicle12HandleLightsEf+0x34>
  34f3a8:	e737      	b.n	34f21a <_ZN7Vehicle12HandleLightsEf+0x32>
  34f3aa:	23e3      	movs	r3, #227
  34f3ac:	009b      	lsls	r3, r3, #2
  34f3ae:	58e0      	ldr	r0, [r4, r3]
  34f3b0:	f78a ffc6 	bl	2da340 <_ZN16CCarMorphingMesh13getBackWeightEv>
  34f3b4:	f72f ec92 	blx	27ecdc <_stack+0x1fecdc>
  34f3b8:	4b14      	ldr	r3, [pc, #80]	(34f40c <_ZN7Vehicle12HandleLightsEf+0x224>)
  34f3ba:	4a13      	ldr	r2, [pc, #76]	(34f408 <_ZN7Vehicle12HandleLightsEf+0x220>)
  34f3bc:	f72f ec22 	blx	27ec04 <_stack+0x1fec04>
  34f3c0:	2800      	cmp	r0, #0
  34f3c2:	d098      	beq.n	34f2f6 <_ZN7Vehicle12HandleLightsEf+0x10e>
  34f3c4:	6e63      	ldr	r3, [r4, #100]
  34f3c6:	2b03      	cmp	r3, #3
  34f3c8:	d00e      	beq.n	34f3e8 <_ZN7Vehicle12HandleLightsEf+0x200>
  34f3ca:	2b01      	cmp	r3, #1
  34f3cc:	d193      	bne.n	34f2f6 <_ZN7Vehicle12HandleLightsEf+0x10e>
  34f3ce:	1c38      	adds	r0, r7, #0
  34f3d0:	2101      	movs	r1, #1
  34f3d2:	f7f6 fb41 	bl	345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  34f3d6:	4650      	mov	r0, sl
  34f3d8:	2100      	movs	r1, #0
  34f3da:	f7f6 fb3d 	bl	345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  34f3de:	1c38      	adds	r0, r7, #0
  34f3e0:	2100      	movs	r1, #0
  34f3e2:	f7f8 fa83 	bl	3478ec <_ZN7Vehicle13LightNodeInfo9StartAnimEb>
  34f3e6:	e786      	b.n	34f2f6 <_ZN7Vehicle12HandleLightsEf+0x10e>
  34f3e8:	1c38      	adds	r0, r7, #0
  34f3ea:	2100      	movs	r1, #0
  34f3ec:	f7f6 fb34 	bl	345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  34f3f0:	4650      	mov	r0, sl
  34f3f2:	2101      	movs	r1, #1
  34f3f4:	f7f6 fb30 	bl	345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  34f3f8:	4650      	mov	r0, sl
  34f3fa:	2100      	movs	r1, #0
  34f3fc:	f7f8 fa76 	bl	3478ec <_ZN7Vehicle13LightNodeInfo9StartAnimEb>
  34f400:	5963      	ldr	r3, [r4, r5]
  34f402:	401e      	ands	r6, r3
  34f404:	e779      	b.n	34f2fa <_ZN7Vehicle12HandleLightsEf+0x112>
  34f406:	46c0      	nop			(mov r8, r8)
  34f408:	66666666 	.word	0x66666666
  34f40c:	3fd66666 	.word	0x3fd66666
  34f410:	0032497e 	.word	0x0032497e
  34f414:	000005c4 	.word	0x000005c4
  34f418:	447a0000 	.word	0x447a0000
