/* _ZN6MenuFX7SetMenuEPKcb
 * MenuFX::SetMenu(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53798
 * Address: 0x003b521d  Size: 0x2c8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53798
 * Status: analysis listing
 */

003b521c <_ZN6MenuFX7SetMenuEPKcb>:
  3b521c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b521e:	4657      	mov	r7, sl
  3b5220:	4646      	mov	r6, r8
  3b5222:	b4c0      	push	{r6, r7}
  3b5224:	4fab      	ldr	r7, [pc, #684]	(3b54d4 <_ZN6MenuFX7SetMenuEPKcb+0x2b8>)
  3b5226:	1c05      	adds	r5, r0, #0
  3b5228:	4690      	mov	r8, r2
  3b522a:	447f      	add	r7, pc
  3b522c:	f7fb fdc8 	bl	3b0dc0 <_ZN6MenuFX8GetStateEPKc>
  3b5230:	1e04      	subs	r4, r0, #0
  3b5232:	d073      	beq.n	3b531c <_ZN6MenuFX7SetMenuEPKcb+0x100>
  3b5234:	238c      	movs	r3, #140
  3b5236:	005b      	lsls	r3, r3, #1
  3b5238:	58ee      	ldr	r6, [r5, r3]
  3b523a:	2e00      	cmp	r6, #0
  3b523c:	dd32      	ble.n	3b52a4 <_ZN6MenuFX7SetMenuEPKcb+0x88>
  3b523e:	238a      	movs	r3, #138
  3b5240:	005b      	lsls	r3, r3, #1
  3b5242:	58eb      	ldr	r3, [r5, r3]
  3b5244:	3e01      	subs	r6, #1
  3b5246:	00b6      	lsls	r6, r6, #2
  3b5248:	58f6      	ldr	r6, [r6, r3]
  3b524a:	6833      	ldr	r3, [r6, #0]
  3b524c:	1c30      	adds	r0, r6, #0
  3b524e:	699b      	ldr	r3, [r3, #24]
  3b5250:	4798      	blx	r3
  3b5252:	4641      	mov	r1, r8
  3b5254:	2900      	cmp	r1, #0
  3b5256:	d100      	bne.n	3b525a <_ZN6MenuFX7SetMenuEPKcb+0x3e>
  3b5258:	e126      	b.n	3b54a8 <_ZN6MenuFX7SetMenuEPKcb+0x28c>
  3b525a:	23f8      	movs	r3, #248
  3b525c:	58eb      	ldr	r3, [r5, r3]
  3b525e:	065a      	lsls	r2, r3, #25
  3b5260:	d413      	bmi.n	3b528a <_ZN6MenuFX7SetMenuEPKcb+0x6e>
  3b5262:	2348      	movs	r3, #72
  3b5264:	199b      	adds	r3, r3, r6
  3b5266:	4641      	mov	r1, r8
  3b5268:	469a      	mov	sl, r3
  3b526a:	2900      	cmp	r1, #0
  3b526c:	d000      	beq.n	3b5270 <_ZN6MenuFX7SetMenuEPKcb+0x54>
  3b526e:	e0e7      	b.n	3b5440 <_ZN6MenuFX7SetMenuEPKcb+0x224>
  3b5270:	4650      	mov	r0, sl
  3b5272:	f7c3 fb01 	bl	378878 <_ZNK7gameswf8weak_ptrINS_9characterEE7get_ptrEv>
  3b5276:	4a98      	ldr	r2, [pc, #608]	(3b54d8 <_ZN6MenuFX7SetMenuEPKcb+0x2bc>)
  3b5278:	1c01      	adds	r1, r0, #0
  3b527a:	2300      	movs	r3, #0
  3b527c:	18ba      	adds	r2, r7, r2
  3b527e:	1c28      	adds	r0, r5, #0
  3b5280:	f7fe fa16 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b5284:	2800      	cmp	r0, #0
  3b5286:	d000      	beq.n	3b528a <_ZN6MenuFX7SetMenuEPKcb+0x6e>
  3b5288:	e113      	b.n	3b54b2 <_ZN6MenuFX7SetMenuEPKcb+0x296>
  3b528a:	1c30      	adds	r0, r6, #0
  3b528c:	3050      	adds	r0, #80
  3b528e:	6ea9      	ldr	r1, [r5, #104]
  3b5290:	f7c3 fdb2 	bl	378df8 <_ZN7gameswf8weak_ptrINS_9characterEEaSEPS1_>
  3b5294:	23f8      	movs	r3, #248
  3b5296:	58eb      	ldr	r3, [r5, r3]
  3b5298:	071a      	lsls	r2, r3, #28
  3b529a:	d500      	bpl.n	3b529e <_ZN6MenuFX7SetMenuEPKcb+0x82>
  3b529c:	e0e0      	b.n	3b5460 <_ZN6MenuFX7SetMenuEPKcb+0x244>
  3b529e:	238c      	movs	r3, #140
  3b52a0:	005b      	lsls	r3, r3, #1
  3b52a2:	58ee      	ldr	r6, [r5, r3]
  3b52a4:	4643      	mov	r3, r8
  3b52a6:	2b00      	cmp	r3, #0
  3b52a8:	d100      	bne.n	3b52ac <_ZN6MenuFX7SetMenuEPKcb+0x90>
  3b52aa:	e0a5      	b.n	3b53f8 <_ZN6MenuFX7SetMenuEPKcb+0x1dc>
  3b52ac:	1c72      	adds	r2, r6, #1
  3b52ae:	4690      	mov	r8, r2
  3b52b0:	2a00      	cmp	r2, #0
  3b52b2:	d137      	bne.n	3b5324 <_ZN6MenuFX7SetMenuEPKcb+0x108>
  3b52b4:	238a      	movs	r3, #138
  3b52b6:	005b      	lsls	r3, r3, #1
  3b52b8:	58ea      	ldr	r2, [r5, r3]
  3b52ba:	00b6      	lsls	r6, r6, #2
  3b52bc:	2100      	movs	r1, #0
  3b52be:	5191      	str	r1, [r2, r6]
  3b52c0:	58eb      	ldr	r3, [r5, r3]
  3b52c2:	228c      	movs	r2, #140
  3b52c4:	0052      	lsls	r2, r2, #1
  3b52c6:	4641      	mov	r1, r8
  3b52c8:	50a9      	str	r1, [r5, r2]
  3b52ca:	519c      	str	r4, [r3, r6]
  3b52cc:	6ce3      	ldr	r3, [r4, #76]
  3b52ce:	2b00      	cmp	r3, #0
  3b52d0:	d003      	beq.n	3b52da <_ZN6MenuFX7SetMenuEPKcb+0xbe>
  3b52d2:	6ca0      	ldr	r0, [r4, #72]
  3b52d4:	7902      	ldrb	r2, [r0, #4]
  3b52d6:	2a00      	cmp	r2, #0
  3b52d8:	d05a      	beq.n	3b5390 <_ZN6MenuFX7SetMenuEPKcb+0x174>
  3b52da:	2101      	movs	r1, #1
  3b52dc:	22ab      	movs	r2, #171
  3b52de:	5499      	strb	r1, [r3, r2]
  3b52e0:	23f8      	movs	r3, #248
  3b52e2:	58eb      	ldr	r3, [r5, r3]
  3b52e4:	071a      	lsls	r2, r3, #28
  3b52e6:	d465      	bmi.n	3b53b4 <_ZN6MenuFX7SetMenuEPKcb+0x198>
  3b52e8:	6ce1      	ldr	r1, [r4, #76]
  3b52ea:	2900      	cmp	r1, #0
  3b52ec:	d003      	beq.n	3b52f6 <_ZN6MenuFX7SetMenuEPKcb+0xda>
  3b52ee:	6ca0      	ldr	r0, [r4, #72]
  3b52f0:	7903      	ldrb	r3, [r0, #4]
  3b52f2:	2b00      	cmp	r3, #0
  3b52f4:	d023      	beq.n	3b533e <_ZN6MenuFX7SetMenuEPKcb+0x122>
  3b52f6:	1c28      	adds	r0, r5, #0
  3b52f8:	f7fb fc0c 	bl	3b0b14 <_ZN8RenderFX10SetContextEPN7gameswf9characterE>
  3b52fc:	23f8      	movs	r3, #248
  3b52fe:	58eb      	ldr	r3, [r5, r3]
  3b5300:	0659      	lsls	r1, r3, #25
  3b5302:	d52f      	bpl.n	3b5364 <_ZN6MenuFX7SetMenuEPKcb+0x148>
  3b5304:	07da      	lsls	r2, r3, #31
  3b5306:	d43e      	bmi.n	3b5386 <_ZN6MenuFX7SetMenuEPKcb+0x16a>
  3b5308:	6823      	ldr	r3, [r4, #0]
  3b530a:	1c20      	adds	r0, r4, #0
  3b530c:	68db      	ldr	r3, [r3, #12]
  3b530e:	4798      	blx	r3
  3b5310:	6823      	ldr	r3, [r4, #0]
  3b5312:	1c20      	adds	r0, r4, #0
  3b5314:	695b      	ldr	r3, [r3, #20]
  3b5316:	4798      	blx	r3
  3b5318:	2301      	movs	r3, #1
  3b531a:	65a3      	str	r3, [r4, #88]
  3b531c:	bc0c      	pop	{r2, r3}
  3b531e:	4690      	mov	r8, r2
  3b5320:	469a      	mov	sl, r3
  3b5322:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b5324:	238e      	movs	r3, #142
  3b5326:	005b      	lsls	r3, r3, #1
  3b5328:	58eb      	ldr	r3, [r5, r3]
  3b532a:	4598      	cmp	r8, r3
  3b532c:	ddc2      	ble.n	3b52b4 <_ZN6MenuFX7SetMenuEPKcb+0x98>
  3b532e:	238a      	movs	r3, #138
  3b5330:	005b      	lsls	r3, r3, #1
  3b5332:	1051      	asrs	r1, r2, #1
  3b5334:	18e8      	adds	r0, r5, r3
  3b5336:	4441      	add	r1, r8
  3b5338:	f7fb fc5e 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b533c:	e7ba      	b.n	3b52b4 <_ZN6MenuFX7SetMenuEPKcb+0x98>
  3b533e:	6803      	ldr	r3, [r0, #0]
  3b5340:	3b01      	subs	r3, #1
  3b5342:	6003      	str	r3, [r0, #0]
  3b5344:	2b00      	cmp	r3, #0
  3b5346:	d102      	bne.n	3b534e <_ZN6MenuFX7SetMenuEPKcb+0x132>
  3b5348:	2100      	movs	r1, #0
  3b534a:	f7c2 fa8b 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b534e:	2300      	movs	r3, #0
  3b5350:	64a3      	str	r3, [r4, #72]
  3b5352:	64e3      	str	r3, [r4, #76]
  3b5354:	2100      	movs	r1, #0
  3b5356:	1c28      	adds	r0, r5, #0
  3b5358:	f7fb fbdc 	bl	3b0b14 <_ZN8RenderFX10SetContextEPN7gameswf9characterE>
  3b535c:	23f8      	movs	r3, #248
  3b535e:	58eb      	ldr	r3, [r5, r3]
  3b5360:	0659      	lsls	r1, r3, #25
  3b5362:	d4cf      	bmi.n	3b5304 <_ZN6MenuFX7SetMenuEPKcb+0xe8>
  3b5364:	6ce1      	ldr	r1, [r4, #76]
  3b5366:	2900      	cmp	r1, #0
  3b5368:	d003      	beq.n	3b5372 <_ZN6MenuFX7SetMenuEPKcb+0x156>
  3b536a:	6ca3      	ldr	r3, [r4, #72]
  3b536c:	791e      	ldrb	r6, [r3, #4]
  3b536e:	2e00      	cmp	r6, #0
  3b5370:	d05e      	beq.n	3b5430 <_ZN6MenuFX7SetMenuEPKcb+0x214>
  3b5372:	4a5a      	ldr	r2, [pc, #360]	(3b54dc <_ZN6MenuFX7SetMenuEPKcb+0x2c0>)
  3b5374:	2300      	movs	r3, #0
  3b5376:	1c28      	adds	r0, r5, #0
  3b5378:	18ba      	adds	r2, r7, r2
  3b537a:	f7fe f999 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b537e:	23f8      	movs	r3, #248
  3b5380:	58eb      	ldr	r3, [r5, r3]
  3b5382:	07da      	lsls	r2, r3, #31
  3b5384:	d5c0      	bpl.n	3b5308 <_ZN6MenuFX7SetMenuEPKcb+0xec>
  3b5386:	682b      	ldr	r3, [r5, #0]
  3b5388:	1c28      	adds	r0, r5, #0
  3b538a:	6a5b      	ldr	r3, [r3, #36]
  3b538c:	4798      	blx	r3
  3b538e:	e7bb      	b.n	3b5308 <_ZN6MenuFX7SetMenuEPKcb+0xec>
  3b5390:	6803      	ldr	r3, [r0, #0]
  3b5392:	3b01      	subs	r3, #1
  3b5394:	6003      	str	r3, [r0, #0]
  3b5396:	2b00      	cmp	r3, #0
  3b5398:	d102      	bne.n	3b53a0 <_ZN6MenuFX7SetMenuEPKcb+0x184>
  3b539a:	2100      	movs	r1, #0
  3b539c:	f7c2 fa62 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b53a0:	2300      	movs	r3, #0
  3b53a2:	2101      	movs	r1, #1
  3b53a4:	22ab      	movs	r2, #171
  3b53a6:	64a3      	str	r3, [r4, #72]
  3b53a8:	64e3      	str	r3, [r4, #76]
  3b53aa:	5499      	strb	r1, [r3, r2]
  3b53ac:	23f8      	movs	r3, #248
  3b53ae:	58eb      	ldr	r3, [r5, r3]
  3b53b0:	071a      	lsls	r2, r3, #28
  3b53b2:	d599      	bpl.n	3b52e8 <_ZN6MenuFX7SetMenuEPKcb+0xcc>
  3b53b4:	6ce0      	ldr	r0, [r4, #76]
  3b53b6:	2800      	cmp	r0, #0
  3b53b8:	d003      	beq.n	3b53c2 <_ZN6MenuFX7SetMenuEPKcb+0x1a6>
  3b53ba:	6ca3      	ldr	r3, [r4, #72]
  3b53bc:	791e      	ldrb	r6, [r3, #4]
  3b53be:	2e00      	cmp	r6, #0
  3b53c0:	d02e      	beq.n	3b5420 <_ZN6MenuFX7SetMenuEPKcb+0x204>
  3b53c2:	6803      	ldr	r3, [r0, #0]
  3b53c4:	2102      	movs	r1, #2
  3b53c6:	689b      	ldr	r3, [r3, #8]
  3b53c8:	4798      	blx	r3
  3b53ca:	2800      	cmp	r0, #0
  3b53cc:	d100      	bne.n	3b53d0 <_ZN6MenuFX7SetMenuEPKcb+0x1b4>
  3b53ce:	e78b      	b.n	3b52e8 <_ZN6MenuFX7SetMenuEPKcb+0xcc>
  3b53d0:	6ce2      	ldr	r2, [r4, #76]
  3b53d2:	2300      	movs	r3, #0
  3b53d4:	2a00      	cmp	r2, #0
  3b53d6:	d00b      	beq.n	3b53f0 <_ZN6MenuFX7SetMenuEPKcb+0x1d4>
  3b53d8:	6ca3      	ldr	r3, [r4, #72]
  3b53da:	791e      	ldrb	r6, [r3, #4]
  3b53dc:	1c13      	adds	r3, r2, #0
  3b53de:	2e00      	cmp	r6, #0
  3b53e0:	d106      	bne.n	3b53f0 <_ZN6MenuFX7SetMenuEPKcb+0x1d4>
  3b53e2:	1c20      	adds	r0, r4, #0
  3b53e4:	3048      	adds	r0, #72
  3b53e6:	2100      	movs	r1, #0
  3b53e8:	f7c2 fb7c 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b53ec:	64e6      	str	r6, [r4, #76]
  3b53ee:	2300      	movs	r3, #0
  3b53f0:	2101      	movs	r1, #1
  3b53f2:	22fa      	movs	r2, #250
  3b53f4:	5499      	strb	r1, [r3, r2]
  3b53f6:	e777      	b.n	3b52e8 <_ZN6MenuFX7SetMenuEPKcb+0xcc>
  3b53f8:	3e01      	subs	r6, #1
  3b53fa:	2e00      	cmp	r6, #0
  3b53fc:	d103      	bne.n	3b5406 <_ZN6MenuFX7SetMenuEPKcb+0x1ea>
  3b53fe:	238c      	movs	r3, #140
  3b5400:	005b      	lsls	r3, r3, #1
  3b5402:	50ee      	str	r6, [r5, r3]
  3b5404:	e752      	b.n	3b52ac <_ZN6MenuFX7SetMenuEPKcb+0x90>
  3b5406:	238e      	movs	r3, #142
  3b5408:	005b      	lsls	r3, r3, #1
  3b540a:	58eb      	ldr	r3, [r5, r3]
  3b540c:	429e      	cmp	r6, r3
  3b540e:	ddf6      	ble.n	3b53fe <_ZN6MenuFX7SetMenuEPKcb+0x1e2>
  3b5410:	218a      	movs	r1, #138
  3b5412:	0049      	lsls	r1, r1, #1
  3b5414:	1868      	adds	r0, r5, r1
  3b5416:	1071      	asrs	r1, r6, #1
  3b5418:	1989      	adds	r1, r1, r6
  3b541a:	f7fb fbed 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b541e:	e7ee      	b.n	3b53fe <_ZN6MenuFX7SetMenuEPKcb+0x1e2>
  3b5420:	1c20      	adds	r0, r4, #0
  3b5422:	3048      	adds	r0, #72
  3b5424:	2100      	movs	r1, #0
  3b5426:	f7c2 fb5d 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b542a:	64e6      	str	r6, [r4, #76]
  3b542c:	2000      	movs	r0, #0
  3b542e:	e7c8      	b.n	3b53c2 <_ZN6MenuFX7SetMenuEPKcb+0x1a6>
  3b5430:	1c20      	adds	r0, r4, #0
  3b5432:	2100      	movs	r1, #0
  3b5434:	3048      	adds	r0, #72
  3b5436:	f7c2 fb55 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b543a:	64e6      	str	r6, [r4, #76]
  3b543c:	2100      	movs	r1, #0
  3b543e:	e798      	b.n	3b5372 <_ZN6MenuFX7SetMenuEPKcb+0x156>
  3b5440:	1c18      	adds	r0, r3, #0
  3b5442:	f7c3 fa19 	bl	378878 <_ZNK7gameswf8weak_ptrINS_9characterEE7get_ptrEv>
  3b5446:	4a26      	ldr	r2, [pc, #152]	(3b54e0 <_ZN6MenuFX7SetMenuEPKcb+0x2c4>)
  3b5448:	1c01      	adds	r1, r0, #0
  3b544a:	2300      	movs	r3, #0
  3b544c:	18ba      	adds	r2, r7, r2
  3b544e:	1c28      	adds	r0, r5, #0
  3b5450:	f7fe f92e 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b5454:	2800      	cmp	r0, #0
  3b5456:	d100      	bne.n	3b545a <_ZN6MenuFX7SetMenuEPKcb+0x23e>
  3b5458:	e70a      	b.n	3b5270 <_ZN6MenuFX7SetMenuEPKcb+0x54>
  3b545a:	2304      	movs	r3, #4
  3b545c:	65b3      	str	r3, [r6, #88]
  3b545e:	e714      	b.n	3b528a <_ZN6MenuFX7SetMenuEPKcb+0x6e>
  3b5460:	6ce0      	ldr	r0, [r4, #76]
  3b5462:	2800      	cmp	r0, #0
  3b5464:	d003      	beq.n	3b546e <_ZN6MenuFX7SetMenuEPKcb+0x252>
  3b5466:	6ca3      	ldr	r3, [r4, #72]
  3b5468:	791a      	ldrb	r2, [r3, #4]
  3b546a:	2a00      	cmp	r2, #0
  3b546c:	d024      	beq.n	3b54b8 <_ZN6MenuFX7SetMenuEPKcb+0x29c>
  3b546e:	6803      	ldr	r3, [r0, #0]
  3b5470:	2102      	movs	r1, #2
  3b5472:	689b      	ldr	r3, [r3, #8]
  3b5474:	4798      	blx	r3
  3b5476:	2800      	cmp	r0, #0
  3b5478:	d100      	bne.n	3b547c <_ZN6MenuFX7SetMenuEPKcb+0x260>
  3b547a:	e710      	b.n	3b529e <_ZN6MenuFX7SetMenuEPKcb+0x82>
  3b547c:	6cf2      	ldr	r2, [r6, #76]
  3b547e:	2300      	movs	r3, #0
  3b5480:	2a00      	cmp	r2, #0
  3b5482:	d00d      	beq.n	3b54a0 <_ZN6MenuFX7SetMenuEPKcb+0x284>
  3b5484:	6cb3      	ldr	r3, [r6, #72]
  3b5486:	791b      	ldrb	r3, [r3, #4]
  3b5488:	469a      	mov	sl, r3
  3b548a:	4651      	mov	r1, sl
  3b548c:	1c13      	adds	r3, r2, #0
  3b548e:	2900      	cmp	r1, #0
  3b5490:	d106      	bne.n	3b54a0 <_ZN6MenuFX7SetMenuEPKcb+0x284>
  3b5492:	1c30      	adds	r0, r6, #0
  3b5494:	3048      	adds	r0, #72
  3b5496:	f7c2 fb25 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b549a:	4652      	mov	r2, sl
  3b549c:	64f2      	str	r2, [r6, #76]
  3b549e:	2300      	movs	r3, #0
  3b54a0:	2100      	movs	r1, #0
  3b54a2:	22fa      	movs	r2, #250
  3b54a4:	5499      	strb	r1, [r3, r2]
  3b54a6:	e6fa      	b.n	3b529e <_ZN6MenuFX7SetMenuEPKcb+0x82>
  3b54a8:	6833      	ldr	r3, [r6, #0]
  3b54aa:	1c30      	adds	r0, r6, #0
  3b54ac:	691b      	ldr	r3, [r3, #16]
  3b54ae:	4798      	blx	r3
  3b54b0:	e6d3      	b.n	3b525a <_ZN6MenuFX7SetMenuEPKcb+0x3e>
  3b54b2:	2302      	movs	r3, #2
  3b54b4:	65b3      	str	r3, [r6, #88]
  3b54b6:	e6e8      	b.n	3b528a <_ZN6MenuFX7SetMenuEPKcb+0x6e>
  3b54b8:	681a      	ldr	r2, [r3, #0]
  3b54ba:	3a01      	subs	r2, #1
  3b54bc:	601a      	str	r2, [r3, #0]
  3b54be:	2a00      	cmp	r2, #0
  3b54c0:	d103      	bne.n	3b54ca <_ZN6MenuFX7SetMenuEPKcb+0x2ae>
  3b54c2:	1c18      	adds	r0, r3, #0
  3b54c4:	2100      	movs	r1, #0
  3b54c6:	f7c2 f9cd 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b54ca:	2300      	movs	r3, #0
  3b54cc:	64a3      	str	r3, [r4, #72]
  3b54ce:	64e3      	str	r3, [r4, #76]
  3b54d0:	2000      	movs	r0, #0
  3b54d2:	e7cc      	b.n	3b546e <_ZN6MenuFX7SetMenuEPKcb+0x252>
  3b54d4:	002be95a 	.word	0x002be95a
  3b54d8:	fff50fb4 	.word	0xfff50fb4
  3b54dc:	fff50fbc 	.word	0xfff50fbc
  3b54e0:	fff545d0 	.word	0xfff545d0
