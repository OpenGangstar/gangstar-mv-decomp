/* _ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE
 * ScriptManager::loadScriptFile(char const*, Script::eType)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50322
 * Address: 0x0030a2d9  Size: 0x210
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50322
 * Status: analysis listing
 */

0030a2d8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE>:
  30a2d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  30a2da:	465f      	mov	r7, fp
  30a2dc:	4656      	mov	r6, sl
  30a2de:	464d      	mov	r5, r9
  30a2e0:	4644      	mov	r4, r8
  30a2e2:	b4f0      	push	{r4, r5, r6, r7}
  30a2e4:	4b7b      	ldr	r3, [pc, #492]	(30a4d4 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1fc>)
  30a2e6:	4682      	mov	sl, r0
  30a2e8:	487b      	ldr	r0, [pc, #492]	(30a4d8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x200>)
  30a2ea:	b08f      	sub	sp, #60
  30a2ec:	447b      	add	r3, pc
  30a2ee:	9305      	str	r3, [sp, #20]
  30a2f0:	581b      	ldr	r3, [r3, r0]
  30a2f2:	9006      	str	r0, [sp, #24]
  30a2f4:	9203      	str	r2, [sp, #12]
  30a2f6:	6818      	ldr	r0, [r3, #0]
  30a2f8:	6803      	ldr	r3, [r0, #0]
  30a2fa:	69db      	ldr	r3, [r3, #28]
  30a2fc:	4798      	blx	r3
  30a2fe:	2300      	movs	r3, #0
  30a300:	2800      	cmp	r0, #0
  30a302:	d100      	bne.n	30a306 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x2e>
  30a304:	e0dc      	b.n	30a4c0 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1e8>
  30a306:	9903      	ldr	r1, [sp, #12]
  30a308:	900d      	str	r0, [sp, #52]
  30a30a:	31bc      	adds	r1, #188
  30a30c:	008c      	lsls	r4, r1, #2
  30a30e:	4454      	add	r4, sl
  30a310:	9104      	str	r1, [sp, #16]
  30a312:	1c21      	adds	r1, r4, #0
  30a314:	f7be fea4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30a318:	2301      	movs	r3, #1
  30a31a:	aa0b      	add	r2, sp, #44
  30a31c:	930b      	str	r3, [sp, #44]
  30a31e:	7813      	ldrb	r3, [r2, #0]
  30a320:	4690      	mov	r8, r2
  30a322:	2b00      	cmp	r3, #0
  30a324:	d10e      	bne.n	30a344 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x6c>
  30a326:	1ce3      	adds	r3, r4, #3
  30a328:	7819      	ldrb	r1, [r3, #0]
  30a32a:	7822      	ldrb	r2, [r4, #0]
  30a32c:	404a      	eors	r2, r1
  30a32e:	7022      	strb	r2, [r4, #0]
  30a330:	7819      	ldrb	r1, [r3, #0]
  30a332:	404a      	eors	r2, r1
  30a334:	701a      	strb	r2, [r3, #0]
  30a336:	7821      	ldrb	r1, [r4, #0]
  30a338:	3b01      	subs	r3, #1
  30a33a:	404a      	eors	r2, r1
  30a33c:	7022      	strb	r2, [r4, #0]
  30a33e:	3401      	adds	r4, #1
  30a340:	429c      	cmp	r4, r3
  30a342:	d3f1      	bcc.n	30a328 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x50>
  30a344:	9b04      	ldr	r3, [sp, #16]
  30a346:	4651      	mov	r1, sl
  30a348:	009c      	lsls	r4, r3, #2
  30a34a:	5860      	ldr	r0, [r4, r1]
  30a34c:	2800      	cmp	r0, #0
  30a34e:	dc00      	bgt.n	30a352 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x7a>
  30a350:	e0a3      	b.n	30a49a <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1c2>
  30a352:	9a05      	ldr	r2, [sp, #20]
  30a354:	4d61      	ldr	r5, [pc, #388]	(30a4dc <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x204>)
  30a356:	2302      	movs	r3, #2
  30a358:	0080      	lsls	r0, r0, #2
  30a35a:	1955      	adds	r5, r2, r5
  30a35c:	1c29      	adds	r1, r5, #0
  30a35e:	4a60      	ldr	r2, [pc, #384]	(30a4e0 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x208>)
  30a360:	f777 f8de 	bl	281520 <_Z11CustomAllocjPKcii>
  30a364:	9b03      	ldr	r3, [sp, #12]
  30a366:	4651      	mov	r1, sl
  30a368:	5862      	ldr	r2, [r4, r1]
  30a36a:	33ba      	adds	r3, #186
  30a36c:	009b      	lsls	r3, r3, #2
  30a36e:	5058      	str	r0, [r3, r1]
  30a370:	0092      	lsls	r2, r2, #2
  30a372:	2100      	movs	r1, #0
  30a374:	f774 eaf0 	blx	27e958 <_stack+0x1fe958>
  30a378:	4652      	mov	r2, sl
  30a37a:	58a3      	ldr	r3, [r4, r2]
  30a37c:	2b00      	cmp	r3, #0
  30a37e:	dc00      	bgt.n	30a382 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0xaa>
  30a380:	e08b      	b.n	30a49a <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1c2>
  30a382:	2300      	movs	r3, #0
  30a384:	2101      	movs	r1, #1
  30a386:	9302      	str	r3, [sp, #8]
  30a388:	4668      	mov	r0, sp
  30a38a:	466a      	mov	r2, sp
  30a38c:	466b      	mov	r3, sp
  30a38e:	3030      	adds	r0, #48
  30a390:	468b      	mov	fp, r1
  30a392:	3233      	adds	r2, #51
  30a394:	332f      	adds	r3, #47
  30a396:	4249      	negs	r1, r1
  30a398:	9008      	str	r0, [sp, #32]
  30a39a:	9209      	str	r2, [sp, #36]
  30a39c:	9507      	str	r5, [sp, #28]
  30a39e:	9301      	str	r3, [sp, #4]
  30a3a0:	9100      	str	r1, [sp, #0]
  30a3a2:	980d      	ldr	r0, [sp, #52]
  30a3a4:	9908      	ldr	r1, [sp, #32]
  30a3a6:	f7be fe5b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30a3aa:	465a      	mov	r2, fp
  30a3ac:	920b      	str	r2, [sp, #44]
  30a3ae:	4640      	mov	r0, r8
  30a3b0:	7803      	ldrb	r3, [r0, #0]
  30a3b2:	2b00      	cmp	r3, #0
  30a3b4:	d10f      	bne.n	30a3d6 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0xfe>
  30a3b6:	9b08      	ldr	r3, [sp, #32]
  30a3b8:	9a09      	ldr	r2, [sp, #36]
  30a3ba:	7810      	ldrb	r0, [r2, #0]
  30a3bc:	7819      	ldrb	r1, [r3, #0]
  30a3be:	4041      	eors	r1, r0
  30a3c0:	7019      	strb	r1, [r3, #0]
  30a3c2:	7810      	ldrb	r0, [r2, #0]
  30a3c4:	4041      	eors	r1, r0
  30a3c6:	7011      	strb	r1, [r2, #0]
  30a3c8:	7818      	ldrb	r0, [r3, #0]
  30a3ca:	3a01      	subs	r2, #1
  30a3cc:	4041      	eors	r1, r0
  30a3ce:	7019      	strb	r1, [r3, #0]
  30a3d0:	3301      	adds	r3, #1
  30a3d2:	4293      	cmp	r3, r2
  30a3d4:	d3f1      	bcc.n	30a3ba <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0xe2>
  30a3d6:	2301      	movs	r3, #1
  30a3d8:	9907      	ldr	r1, [sp, #28]
  30a3da:	4a42      	ldr	r2, [pc, #264]	(30a4e4 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x20c>)
  30a3dc:	2028      	movs	r0, #40
  30a3de:	f777 f89f 	bl	281520 <_Z11CustomAllocjPKcii>
  30a3e2:	990c      	ldr	r1, [sp, #48]
  30a3e4:	9a03      	ldr	r2, [sp, #12]
  30a3e6:	1c07      	adds	r7, r0, #0
  30a3e8:	f7dd fe7c 	bl	2e80e4 <_ZN6ScriptC1EiNS_5eTypeE>
  30a3ec:	9b0c      	ldr	r3, [sp, #48]
  30a3ee:	2b00      	cmp	r3, #0
  30a3f0:	dd42      	ble.n	30a478 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1a0>
  30a3f2:	a80a      	add	r0, sp, #40
  30a3f4:	4681      	mov	r9, r0
  30a3f6:	2400      	movs	r4, #0
  30a3f8:	980d      	ldr	r0, [sp, #52]
  30a3fa:	6803      	ldr	r3, [r0, #0]
  30a3fc:	6a1b      	ldr	r3, [r3, #32]
  30a3fe:	4798      	blx	r3
  30a400:	1c0e      	adds	r6, r1, #0
  30a402:	9900      	ldr	r1, [sp, #0]
  30a404:	1c05      	adds	r5, r0, #0
  30a406:	980d      	ldr	r0, [sp, #52]
  30a408:	910b      	str	r1, [sp, #44]
  30a40a:	4641      	mov	r1, r8
  30a40c:	f7be fe28 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30a410:	465a      	mov	r2, fp
  30a412:	920a      	str	r2, [sp, #40]
  30a414:	4648      	mov	r0, r9
  30a416:	7803      	ldrb	r3, [r0, #0]
  30a418:	2b00      	cmp	r3, #0
  30a41a:	d10f      	bne.n	30a43c <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x164>
  30a41c:	9a01      	ldr	r2, [sp, #4]
  30a41e:	4643      	mov	r3, r8
  30a420:	7810      	ldrb	r0, [r2, #0]
  30a422:	7819      	ldrb	r1, [r3, #0]
  30a424:	4041      	eors	r1, r0
  30a426:	7019      	strb	r1, [r3, #0]
  30a428:	7810      	ldrb	r0, [r2, #0]
  30a42a:	4041      	eors	r1, r0
  30a42c:	7011      	strb	r1, [r2, #0]
  30a42e:	7818      	ldrb	r0, [r3, #0]
  30a430:	3a01      	subs	r2, #1
  30a432:	4041      	eors	r1, r0
  30a434:	7019      	strb	r1, [r3, #0]
  30a436:	3301      	adds	r3, #1
  30a438:	4293      	cmp	r3, r2
  30a43a:	d3f1      	bcc.n	30a420 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x148>
  30a43c:	980d      	ldr	r0, [sp, #52]
  30a43e:	1c2a      	adds	r2, r5, #0
  30a440:	6803      	ldr	r3, [r0, #0]
  30a442:	69d9      	ldr	r1, [r3, #28]
  30a444:	1c33      	adds	r3, r6, #0
  30a446:	4788      	blx	r1
  30a448:	9b0b      	ldr	r3, [sp, #44]
  30a44a:	2ba7      	cmp	r3, #167
  30a44c:	d840      	bhi.n	30a4d0 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1f8>
  30a44e:	3312      	adds	r3, #18
  30a450:	009b      	lsls	r3, r3, #2
  30a452:	4651      	mov	r1, sl
  30a454:	585b      	ldr	r3, [r3, r1]
  30a456:	2b00      	cmp	r3, #0
  30a458:	d03a      	beq.n	30a4d0 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1f8>
  30a45a:	1c38      	adds	r0, r7, #0
  30a45c:	4798      	blx	r3
  30a45e:	6803      	ldr	r3, [r0, #0]
  30a460:	1c05      	adds	r5, r0, #0
  30a462:	990d      	ldr	r1, [sp, #52]
  30a464:	6a1b      	ldr	r3, [r3, #32]
  30a466:	4798      	blx	r3
  30a468:	1c38      	adds	r0, r7, #0
  30a46a:	1c29      	adds	r1, r5, #0
  30a46c:	f7dd fafe 	bl	2e7a6c <_ZN6Script10addCommandEP14IScriptCommand>
  30a470:	9b0c      	ldr	r3, [sp, #48]
  30a472:	3401      	adds	r4, #1
  30a474:	42a3      	cmp	r3, r4
  30a476:	dcbf      	bgt.n	30a3f8 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x120>
  30a478:	2401      	movs	r4, #1
  30a47a:	1c39      	adds	r1, r7, #0
  30a47c:	9a03      	ldr	r2, [sp, #12]
  30a47e:	4650      	mov	r0, sl
  30a480:	f7fc fc3a 	bl	306cf8 <_ZN13ScriptManager9addScriptEP6ScriptNS0_5eTypeE>
  30a484:	9a02      	ldr	r2, [sp, #8]
  30a486:	9804      	ldr	r0, [sp, #16]
  30a488:	4651      	mov	r1, sl
  30a48a:	3201      	adds	r2, #1
  30a48c:	9202      	str	r2, [sp, #8]
  30a48e:	0083      	lsls	r3, r0, #2
  30a490:	585b      	ldr	r3, [r3, r1]
  30a492:	4293      	cmp	r3, r2
  30a494:	dd01      	ble.n	30a49a <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1c2>
  30a496:	2c00      	cmp	r4, #0
  30a498:	d183      	bne.n	30a3a2 <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0xca>
  30a49a:	9905      	ldr	r1, [sp, #20]
  30a49c:	9a06      	ldr	r2, [sp, #24]
  30a49e:	588b      	ldr	r3, [r1, r2]
  30a4a0:	a90d      	add	r1, sp, #52
  30a4a2:	6818      	ldr	r0, [r3, #0]
  30a4a4:	6803      	ldr	r3, [r0, #0]
  30a4a6:	695b      	ldr	r3, [r3, #20]
  30a4a8:	4798      	blx	r3
  30a4aa:	9b04      	ldr	r3, [sp, #16]
  30a4ac:	4650      	mov	r0, sl
  30a4ae:	009a      	lsls	r2, r3, #2
  30a4b0:	9b03      	ldr	r3, [sp, #12]
  30a4b2:	5812      	ldr	r2, [r2, r0]
  30a4b4:	33be      	adds	r3, #190
  30a4b6:	009b      	lsls	r3, r3, #2
  30a4b8:	581b      	ldr	r3, [r3, r0]
  30a4ba:	1ad3      	subs	r3, r2, r3
  30a4bc:	425a      	negs	r2, r3
  30a4be:	4153      	adcs	r3, r2
  30a4c0:	b00f      	add	sp, #60
  30a4c2:	1c18      	adds	r0, r3, #0
  30a4c4:	bc3c      	pop	{r2, r3, r4, r5}
  30a4c6:	4690      	mov	r8, r2
  30a4c8:	4699      	mov	r9, r3
  30a4ca:	46a2      	mov	sl, r4
  30a4cc:	46ab      	mov	fp, r5
  30a4ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30a4d0:	2400      	movs	r4, #0
  30a4d2:	e7d2      	b.n	30a47a <_ZN13ScriptManager14loadScriptFileEPKcN6Script5eTypeE+0x1a2>
  30a4d4:	00369898 	.word	0x00369898
  30a4d8:	00000aac 	.word	0x00000aac
  30a4dc:	fff48de8 	.word	0xfff48de8
  30a4e0:	000001cf 	.word	0x000001cf
  30a4e4:	000001d9 	.word	0x000001d9
