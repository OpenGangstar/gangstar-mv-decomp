/* _ZN13ScriptManagerC1Ev
 * ScriptManager::ScriptManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60353
 * Address: 0x0030826d  Size: 0xb1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60353
 * Status: analysis listing
 */

0030826c <_ZN13ScriptManagerC1Ev>:
  30826c:	b570      	push	{r4, r5, r6, lr}
  30826e:	4de0      	ldr	r5, [pc, #896]	(3085f0 <_ZN13ScriptManagerC1Ev+0x384>)
  308270:	4be0      	ldr	r3, [pc, #896]	(3085f4 <_ZN13ScriptManagerC1Ev+0x388>)
  308272:	2230      	movs	r2, #48
  308274:	447d      	add	r5, pc
  308276:	58eb      	ldr	r3, [r5, r3]
  308278:	2101      	movs	r1, #1
  30827a:	6381      	str	r1, [r0, #56]
  30827c:	3308      	adds	r3, #8
  30827e:	6003      	str	r3, [r0, #0]
  308280:	2301      	movs	r3, #1
  308282:	425b      	negs	r3, r3
  308284:	6043      	str	r3, [r0, #4]
  308286:	2300      	movs	r3, #0
  308288:	5483      	strb	r3, [r0, r2]
  30828a:	2231      	movs	r2, #49
  30828c:	5483      	strb	r3, [r0, r2]
  30828e:	2232      	movs	r2, #50
  308290:	5481      	strb	r1, [r0, r2]
  308292:	22c0      	movs	r2, #192
  308294:	0092      	lsls	r2, r2, #2
  308296:	5083      	str	r3, [r0, r2]
  308298:	22c1      	movs	r2, #193
  30829a:	0092      	lsls	r2, r2, #2
  30829c:	5083      	str	r3, [r0, r2]
  30829e:	22c2      	movs	r2, #194
  3082a0:	0092      	lsls	r2, r2, #2
  3082a2:	5083      	str	r3, [r0, r2]
  3082a4:	22c3      	movs	r2, #195
  3082a6:	0092      	lsls	r2, r2, #2
  3082a8:	5083      	str	r3, [r0, r2]
  3082aa:	22c4      	movs	r2, #196
  3082ac:	0092      	lsls	r2, r2, #2
  3082ae:	5083      	str	r3, [r0, r2]
  3082b0:	22c5      	movs	r2, #197
  3082b2:	0092      	lsls	r2, r2, #2
  3082b4:	5083      	str	r3, [r0, r2]
  3082b6:	22c6      	movs	r2, #198
  3082b8:	0092      	lsls	r2, r2, #2
  3082ba:	5083      	str	r3, [r0, r2]
  3082bc:	22c7      	movs	r2, #199
  3082be:	0092      	lsls	r2, r2, #2
  3082c0:	5481      	strb	r1, [r0, r2]
  3082c2:	22c8      	movs	r2, #200
  3082c4:	0092      	lsls	r2, r2, #2
  3082c6:	5083      	str	r3, [r0, r2]
  3082c8:	22c9      	movs	r2, #201
  3082ca:	0092      	lsls	r2, r2, #2
  3082cc:	5083      	str	r3, [r0, r2]
  3082ce:	6083      	str	r3, [r0, #8]
  3082d0:	60c3      	str	r3, [r0, #12]
  3082d2:	6103      	str	r3, [r0, #16]
  3082d4:	63c3      	str	r3, [r0, #60]
  3082d6:	6443      	str	r3, [r0, #68]
  3082d8:	23cc      	movs	r3, #204
  3082da:	009b      	lsls	r3, r3, #2
  3082dc:	18c1      	adds	r1, r0, r3
  3082de:	1c04      	adds	r4, r0, #0
  3082e0:	2300      	movs	r3, #0
  3082e2:	2200      	movs	r2, #0
  3082e4:	50ca      	str	r2, [r1, r3]
  3082e6:	3310      	adds	r3, #16
  3082e8:	2b80      	cmp	r3, #128
  3082ea:	d1fb      	bne.n	3082e4 <_ZN13ScriptManagerC1Ev+0x78>
  3082ec:	23ec      	movs	r3, #236
  3082ee:	009b      	lsls	r3, r3, #2
  3082f0:	2108      	movs	r1, #8
  3082f2:	50e1      	str	r1, [r4, r3]
  3082f4:	23ed      	movs	r3, #237
  3082f6:	009b      	lsls	r3, r3, #2
  3082f8:	50e2      	str	r2, [r4, r3]
  3082fa:	21ba      	movs	r1, #186
  3082fc:	23ee      	movs	r3, #238
  3082fe:	009b      	lsls	r3, r3, #2
  308300:	0089      	lsls	r1, r1, #2
  308302:	54e2      	strb	r2, [r4, r3]
  308304:	1863      	adds	r3, r4, r1
  308306:	3108      	adds	r1, #8
  308308:	601a      	str	r2, [r3, #0]
  30830a:	605a      	str	r2, [r3, #4]
  30830c:	1863      	adds	r3, r4, r1
  30830e:	3108      	adds	r1, #8
  308310:	601a      	str	r2, [r3, #0]
  308312:	605a      	str	r2, [r3, #4]
  308314:	1863      	adds	r3, r4, r1
  308316:	601a      	str	r2, [r3, #0]
  308318:	605a      	str	r2, [r3, #4]
  30831a:	1c20      	adds	r0, r4, #0
  30831c:	22a8      	movs	r2, #168
  30831e:	2100      	movs	r1, #0
  308320:	0092      	lsls	r2, r2, #2
  308322:	3048      	adds	r0, #72
  308324:	f776 eb18 	blx	27e958 <_stack+0x1fe958>
  308328:	23ef      	movs	r3, #239
  30832a:	009b      	lsls	r3, r3, #2
  30832c:	18e0      	adds	r0, r4, r3
  30832e:	2100      	movs	r1, #0
  308330:	2248      	movs	r2, #72
  308332:	f776 eb12 	blx	27e958 <_stack+0x1fe958>
  308336:	4bb0      	ldr	r3, [pc, #704]	(3085f8 <_ZN13ScriptManagerC1Ev+0x38c>)
  308338:	2101      	movs	r1, #1
  30833a:	1c20      	adds	r0, r4, #0
  30833c:	58ea      	ldr	r2, [r5, r3]
  30833e:	f7fe fc9d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308342:	4bae      	ldr	r3, [pc, #696]	(3085fc <_ZN13ScriptManagerC1Ev+0x390>)
  308344:	2107      	movs	r1, #7
  308346:	1c20      	adds	r0, r4, #0
  308348:	58ea      	ldr	r2, [r5, r3]
  30834a:	f7fe fc97 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30834e:	4bac      	ldr	r3, [pc, #688]	(308600 <_ZN13ScriptManagerC1Ev+0x394>)
  308350:	2100      	movs	r1, #0
  308352:	1c20      	adds	r0, r4, #0
  308354:	58ea      	ldr	r2, [r5, r3]
  308356:	f7fe fc91 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30835a:	4baa      	ldr	r3, [pc, #680]	(308604 <_ZN13ScriptManagerC1Ev+0x398>)
  30835c:	2108      	movs	r1, #8
  30835e:	1c20      	adds	r0, r4, #0
  308360:	58ea      	ldr	r2, [r5, r3]
  308362:	f7fe fc8b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308366:	4ba8      	ldr	r3, [pc, #672]	(308608 <_ZN13ScriptManagerC1Ev+0x39c>)
  308368:	2102      	movs	r1, #2
  30836a:	1c20      	adds	r0, r4, #0
  30836c:	58ea      	ldr	r2, [r5, r3]
  30836e:	f7fe fc85 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308372:	4ba6      	ldr	r3, [pc, #664]	(30860c <_ZN13ScriptManagerC1Ev+0x3a0>)
  308374:	2103      	movs	r1, #3
  308376:	1c20      	adds	r0, r4, #0
  308378:	58ea      	ldr	r2, [r5, r3]
  30837a:	f7fe fc7f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30837e:	4ba4      	ldr	r3, [pc, #656]	(308610 <_ZN13ScriptManagerC1Ev+0x3a4>)
  308380:	2104      	movs	r1, #4
  308382:	1c20      	adds	r0, r4, #0
  308384:	58ea      	ldr	r2, [r5, r3]
  308386:	f7fe fc79 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30838a:	4ba2      	ldr	r3, [pc, #648]	(308614 <_ZN13ScriptManagerC1Ev+0x3a8>)
  30838c:	2105      	movs	r1, #5
  30838e:	1c20      	adds	r0, r4, #0
  308390:	58ea      	ldr	r2, [r5, r3]
  308392:	f7fe fc73 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308396:	4ba0      	ldr	r3, [pc, #640]	(308618 <_ZN13ScriptManagerC1Ev+0x3ac>)
  308398:	2106      	movs	r1, #6
  30839a:	1c20      	adds	r0, r4, #0
  30839c:	58ea      	ldr	r2, [r5, r3]
  30839e:	f7fe fc6d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3083a2:	4b9e      	ldr	r3, [pc, #632]	(30861c <_ZN13ScriptManagerC1Ev+0x3b0>)
  3083a4:	210f      	movs	r1, #15
  3083a6:	1c20      	adds	r0, r4, #0
  3083a8:	58ea      	ldr	r2, [r5, r3]
  3083aa:	f7fe fc67 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3083ae:	4b9c      	ldr	r3, [pc, #624]	(308620 <_ZN13ScriptManagerC1Ev+0x3b4>)
  3083b0:	2110      	movs	r1, #16
  3083b2:	1c20      	adds	r0, r4, #0
  3083b4:	58ea      	ldr	r2, [r5, r3]
  3083b6:	f7fe fc61 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3083ba:	4b9a      	ldr	r3, [pc, #616]	(308624 <_ZN13ScriptManagerC1Ev+0x3b8>)
  3083bc:	2111      	movs	r1, #17
  3083be:	1c20      	adds	r0, r4, #0
  3083c0:	58ea      	ldr	r2, [r5, r3]
  3083c2:	f7fe fc5b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3083c6:	4b98      	ldr	r3, [pc, #608]	(308628 <_ZN13ScriptManagerC1Ev+0x3bc>)
  3083c8:	2112      	movs	r1, #18
  3083ca:	1c20      	adds	r0, r4, #0
  3083cc:	58ea      	ldr	r2, [r5, r3]
  3083ce:	f7fe fc55 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3083d2:	4b96      	ldr	r3, [pc, #600]	(30862c <_ZN13ScriptManagerC1Ev+0x3c0>)
  3083d4:	210a      	movs	r1, #10
  3083d6:	1c20      	adds	r0, r4, #0
  3083d8:	58ea      	ldr	r2, [r5, r3]
  3083da:	f7fe fc4f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3083de:	4b94      	ldr	r3, [pc, #592]	(308630 <_ZN13ScriptManagerC1Ev+0x3c4>)
  3083e0:	210b      	movs	r1, #11
  3083e2:	1c20      	adds	r0, r4, #0
  3083e4:	58ea      	ldr	r2, [r5, r3]
  3083e6:	f7fe fc49 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3083ea:	4b92      	ldr	r3, [pc, #584]	(308634 <_ZN13ScriptManagerC1Ev+0x3c8>)
  3083ec:	210c      	movs	r1, #12
  3083ee:	1c20      	adds	r0, r4, #0
  3083f0:	58ea      	ldr	r2, [r5, r3]
  3083f2:	f7fe fc43 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3083f6:	4b90      	ldr	r3, [pc, #576]	(308638 <_ZN13ScriptManagerC1Ev+0x3cc>)
  3083f8:	210d      	movs	r1, #13
  3083fa:	1c20      	adds	r0, r4, #0
  3083fc:	58ea      	ldr	r2, [r5, r3]
  3083fe:	f7fe fc3d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308402:	4b8e      	ldr	r3, [pc, #568]	(30863c <_ZN13ScriptManagerC1Ev+0x3d0>)
  308404:	2113      	movs	r1, #19
  308406:	1c20      	adds	r0, r4, #0
  308408:	58ea      	ldr	r2, [r5, r3]
  30840a:	f7fe fc37 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30840e:	4b8c      	ldr	r3, [pc, #560]	(308640 <_ZN13ScriptManagerC1Ev+0x3d4>)
  308410:	2114      	movs	r1, #20
  308412:	1c20      	adds	r0, r4, #0
  308414:	58ea      	ldr	r2, [r5, r3]
  308416:	f7fe fc31 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30841a:	4b8a      	ldr	r3, [pc, #552]	(308644 <_ZN13ScriptManagerC1Ev+0x3d8>)
  30841c:	2115      	movs	r1, #21
  30841e:	1c20      	adds	r0, r4, #0
  308420:	58ea      	ldr	r2, [r5, r3]
  308422:	f7fe fc2b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308426:	4b88      	ldr	r3, [pc, #544]	(308648 <_ZN13ScriptManagerC1Ev+0x3dc>)
  308428:	2116      	movs	r1, #22
  30842a:	1c20      	adds	r0, r4, #0
  30842c:	58ea      	ldr	r2, [r5, r3]
  30842e:	f7fe fc25 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308432:	4b86      	ldr	r3, [pc, #536]	(30864c <_ZN13ScriptManagerC1Ev+0x3e0>)
  308434:	2117      	movs	r1, #23
  308436:	1c20      	adds	r0, r4, #0
  308438:	58ea      	ldr	r2, [r5, r3]
  30843a:	f7fe fc1f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30843e:	4b84      	ldr	r3, [pc, #528]	(308650 <_ZN13ScriptManagerC1Ev+0x3e4>)
  308440:	2118      	movs	r1, #24
  308442:	1c20      	adds	r0, r4, #0
  308444:	58ea      	ldr	r2, [r5, r3]
  308446:	f7fe fc19 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30844a:	4b82      	ldr	r3, [pc, #520]	(308654 <_ZN13ScriptManagerC1Ev+0x3e8>)
  30844c:	2119      	movs	r1, #25
  30844e:	1c20      	adds	r0, r4, #0
  308450:	58ea      	ldr	r2, [r5, r3]
  308452:	f7fe fc13 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308456:	4b80      	ldr	r3, [pc, #512]	(308658 <_ZN13ScriptManagerC1Ev+0x3ec>)
  308458:	211a      	movs	r1, #26
  30845a:	1c20      	adds	r0, r4, #0
  30845c:	58ea      	ldr	r2, [r5, r3]
  30845e:	f7fe fc0d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308462:	4b7e      	ldr	r3, [pc, #504]	(30865c <_ZN13ScriptManagerC1Ev+0x3f0>)
  308464:	211b      	movs	r1, #27
  308466:	1c20      	adds	r0, r4, #0
  308468:	58ea      	ldr	r2, [r5, r3]
  30846a:	f7fe fc07 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30846e:	4b7c      	ldr	r3, [pc, #496]	(308660 <_ZN13ScriptManagerC1Ev+0x3f4>)
  308470:	211c      	movs	r1, #28
  308472:	1c20      	adds	r0, r4, #0
  308474:	58ea      	ldr	r2, [r5, r3]
  308476:	f7fe fc01 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30847a:	4b7a      	ldr	r3, [pc, #488]	(308664 <_ZN13ScriptManagerC1Ev+0x3f8>)
  30847c:	211d      	movs	r1, #29
  30847e:	1c20      	adds	r0, r4, #0
  308480:	58ea      	ldr	r2, [r5, r3]
  308482:	f7fe fbfb 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308486:	4b78      	ldr	r3, [pc, #480]	(308668 <_ZN13ScriptManagerC1Ev+0x3fc>)
  308488:	211e      	movs	r1, #30
  30848a:	1c20      	adds	r0, r4, #0
  30848c:	58ea      	ldr	r2, [r5, r3]
  30848e:	f7fe fbf5 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308492:	4b76      	ldr	r3, [pc, #472]	(30866c <_ZN13ScriptManagerC1Ev+0x400>)
  308494:	211f      	movs	r1, #31
  308496:	1c20      	adds	r0, r4, #0
  308498:	58ea      	ldr	r2, [r5, r3]
  30849a:	f7fe fbef 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30849e:	4b74      	ldr	r3, [pc, #464]	(308670 <_ZN13ScriptManagerC1Ev+0x404>)
  3084a0:	2120      	movs	r1, #32
  3084a2:	1c20      	adds	r0, r4, #0
  3084a4:	58ea      	ldr	r2, [r5, r3]
  3084a6:	f7fe fbe9 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3084aa:	4b72      	ldr	r3, [pc, #456]	(308674 <_ZN13ScriptManagerC1Ev+0x408>)
  3084ac:	2121      	movs	r1, #33
  3084ae:	1c20      	adds	r0, r4, #0
  3084b0:	58ea      	ldr	r2, [r5, r3]
  3084b2:	f7fe fbe3 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3084b6:	4b70      	ldr	r3, [pc, #448]	(308678 <_ZN13ScriptManagerC1Ev+0x40c>)
  3084b8:	2122      	movs	r1, #34
  3084ba:	1c20      	adds	r0, r4, #0
  3084bc:	58ea      	ldr	r2, [r5, r3]
  3084be:	f7fe fbdd 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3084c2:	4b6e      	ldr	r3, [pc, #440]	(30867c <_ZN13ScriptManagerC1Ev+0x410>)
  3084c4:	2123      	movs	r1, #35
  3084c6:	1c20      	adds	r0, r4, #0
  3084c8:	58ea      	ldr	r2, [r5, r3]
  3084ca:	f7fe fbd7 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3084ce:	4b6c      	ldr	r3, [pc, #432]	(308680 <_ZN13ScriptManagerC1Ev+0x414>)
  3084d0:	2109      	movs	r1, #9
  3084d2:	1c20      	adds	r0, r4, #0
  3084d4:	58ea      	ldr	r2, [r5, r3]
  3084d6:	f7fe fbd1 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3084da:	4b6a      	ldr	r3, [pc, #424]	(308684 <_ZN13ScriptManagerC1Ev+0x418>)
  3084dc:	2129      	movs	r1, #41
  3084de:	1c20      	adds	r0, r4, #0
  3084e0:	58ea      	ldr	r2, [r5, r3]
  3084e2:	f7fe fbcb 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3084e6:	4b68      	ldr	r3, [pc, #416]	(308688 <_ZN13ScriptManagerC1Ev+0x41c>)
  3084e8:	2124      	movs	r1, #36
  3084ea:	1c20      	adds	r0, r4, #0
  3084ec:	58ea      	ldr	r2, [r5, r3]
  3084ee:	f7fe fbc5 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3084f2:	4b66      	ldr	r3, [pc, #408]	(30868c <_ZN13ScriptManagerC1Ev+0x420>)
  3084f4:	2125      	movs	r1, #37
  3084f6:	1c20      	adds	r0, r4, #0
  3084f8:	58ea      	ldr	r2, [r5, r3]
  3084fa:	f7fe fbbf 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3084fe:	4b64      	ldr	r3, [pc, #400]	(308690 <_ZN13ScriptManagerC1Ev+0x424>)
  308500:	2126      	movs	r1, #38
  308502:	1c20      	adds	r0, r4, #0
  308504:	58ea      	ldr	r2, [r5, r3]
  308506:	f7fe fbb9 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30850a:	4b62      	ldr	r3, [pc, #392]	(308694 <_ZN13ScriptManagerC1Ev+0x428>)
  30850c:	2127      	movs	r1, #39
  30850e:	1c20      	adds	r0, r4, #0
  308510:	58ea      	ldr	r2, [r5, r3]
  308512:	f7fe fbb3 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308516:	4b60      	ldr	r3, [pc, #384]	(308698 <_ZN13ScriptManagerC1Ev+0x42c>)
  308518:	2128      	movs	r1, #40
  30851a:	1c20      	adds	r0, r4, #0
  30851c:	58ea      	ldr	r2, [r5, r3]
  30851e:	f7fe fbad 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308522:	4b5e      	ldr	r3, [pc, #376]	(30869c <_ZN13ScriptManagerC1Ev+0x430>)
  308524:	212a      	movs	r1, #42
  308526:	1c20      	adds	r0, r4, #0
  308528:	58ea      	ldr	r2, [r5, r3]
  30852a:	f7fe fba7 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30852e:	4b5c      	ldr	r3, [pc, #368]	(3086a0 <_ZN13ScriptManagerC1Ev+0x434>)
  308530:	212b      	movs	r1, #43
  308532:	1c20      	adds	r0, r4, #0
  308534:	58ea      	ldr	r2, [r5, r3]
  308536:	f7fe fba1 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30853a:	4b5a      	ldr	r3, [pc, #360]	(3086a4 <_ZN13ScriptManagerC1Ev+0x438>)
  30853c:	212c      	movs	r1, #44
  30853e:	1c20      	adds	r0, r4, #0
  308540:	58ea      	ldr	r2, [r5, r3]
  308542:	f7fe fb9b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308546:	4b58      	ldr	r3, [pc, #352]	(3086a8 <_ZN13ScriptManagerC1Ev+0x43c>)
  308548:	212d      	movs	r1, #45
  30854a:	1c20      	adds	r0, r4, #0
  30854c:	58ea      	ldr	r2, [r5, r3]
  30854e:	f7fe fb95 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308552:	4b56      	ldr	r3, [pc, #344]	(3086ac <_ZN13ScriptManagerC1Ev+0x440>)
  308554:	212e      	movs	r1, #46
  308556:	1c20      	adds	r0, r4, #0
  308558:	58ea      	ldr	r2, [r5, r3]
  30855a:	f7fe fb8f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30855e:	4b54      	ldr	r3, [pc, #336]	(3086b0 <_ZN13ScriptManagerC1Ev+0x444>)
  308560:	213f      	movs	r1, #63
  308562:	1c20      	adds	r0, r4, #0
  308564:	58ea      	ldr	r2, [r5, r3]
  308566:	f7fe fb89 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30856a:	4b52      	ldr	r3, [pc, #328]	(3086b4 <_ZN13ScriptManagerC1Ev+0x448>)
  30856c:	2140      	movs	r1, #64
  30856e:	1c20      	adds	r0, r4, #0
  308570:	58ea      	ldr	r2, [r5, r3]
  308572:	f7fe fb83 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308576:	4b50      	ldr	r3, [pc, #320]	(3086b8 <_ZN13ScriptManagerC1Ev+0x44c>)
  308578:	2141      	movs	r1, #65
  30857a:	1c20      	adds	r0, r4, #0
  30857c:	58ea      	ldr	r2, [r5, r3]
  30857e:	f7fe fb7d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308582:	4b4e      	ldr	r3, [pc, #312]	(3086bc <_ZN13ScriptManagerC1Ev+0x450>)
  308584:	2142      	movs	r1, #66
  308586:	1c20      	adds	r0, r4, #0
  308588:	58ea      	ldr	r2, [r5, r3]
  30858a:	f7fe fb77 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30858e:	4b4c      	ldr	r3, [pc, #304]	(3086c0 <_ZN13ScriptManagerC1Ev+0x454>)
  308590:	212f      	movs	r1, #47
  308592:	1c20      	adds	r0, r4, #0
  308594:	58ea      	ldr	r2, [r5, r3]
  308596:	f7fe fb71 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30859a:	4b4a      	ldr	r3, [pc, #296]	(3086c4 <_ZN13ScriptManagerC1Ev+0x458>)
  30859c:	2130      	movs	r1, #48
  30859e:	1c20      	adds	r0, r4, #0
  3085a0:	58ea      	ldr	r2, [r5, r3]
  3085a2:	f7fe fb6b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3085a6:	4b48      	ldr	r3, [pc, #288]	(3086c8 <_ZN13ScriptManagerC1Ev+0x45c>)
  3085a8:	2131      	movs	r1, #49
  3085aa:	1c20      	adds	r0, r4, #0
  3085ac:	58ea      	ldr	r2, [r5, r3]
  3085ae:	f7fe fb65 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3085b2:	4b46      	ldr	r3, [pc, #280]	(3086cc <_ZN13ScriptManagerC1Ev+0x460>)
  3085b4:	2132      	movs	r1, #50
  3085b6:	1c20      	adds	r0, r4, #0
  3085b8:	58ea      	ldr	r2, [r5, r3]
  3085ba:	f7fe fb5f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3085be:	4b44      	ldr	r3, [pc, #272]	(3086d0 <_ZN13ScriptManagerC1Ev+0x464>)
  3085c0:	2133      	movs	r1, #51
  3085c2:	1c20      	adds	r0, r4, #0
  3085c4:	58ea      	ldr	r2, [r5, r3]
  3085c6:	f7fe fb59 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3085ca:	4b42      	ldr	r3, [pc, #264]	(3086d4 <_ZN13ScriptManagerC1Ev+0x468>)
  3085cc:	2134      	movs	r1, #52
  3085ce:	1c20      	adds	r0, r4, #0
  3085d0:	58ea      	ldr	r2, [r5, r3]
  3085d2:	f7fe fb53 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3085d6:	4b40      	ldr	r3, [pc, #256]	(3086d8 <_ZN13ScriptManagerC1Ev+0x46c>)
  3085d8:	2135      	movs	r1, #53
  3085da:	1c20      	adds	r0, r4, #0
  3085dc:	58ea      	ldr	r2, [r5, r3]
  3085de:	f7fe fb4d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3085e2:	4b3e      	ldr	r3, [pc, #248]	(3086dc <_ZN13ScriptManagerC1Ev+0x470>)
  3085e4:	2136      	movs	r1, #54
  3085e6:	1c20      	adds	r0, r4, #0
  3085e8:	58ea      	ldr	r2, [r5, r3]
  3085ea:	f7fe fb47 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3085ee:	e077      	b.n	3086e0 <_ZN13ScriptManagerC1Ev+0x474>
  3085f0:	0036b910 	.word	0x0036b910
  3085f4:	00001510 	.word	0x00001510
  3085f8:	00001f68 	.word	0x00001f68
  3085fc:	00002234 	.word	0x00002234
  308600:	00002a74 	.word	0x00002a74
  308604:	0000354c 	.word	0x0000354c
  308608:	0000087c 	.word	0x0000087c
  30860c:	000016b8 	.word	0x000016b8
  308610:	00002f58 	.word	0x00002f58
  308614:	000008f4 	.word	0x000008f4
  308618:	00000e14 	.word	0x00000e14
  30861c:	0000132c 	.word	0x0000132c
  308620:	00002658 	.word	0x00002658
  308624:	00002838 	.word	0x00002838
  308628:	00002c3c 	.word	0x00002c3c
  30862c:	000022ac 	.word	0x000022ac
  308630:	00000500 	.word	0x00000500
  308634:	00000c78 	.word	0x00000c78
  308638:	00002ebc 	.word	0x00002ebc
  30863c:	00002db0 	.word	0x00002db0
  308640:	0000335c 	.word	0x0000335c
  308644:	00001b78 	.word	0x00001b78
  308648:	00001ca0 	.word	0x00001ca0
  30864c:	00003680 	.word	0x00003680
  308650:	000015c8 	.word	0x000015c8
  308654:	00000964 	.word	0x00000964
  308658:	000026c0 	.word	0x000026c0
  30865c:	0000290c 	.word	0x0000290c
  308660:	000014d8 	.word	0x000014d8
  308664:	00003578 	.word	0x00003578
  308668:	00001614 	.word	0x00001614
  30866c:	00002810 	.word	0x00002810
  308670:	00002490 	.word	0x00002490
  308674:	000024f0 	.word	0x000024f0
  308678:	00001084 	.word	0x00001084
  30867c:	00003190 	.word	0x00003190
  308680:	00002de0 	.word	0x00002de0
  308684:	00002c64 	.word	0x00002c64
  308688:	00002db8 	.word	0x00002db8
  30868c:	00001a00 	.word	0x00001a00
  308690:	00000988 	.word	0x00000988
  308694:	00001b20 	.word	0x00001b20
  308698:	000011c0 	.word	0x000011c0
  30869c:	0000118c 	.word	0x0000118c
  3086a0:	00002b10 	.word	0x00002b10
  3086a4:	00002a0c 	.word	0x00002a0c
  3086a8:	00003250 	.word	0x00003250
  3086ac:	00002278 	.word	0x00002278
  3086b0:	00002504 	.word	0x00002504
  3086b4:	00001bd4 	.word	0x00001bd4
  3086b8:	00001640 	.word	0x00001640
  3086bc:	00000f9c 	.word	0x00000f9c
  3086c0:	000020e0 	.word	0x000020e0
  3086c4:	00000c34 	.word	0x00000c34
  3086c8:	00001a4c 	.word	0x00001a4c
  3086cc:	000024e8 	.word	0x000024e8
  3086d0:	000005ac 	.word	0x000005ac
  3086d4:	00002acc 	.word	0x00002acc
  3086d8:	00000954 	.word	0x00000954
  3086dc:	00001e44 	.word	0x00001e44
  3086e0:	4bdb      	ldr	r3, [pc, #876]	(308a50 <_ZN13ScriptManagerC1Ev+0x7e4>)
  3086e2:	2137      	movs	r1, #55
  3086e4:	1c20      	adds	r0, r4, #0
  3086e6:	58ea      	ldr	r2, [r5, r3]
  3086e8:	f7fe fac8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3086ec:	4bd9      	ldr	r3, [pc, #868]	(308a54 <_ZN13ScriptManagerC1Ev+0x7e8>)
  3086ee:	2138      	movs	r1, #56
  3086f0:	1c20      	adds	r0, r4, #0
  3086f2:	58ea      	ldr	r2, [r5, r3]
  3086f4:	f7fe fac2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3086f8:	4bd7      	ldr	r3, [pc, #860]	(308a58 <_ZN13ScriptManagerC1Ev+0x7ec>)
  3086fa:	2139      	movs	r1, #57
  3086fc:	1c20      	adds	r0, r4, #0
  3086fe:	58ea      	ldr	r2, [r5, r3]
  308700:	f7fe fabc 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308704:	4bd5      	ldr	r3, [pc, #852]	(308a5c <_ZN13ScriptManagerC1Ev+0x7f0>)
  308706:	213a      	movs	r1, #58
  308708:	1c20      	adds	r0, r4, #0
  30870a:	58ea      	ldr	r2, [r5, r3]
  30870c:	f7fe fab6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308710:	4bd3      	ldr	r3, [pc, #844]	(308a60 <_ZN13ScriptManagerC1Ev+0x7f4>)
  308712:	213b      	movs	r1, #59
  308714:	1c20      	adds	r0, r4, #0
  308716:	58ea      	ldr	r2, [r5, r3]
  308718:	f7fe fab0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30871c:	4bd1      	ldr	r3, [pc, #836]	(308a64 <_ZN13ScriptManagerC1Ev+0x7f8>)
  30871e:	213c      	movs	r1, #60
  308720:	1c20      	adds	r0, r4, #0
  308722:	58ea      	ldr	r2, [r5, r3]
  308724:	f7fe faaa 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308728:	4bcf      	ldr	r3, [pc, #828]	(308a68 <_ZN13ScriptManagerC1Ev+0x7fc>)
  30872a:	213d      	movs	r1, #61
  30872c:	1c20      	adds	r0, r4, #0
  30872e:	58ea      	ldr	r2, [r5, r3]
  308730:	f7fe faa4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308734:	4bcd      	ldr	r3, [pc, #820]	(308a6c <_ZN13ScriptManagerC1Ev+0x800>)
  308736:	213e      	movs	r1, #62
  308738:	1c20      	adds	r0, r4, #0
  30873a:	58ea      	ldr	r2, [r5, r3]
  30873c:	f7fe fa9e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308740:	4bcb      	ldr	r3, [pc, #812]	(308a70 <_ZN13ScriptManagerC1Ev+0x804>)
  308742:	2143      	movs	r1, #67
  308744:	1c20      	adds	r0, r4, #0
  308746:	58ea      	ldr	r2, [r5, r3]
  308748:	f7fe fa98 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30874c:	4bc9      	ldr	r3, [pc, #804]	(308a74 <_ZN13ScriptManagerC1Ev+0x808>)
  30874e:	2144      	movs	r1, #68
  308750:	1c20      	adds	r0, r4, #0
  308752:	58ea      	ldr	r2, [r5, r3]
  308754:	f7fe fa92 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308758:	4bc7      	ldr	r3, [pc, #796]	(308a78 <_ZN13ScriptManagerC1Ev+0x80c>)
  30875a:	2145      	movs	r1, #69
  30875c:	1c20      	adds	r0, r4, #0
  30875e:	58ea      	ldr	r2, [r5, r3]
  308760:	f7fe fa8c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308764:	4bc5      	ldr	r3, [pc, #788]	(308a7c <_ZN13ScriptManagerC1Ev+0x810>)
  308766:	2146      	movs	r1, #70
  308768:	1c20      	adds	r0, r4, #0
  30876a:	58ea      	ldr	r2, [r5, r3]
  30876c:	f7fe fa86 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308770:	4bc3      	ldr	r3, [pc, #780]	(308a80 <_ZN13ScriptManagerC1Ev+0x814>)
  308772:	2147      	movs	r1, #71
  308774:	1c20      	adds	r0, r4, #0
  308776:	58ea      	ldr	r2, [r5, r3]
  308778:	f7fe fa80 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30877c:	4bc1      	ldr	r3, [pc, #772]	(308a84 <_ZN13ScriptManagerC1Ev+0x818>)
  30877e:	2148      	movs	r1, #72
  308780:	1c20      	adds	r0, r4, #0
  308782:	58ea      	ldr	r2, [r5, r3]
  308784:	f7fe fa7a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308788:	4bbf      	ldr	r3, [pc, #764]	(308a88 <_ZN13ScriptManagerC1Ev+0x81c>)
  30878a:	2149      	movs	r1, #73
  30878c:	1c20      	adds	r0, r4, #0
  30878e:	58ea      	ldr	r2, [r5, r3]
  308790:	f7fe fa74 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308794:	4bbd      	ldr	r3, [pc, #756]	(308a8c <_ZN13ScriptManagerC1Ev+0x820>)
  308796:	214a      	movs	r1, #74
  308798:	1c20      	adds	r0, r4, #0
  30879a:	58ea      	ldr	r2, [r5, r3]
  30879c:	f7fe fa6e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3087a0:	4bbb      	ldr	r3, [pc, #748]	(308a90 <_ZN13ScriptManagerC1Ev+0x824>)
  3087a2:	214b      	movs	r1, #75
  3087a4:	1c20      	adds	r0, r4, #0
  3087a6:	58ea      	ldr	r2, [r5, r3]
  3087a8:	f7fe fa68 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3087ac:	4bb9      	ldr	r3, [pc, #740]	(308a94 <_ZN13ScriptManagerC1Ev+0x828>)
  3087ae:	214c      	movs	r1, #76
  3087b0:	1c20      	adds	r0, r4, #0
  3087b2:	58ea      	ldr	r2, [r5, r3]
  3087b4:	f7fe fa62 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3087b8:	4bb7      	ldr	r3, [pc, #732]	(308a98 <_ZN13ScriptManagerC1Ev+0x82c>)
  3087ba:	214d      	movs	r1, #77
  3087bc:	1c20      	adds	r0, r4, #0
  3087be:	58ea      	ldr	r2, [r5, r3]
  3087c0:	f7fe fa5c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3087c4:	4bb5      	ldr	r3, [pc, #724]	(308a9c <_ZN13ScriptManagerC1Ev+0x830>)
  3087c6:	214e      	movs	r1, #78
  3087c8:	1c20      	adds	r0, r4, #0
  3087ca:	58ea      	ldr	r2, [r5, r3]
  3087cc:	f7fe fa56 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3087d0:	4bb3      	ldr	r3, [pc, #716]	(308aa0 <_ZN13ScriptManagerC1Ev+0x834>)
  3087d2:	214f      	movs	r1, #79
  3087d4:	1c20      	adds	r0, r4, #0
  3087d6:	58ea      	ldr	r2, [r5, r3]
  3087d8:	f7fe fa50 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3087dc:	4bb1      	ldr	r3, [pc, #708]	(308aa4 <_ZN13ScriptManagerC1Ev+0x838>)
  3087de:	2150      	movs	r1, #80
  3087e0:	1c20      	adds	r0, r4, #0
  3087e2:	58ea      	ldr	r2, [r5, r3]
  3087e4:	f7fe fa4a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3087e8:	4baf      	ldr	r3, [pc, #700]	(308aa8 <_ZN13ScriptManagerC1Ev+0x83c>)
  3087ea:	2151      	movs	r1, #81
  3087ec:	1c20      	adds	r0, r4, #0
  3087ee:	58ea      	ldr	r2, [r5, r3]
  3087f0:	f7fe fa44 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3087f4:	4bad      	ldr	r3, [pc, #692]	(308aac <_ZN13ScriptManagerC1Ev+0x840>)
  3087f6:	2152      	movs	r1, #82
  3087f8:	1c20      	adds	r0, r4, #0
  3087fa:	58ea      	ldr	r2, [r5, r3]
  3087fc:	f7fe fa3e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308800:	4bab      	ldr	r3, [pc, #684]	(308ab0 <_ZN13ScriptManagerC1Ev+0x844>)
  308802:	2153      	movs	r1, #83
  308804:	1c20      	adds	r0, r4, #0
  308806:	58ea      	ldr	r2, [r5, r3]
  308808:	f7fe fa38 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30880c:	4ba9      	ldr	r3, [pc, #676]	(308ab4 <_ZN13ScriptManagerC1Ev+0x848>)
  30880e:	2154      	movs	r1, #84
  308810:	1c20      	adds	r0, r4, #0
  308812:	58ea      	ldr	r2, [r5, r3]
  308814:	f7fe fa32 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308818:	4ba7      	ldr	r3, [pc, #668]	(308ab8 <_ZN13ScriptManagerC1Ev+0x84c>)
  30881a:	2155      	movs	r1, #85
  30881c:	1c20      	adds	r0, r4, #0
  30881e:	58ea      	ldr	r2, [r5, r3]
  308820:	f7fe fa2c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308824:	4ba5      	ldr	r3, [pc, #660]	(308abc <_ZN13ScriptManagerC1Ev+0x850>)
  308826:	2156      	movs	r1, #86
  308828:	1c20      	adds	r0, r4, #0
  30882a:	58ea      	ldr	r2, [r5, r3]
  30882c:	f7fe fa26 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308830:	4ba3      	ldr	r3, [pc, #652]	(308ac0 <_ZN13ScriptManagerC1Ev+0x854>)
  308832:	2157      	movs	r1, #87
  308834:	1c20      	adds	r0, r4, #0
  308836:	58ea      	ldr	r2, [r5, r3]
  308838:	f7fe fa20 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30883c:	4ba1      	ldr	r3, [pc, #644]	(308ac4 <_ZN13ScriptManagerC1Ev+0x858>)
  30883e:	2158      	movs	r1, #88
  308840:	1c20      	adds	r0, r4, #0
  308842:	58ea      	ldr	r2, [r5, r3]
  308844:	f7fe fa1a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308848:	4b9f      	ldr	r3, [pc, #636]	(308ac8 <_ZN13ScriptManagerC1Ev+0x85c>)
  30884a:	2159      	movs	r1, #89
  30884c:	1c20      	adds	r0, r4, #0
  30884e:	58ea      	ldr	r2, [r5, r3]
  308850:	f7fe fa14 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308854:	4b9d      	ldr	r3, [pc, #628]	(308acc <_ZN13ScriptManagerC1Ev+0x860>)
  308856:	215a      	movs	r1, #90
  308858:	1c20      	adds	r0, r4, #0
  30885a:	58ea      	ldr	r2, [r5, r3]
  30885c:	f7fe fa0e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308860:	4b9b      	ldr	r3, [pc, #620]	(308ad0 <_ZN13ScriptManagerC1Ev+0x864>)
  308862:	215b      	movs	r1, #91
  308864:	1c20      	adds	r0, r4, #0
  308866:	58ea      	ldr	r2, [r5, r3]
  308868:	f7fe fa08 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30886c:	4b99      	ldr	r3, [pc, #612]	(308ad4 <_ZN13ScriptManagerC1Ev+0x868>)
  30886e:	215c      	movs	r1, #92
  308870:	1c20      	adds	r0, r4, #0
  308872:	58ea      	ldr	r2, [r5, r3]
  308874:	f7fe fa02 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308878:	4b97      	ldr	r3, [pc, #604]	(308ad8 <_ZN13ScriptManagerC1Ev+0x86c>)
  30887a:	215d      	movs	r1, #93
  30887c:	1c20      	adds	r0, r4, #0
  30887e:	58ea      	ldr	r2, [r5, r3]
  308880:	f7fe f9fc 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308884:	4b95      	ldr	r3, [pc, #596]	(308adc <_ZN13ScriptManagerC1Ev+0x870>)
  308886:	215e      	movs	r1, #94
  308888:	1c20      	adds	r0, r4, #0
  30888a:	58ea      	ldr	r2, [r5, r3]
  30888c:	f7fe f9f6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308890:	4b93      	ldr	r3, [pc, #588]	(308ae0 <_ZN13ScriptManagerC1Ev+0x874>)
  308892:	215f      	movs	r1, #95
  308894:	1c20      	adds	r0, r4, #0
  308896:	58ea      	ldr	r2, [r5, r3]
  308898:	f7fe f9f0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30889c:	4b91      	ldr	r3, [pc, #580]	(308ae4 <_ZN13ScriptManagerC1Ev+0x878>)
  30889e:	2160      	movs	r1, #96
  3088a0:	1c20      	adds	r0, r4, #0
  3088a2:	58ea      	ldr	r2, [r5, r3]
  3088a4:	f7fe f9ea 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3088a8:	4b8f      	ldr	r3, [pc, #572]	(308ae8 <_ZN13ScriptManagerC1Ev+0x87c>)
  3088aa:	2161      	movs	r1, #97
  3088ac:	1c20      	adds	r0, r4, #0
  3088ae:	58ea      	ldr	r2, [r5, r3]
  3088b0:	f7fe f9e4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3088b4:	4b8d      	ldr	r3, [pc, #564]	(308aec <_ZN13ScriptManagerC1Ev+0x880>)
  3088b6:	2162      	movs	r1, #98
  3088b8:	1c20      	adds	r0, r4, #0
  3088ba:	58ea      	ldr	r2, [r5, r3]
  3088bc:	f7fe f9de 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3088c0:	4b8b      	ldr	r3, [pc, #556]	(308af0 <_ZN13ScriptManagerC1Ev+0x884>)
  3088c2:	2163      	movs	r1, #99
  3088c4:	1c20      	adds	r0, r4, #0
  3088c6:	58ea      	ldr	r2, [r5, r3]
  3088c8:	f7fe f9d8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3088cc:	4b89      	ldr	r3, [pc, #548]	(308af4 <_ZN13ScriptManagerC1Ev+0x888>)
  3088ce:	2164      	movs	r1, #100
  3088d0:	1c20      	adds	r0, r4, #0
  3088d2:	58ea      	ldr	r2, [r5, r3]
  3088d4:	f7fe f9d2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3088d8:	4b87      	ldr	r3, [pc, #540]	(308af8 <_ZN13ScriptManagerC1Ev+0x88c>)
  3088da:	2165      	movs	r1, #101
  3088dc:	1c20      	adds	r0, r4, #0
  3088de:	58ea      	ldr	r2, [r5, r3]
  3088e0:	f7fe f9cc 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3088e4:	4b85      	ldr	r3, [pc, #532]	(308afc <_ZN13ScriptManagerC1Ev+0x890>)
  3088e6:	2166      	movs	r1, #102
  3088e8:	1c20      	adds	r0, r4, #0
  3088ea:	58ea      	ldr	r2, [r5, r3]
  3088ec:	f7fe f9c6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3088f0:	4b83      	ldr	r3, [pc, #524]	(308b00 <_ZN13ScriptManagerC1Ev+0x894>)
  3088f2:	2167      	movs	r1, #103
  3088f4:	1c20      	adds	r0, r4, #0
  3088f6:	58ea      	ldr	r2, [r5, r3]
  3088f8:	f7fe f9c0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3088fc:	4b81      	ldr	r3, [pc, #516]	(308b04 <_ZN13ScriptManagerC1Ev+0x898>)
  3088fe:	2168      	movs	r1, #104
  308900:	1c20      	adds	r0, r4, #0
  308902:	58ea      	ldr	r2, [r5, r3]
  308904:	f7fe f9ba 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308908:	4b7f      	ldr	r3, [pc, #508]	(308b08 <_ZN13ScriptManagerC1Ev+0x89c>)
  30890a:	2169      	movs	r1, #105
  30890c:	1c20      	adds	r0, r4, #0
  30890e:	58ea      	ldr	r2, [r5, r3]
  308910:	f7fe f9b4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308914:	4b7d      	ldr	r3, [pc, #500]	(308b0c <_ZN13ScriptManagerC1Ev+0x8a0>)
  308916:	216a      	movs	r1, #106
  308918:	1c20      	adds	r0, r4, #0
  30891a:	58ea      	ldr	r2, [r5, r3]
  30891c:	f7fe f9ae 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308920:	4b7b      	ldr	r3, [pc, #492]	(308b10 <_ZN13ScriptManagerC1Ev+0x8a4>)
  308922:	216b      	movs	r1, #107
  308924:	1c20      	adds	r0, r4, #0
  308926:	58ea      	ldr	r2, [r5, r3]
  308928:	f7fe f9a8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30892c:	4b79      	ldr	r3, [pc, #484]	(308b14 <_ZN13ScriptManagerC1Ev+0x8a8>)
  30892e:	216c      	movs	r1, #108
  308930:	1c20      	adds	r0, r4, #0
  308932:	58ea      	ldr	r2, [r5, r3]
  308934:	f7fe f9a2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308938:	4b77      	ldr	r3, [pc, #476]	(308b18 <_ZN13ScriptManagerC1Ev+0x8ac>)
  30893a:	216d      	movs	r1, #109
  30893c:	1c20      	adds	r0, r4, #0
  30893e:	58ea      	ldr	r2, [r5, r3]
  308940:	f7fe f99c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308944:	4b75      	ldr	r3, [pc, #468]	(308b1c <_ZN13ScriptManagerC1Ev+0x8b0>)
  308946:	216f      	movs	r1, #111
  308948:	1c20      	adds	r0, r4, #0
  30894a:	58ea      	ldr	r2, [r5, r3]
  30894c:	f7fe f996 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308950:	4b73      	ldr	r3, [pc, #460]	(308b20 <_ZN13ScriptManagerC1Ev+0x8b4>)
  308952:	2170      	movs	r1, #112
  308954:	1c20      	adds	r0, r4, #0
  308956:	58ea      	ldr	r2, [r5, r3]
  308958:	f7fe f990 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30895c:	4b71      	ldr	r3, [pc, #452]	(308b24 <_ZN13ScriptManagerC1Ev+0x8b8>)
  30895e:	216e      	movs	r1, #110
  308960:	1c20      	adds	r0, r4, #0
  308962:	58ea      	ldr	r2, [r5, r3]
  308964:	f7fe f98a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308968:	4b6f      	ldr	r3, [pc, #444]	(308b28 <_ZN13ScriptManagerC1Ev+0x8bc>)
  30896a:	2171      	movs	r1, #113
  30896c:	1c20      	adds	r0, r4, #0
  30896e:	58ea      	ldr	r2, [r5, r3]
  308970:	f7fe f984 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308974:	4b6d      	ldr	r3, [pc, #436]	(308b2c <_ZN13ScriptManagerC1Ev+0x8c0>)
  308976:	2173      	movs	r1, #115
  308978:	1c20      	adds	r0, r4, #0
  30897a:	58ea      	ldr	r2, [r5, r3]
  30897c:	f7fe f97e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308980:	4b6b      	ldr	r3, [pc, #428]	(308b30 <_ZN13ScriptManagerC1Ev+0x8c4>)
  308982:	2174      	movs	r1, #116
  308984:	1c20      	adds	r0, r4, #0
  308986:	58ea      	ldr	r2, [r5, r3]
  308988:	f7fe f978 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30898c:	4b69      	ldr	r3, [pc, #420]	(308b34 <_ZN13ScriptManagerC1Ev+0x8c8>)
  30898e:	2175      	movs	r1, #117
  308990:	1c20      	adds	r0, r4, #0
  308992:	58ea      	ldr	r2, [r5, r3]
  308994:	f7fe f972 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308998:	4b67      	ldr	r3, [pc, #412]	(308b38 <_ZN13ScriptManagerC1Ev+0x8cc>)
  30899a:	2176      	movs	r1, #118
  30899c:	1c20      	adds	r0, r4, #0
  30899e:	58ea      	ldr	r2, [r5, r3]
  3089a0:	f7fe f96c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3089a4:	4b65      	ldr	r3, [pc, #404]	(308b3c <_ZN13ScriptManagerC1Ev+0x8d0>)
  3089a6:	2177      	movs	r1, #119
  3089a8:	1c20      	adds	r0, r4, #0
  3089aa:	58ea      	ldr	r2, [r5, r3]
  3089ac:	f7fe f966 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3089b0:	4b63      	ldr	r3, [pc, #396]	(308b40 <_ZN13ScriptManagerC1Ev+0x8d4>)
  3089b2:	2178      	movs	r1, #120
  3089b4:	1c20      	adds	r0, r4, #0
  3089b6:	58ea      	ldr	r2, [r5, r3]
  3089b8:	f7fe f960 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3089bc:	4b61      	ldr	r3, [pc, #388]	(308b44 <_ZN13ScriptManagerC1Ev+0x8d8>)
  3089be:	2179      	movs	r1, #121
  3089c0:	1c20      	adds	r0, r4, #0
  3089c2:	58ea      	ldr	r2, [r5, r3]
  3089c4:	f7fe f95a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3089c8:	4b5f      	ldr	r3, [pc, #380]	(308b48 <_ZN13ScriptManagerC1Ev+0x8dc>)
  3089ca:	217a      	movs	r1, #122
  3089cc:	1c20      	adds	r0, r4, #0
  3089ce:	58ea      	ldr	r2, [r5, r3]
  3089d0:	f7fe f954 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3089d4:	4b5d      	ldr	r3, [pc, #372]	(308b4c <_ZN13ScriptManagerC1Ev+0x8e0>)
  3089d6:	217b      	movs	r1, #123
  3089d8:	1c20      	adds	r0, r4, #0
  3089da:	58ea      	ldr	r2, [r5, r3]
  3089dc:	f7fe f94e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3089e0:	4b5b      	ldr	r3, [pc, #364]	(308b50 <_ZN13ScriptManagerC1Ev+0x8e4>)
  3089e2:	217c      	movs	r1, #124
  3089e4:	1c20      	adds	r0, r4, #0
  3089e6:	58ea      	ldr	r2, [r5, r3]
  3089e8:	f7fe f948 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3089ec:	4b59      	ldr	r3, [pc, #356]	(308b54 <_ZN13ScriptManagerC1Ev+0x8e8>)
  3089ee:	217d      	movs	r1, #125
  3089f0:	1c20      	adds	r0, r4, #0
  3089f2:	58ea      	ldr	r2, [r5, r3]
  3089f4:	f7fe f942 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3089f8:	4b57      	ldr	r3, [pc, #348]	(308b58 <_ZN13ScriptManagerC1Ev+0x8ec>)
  3089fa:	217e      	movs	r1, #126
  3089fc:	1c20      	adds	r0, r4, #0
  3089fe:	58ea      	ldr	r2, [r5, r3]
  308a00:	f7fe f93c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308a04:	4b55      	ldr	r3, [pc, #340]	(308b5c <_ZN13ScriptManagerC1Ev+0x8f0>)
  308a06:	21a0      	movs	r1, #160
  308a08:	1c20      	adds	r0, r4, #0
  308a0a:	58ea      	ldr	r2, [r5, r3]
  308a0c:	f7fe f936 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308a10:	4b53      	ldr	r3, [pc, #332]	(308b60 <_ZN13ScriptManagerC1Ev+0x8f4>)
  308a12:	219f      	movs	r1, #159
  308a14:	1c20      	adds	r0, r4, #0
  308a16:	58ea      	ldr	r2, [r5, r3]
  308a18:	f7fe f930 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308a1c:	4b51      	ldr	r3, [pc, #324]	(308b64 <_ZN13ScriptManagerC1Ev+0x8f8>)
  308a1e:	21a1      	movs	r1, #161
  308a20:	1c20      	adds	r0, r4, #0
  308a22:	58ea      	ldr	r2, [r5, r3]
  308a24:	f7fe f92a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308a28:	4b4f      	ldr	r3, [pc, #316]	(308b68 <_ZN13ScriptManagerC1Ev+0x8fc>)
  308a2a:	217f      	movs	r1, #127
  308a2c:	1c20      	adds	r0, r4, #0
  308a2e:	58ea      	ldr	r2, [r5, r3]
  308a30:	f7fe f924 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308a34:	4b4d      	ldr	r3, [pc, #308]	(308b6c <_ZN13ScriptManagerC1Ev+0x900>)
  308a36:	2180      	movs	r1, #128
  308a38:	1c20      	adds	r0, r4, #0
  308a3a:	58ea      	ldr	r2, [r5, r3]
  308a3c:	f7fe f91e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308a40:	4b4b      	ldr	r3, [pc, #300]	(308b70 <_ZN13ScriptManagerC1Ev+0x904>)
  308a42:	2181      	movs	r1, #129
  308a44:	1c20      	adds	r0, r4, #0
  308a46:	58ea      	ldr	r2, [r5, r3]
  308a48:	f7fe f918 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308a4c:	e092      	b.n	308b74 <_ZN13ScriptManagerC1Ev+0x908>
  308a4e:	46c0      	nop			(mov r8, r8)
  308a50:	00002cb4 	.word	0x00002cb4
  308a54:	0000190c 	.word	0x0000190c
  308a58:	000024b8 	.word	0x000024b8
  308a5c:	00001aa8 	.word	0x00001aa8
  308a60:	00002428 	.word	0x00002428
  308a64:	00001808 	.word	0x00001808
  308a68:	000015e8 	.word	0x000015e8
  308a6c:	00002200 	.word	0x00002200
  308a70:	00003124 	.word	0x00003124
  308a74:	00000900 	.word	0x00000900
  308a78:	00001568 	.word	0x00001568
  308a7c:	00001190 	.word	0x00001190
  308a80:	00000adc 	.word	0x00000adc
  308a84:	000025e8 	.word	0x000025e8
  308a88:	00003510 	.word	0x00003510
  308a8c:	0000061c 	.word	0x0000061c
  308a90:	00000eb4 	.word	0x00000eb4
  308a94:	000028fc 	.word	0x000028fc
  308a98:	00003434 	.word	0x00003434
  308a9c:	00002f98 	.word	0x00002f98
  308aa0:	000006fc 	.word	0x000006fc
  308aa4:	00002c08 	.word	0x00002c08
  308aa8:	000008b8 	.word	0x000008b8
  308aac:	00000914 	.word	0x00000914
  308ab0:	00001254 	.word	0x00001254
  308ab4:	000011ac 	.word	0x000011ac
  308ab8:	0000171c 	.word	0x0000171c
  308abc:	00001f7c 	.word	0x00001f7c
  308ac0:	0000148c 	.word	0x0000148c
  308ac4:	0000368c 	.word	0x0000368c
  308ac8:	00001f60 	.word	0x00001f60
  308acc:	0000089c 	.word	0x0000089c
  308ad0:	00000e5c 	.word	0x00000e5c
  308ad4:	00001fd8 	.word	0x00001fd8
  308ad8:	000013a8 	.word	0x000013a8
  308adc:	00003488 	.word	0x00003488
  308ae0:	00000f68 	.word	0x00000f68
  308ae4:	00001edc 	.word	0x00001edc
  308ae8:	0000213c 	.word	0x0000213c
  308aec:	00001740 	.word	0x00001740
  308af0:	00002b34 	.word	0x00002b34
  308af4:	00000a84 	.word	0x00000a84
  308af8:	00000664 	.word	0x00000664
  308afc:	000016fc 	.word	0x000016fc
  308b00:	00003128 	.word	0x00003128
  308b04:	00001444 	.word	0x00001444
  308b08:	00000d1c 	.word	0x00000d1c
  308b0c:	000011f0 	.word	0x000011f0
  308b10:	00000b78 	.word	0x00000b78
  308b14:	000036a0 	.word	0x000036a0
  308b18:	00001b40 	.word	0x00001b40
  308b1c:	00000db8 	.word	0x00000db8
  308b20:	00003428 	.word	0x00003428
  308b24:	0000072c 	.word	0x0000072c
  308b28:	00001788 	.word	0x00001788
  308b2c:	000030ec 	.word	0x000030ec
  308b30:	00001870 	.word	0x00001870
  308b34:	000021a4 	.word	0x000021a4
  308b38:	000031fc 	.word	0x000031fc
  308b3c:	0000256c 	.word	0x0000256c
  308b40:	000029fc 	.word	0x000029fc
  308b44:	000021c8 	.word	0x000021c8
  308b48:	0000275c 	.word	0x0000275c
  308b4c:	00002b54 	.word	0x00002b54
  308b50:	000010d4 	.word	0x000010d4
  308b54:	00000a08 	.word	0x00000a08
  308b58:	00000a5c 	.word	0x00000a5c
  308b5c:	00000b90 	.word	0x00000b90
  308b60:	0000230c 	.word	0x0000230c
  308b64:	00001700 	.word	0x00001700
  308b68:	000033b8 	.word	0x000033b8
  308b6c:	00000e78 	.word	0x00000e78
  308b70:	000033ac 	.word	0x000033ac
  308b74:	4b63      	ldr	r3, [pc, #396]	(308d04 <_ZN13ScriptManagerC1Ev+0xa98>)
  308b76:	2182      	movs	r1, #130
  308b78:	1c20      	adds	r0, r4, #0
  308b7a:	58ea      	ldr	r2, [r5, r3]
  308b7c:	f7fe f87e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308b80:	4b61      	ldr	r3, [pc, #388]	(308d08 <_ZN13ScriptManagerC1Ev+0xa9c>)
  308b82:	2183      	movs	r1, #131
  308b84:	1c20      	adds	r0, r4, #0
  308b86:	58ea      	ldr	r2, [r5, r3]
  308b88:	f7fe f878 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308b8c:	4b5f      	ldr	r3, [pc, #380]	(308d0c <_ZN13ScriptManagerC1Ev+0xaa0>)
  308b8e:	2186      	movs	r1, #134
  308b90:	1c20      	adds	r0, r4, #0
  308b92:	58ea      	ldr	r2, [r5, r3]
  308b94:	f7fe f872 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308b98:	4b5d      	ldr	r3, [pc, #372]	(308d10 <_ZN13ScriptManagerC1Ev+0xaa4>)
  308b9a:	2187      	movs	r1, #135
  308b9c:	1c20      	adds	r0, r4, #0
  308b9e:	58ea      	ldr	r2, [r5, r3]
  308ba0:	f7fe f86c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308ba4:	4b5b      	ldr	r3, [pc, #364]	(308d14 <_ZN13ScriptManagerC1Ev+0xaa8>)
  308ba6:	2188      	movs	r1, #136
  308ba8:	1c20      	adds	r0, r4, #0
  308baa:	58ea      	ldr	r2, [r5, r3]
  308bac:	f7fe f866 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308bb0:	4b59      	ldr	r3, [pc, #356]	(308d18 <_ZN13ScriptManagerC1Ev+0xaac>)
  308bb2:	2193      	movs	r1, #147
  308bb4:	1c20      	adds	r0, r4, #0
  308bb6:	58ea      	ldr	r2, [r5, r3]
  308bb8:	f7fe f860 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308bbc:	4b57      	ldr	r3, [pc, #348]	(308d1c <_ZN13ScriptManagerC1Ev+0xab0>)
  308bbe:	2194      	movs	r1, #148
  308bc0:	1c20      	adds	r0, r4, #0
  308bc2:	58ea      	ldr	r2, [r5, r3]
  308bc4:	f7fe f85a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308bc8:	4b55      	ldr	r3, [pc, #340]	(308d20 <_ZN13ScriptManagerC1Ev+0xab4>)
  308bca:	2189      	movs	r1, #137
  308bcc:	1c20      	adds	r0, r4, #0
  308bce:	58ea      	ldr	r2, [r5, r3]
  308bd0:	f7fe f854 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308bd4:	4b53      	ldr	r3, [pc, #332]	(308d24 <_ZN13ScriptManagerC1Ev+0xab8>)
  308bd6:	218a      	movs	r1, #138
  308bd8:	1c20      	adds	r0, r4, #0
  308bda:	58ea      	ldr	r2, [r5, r3]
  308bdc:	f7fe f84e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308be0:	4b51      	ldr	r3, [pc, #324]	(308d28 <_ZN13ScriptManagerC1Ev+0xabc>)
  308be2:	218b      	movs	r1, #139
  308be4:	1c20      	adds	r0, r4, #0
  308be6:	58ea      	ldr	r2, [r5, r3]
  308be8:	f7fe f848 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308bec:	4b4f      	ldr	r3, [pc, #316]	(308d2c <_ZN13ScriptManagerC1Ev+0xac0>)
  308bee:	218c      	movs	r1, #140
  308bf0:	1c20      	adds	r0, r4, #0
  308bf2:	58ea      	ldr	r2, [r5, r3]
  308bf4:	f7fe f842 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308bf8:	4b4d      	ldr	r3, [pc, #308]	(308d30 <_ZN13ScriptManagerC1Ev+0xac4>)
  308bfa:	218d      	movs	r1, #141
  308bfc:	1c20      	adds	r0, r4, #0
  308bfe:	58ea      	ldr	r2, [r5, r3]
  308c00:	f7fe f83c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c04:	4b4b      	ldr	r3, [pc, #300]	(308d34 <_ZN13ScriptManagerC1Ev+0xac8>)
  308c06:	218e      	movs	r1, #142
  308c08:	1c20      	adds	r0, r4, #0
  308c0a:	58ea      	ldr	r2, [r5, r3]
  308c0c:	f7fe f836 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c10:	4b49      	ldr	r3, [pc, #292]	(308d38 <_ZN13ScriptManagerC1Ev+0xacc>)
  308c12:	218f      	movs	r1, #143
  308c14:	1c20      	adds	r0, r4, #0
  308c16:	58ea      	ldr	r2, [r5, r3]
  308c18:	f7fe f830 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c1c:	4b47      	ldr	r3, [pc, #284]	(308d3c <_ZN13ScriptManagerC1Ev+0xad0>)
  308c1e:	2190      	movs	r1, #144
  308c20:	1c20      	adds	r0, r4, #0
  308c22:	58ea      	ldr	r2, [r5, r3]
  308c24:	f7fe f82a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c28:	4b45      	ldr	r3, [pc, #276]	(308d40 <_ZN13ScriptManagerC1Ev+0xad4>)
  308c2a:	2191      	movs	r1, #145
  308c2c:	1c20      	adds	r0, r4, #0
  308c2e:	58ea      	ldr	r2, [r5, r3]
  308c30:	f7fe f824 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c34:	4b43      	ldr	r3, [pc, #268]	(308d44 <_ZN13ScriptManagerC1Ev+0xad8>)
  308c36:	2192      	movs	r1, #146
  308c38:	1c20      	adds	r0, r4, #0
  308c3a:	58ea      	ldr	r2, [r5, r3]
  308c3c:	f7fe f81e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c40:	4b41      	ldr	r3, [pc, #260]	(308d48 <_ZN13ScriptManagerC1Ev+0xadc>)
  308c42:	2195      	movs	r1, #149
  308c44:	1c20      	adds	r0, r4, #0
  308c46:	58ea      	ldr	r2, [r5, r3]
  308c48:	f7fe f818 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c4c:	4b3f      	ldr	r3, [pc, #252]	(308d4c <_ZN13ScriptManagerC1Ev+0xae0>)
  308c4e:	219b      	movs	r1, #155
  308c50:	1c20      	adds	r0, r4, #0
  308c52:	58ea      	ldr	r2, [r5, r3]
  308c54:	f7fe f812 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c58:	4b3d      	ldr	r3, [pc, #244]	(308d50 <_ZN13ScriptManagerC1Ev+0xae4>)
  308c5a:	2196      	movs	r1, #150
  308c5c:	1c20      	adds	r0, r4, #0
  308c5e:	58ea      	ldr	r2, [r5, r3]
  308c60:	f7fe f80c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c64:	4b3b      	ldr	r3, [pc, #236]	(308d54 <_ZN13ScriptManagerC1Ev+0xae8>)
  308c66:	219c      	movs	r1, #156
  308c68:	1c20      	adds	r0, r4, #0
  308c6a:	58ea      	ldr	r2, [r5, r3]
  308c6c:	f7fe f806 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c70:	4b39      	ldr	r3, [pc, #228]	(308d58 <_ZN13ScriptManagerC1Ev+0xaec>)
  308c72:	2197      	movs	r1, #151
  308c74:	1c20      	adds	r0, r4, #0
  308c76:	58ea      	ldr	r2, [r5, r3]
  308c78:	f7fe f800 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c7c:	4b37      	ldr	r3, [pc, #220]	(308d5c <_ZN13ScriptManagerC1Ev+0xaf0>)
  308c7e:	2198      	movs	r1, #152
  308c80:	1c20      	adds	r0, r4, #0
  308c82:	58ea      	ldr	r2, [r5, r3]
  308c84:	f7fd fffa 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c88:	4b35      	ldr	r3, [pc, #212]	(308d60 <_ZN13ScriptManagerC1Ev+0xaf4>)
  308c8a:	2199      	movs	r1, #153
  308c8c:	1c20      	adds	r0, r4, #0
  308c8e:	58ea      	ldr	r2, [r5, r3]
  308c90:	f7fd fff4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308c94:	4b33      	ldr	r3, [pc, #204]	(308d64 <_ZN13ScriptManagerC1Ev+0xaf8>)
  308c96:	219a      	movs	r1, #154
  308c98:	1c20      	adds	r0, r4, #0
  308c9a:	58ea      	ldr	r2, [r5, r3]
  308c9c:	f7fd ffee 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308ca0:	4b31      	ldr	r3, [pc, #196]	(308d68 <_ZN13ScriptManagerC1Ev+0xafc>)
  308ca2:	219d      	movs	r1, #157
  308ca4:	1c20      	adds	r0, r4, #0
  308ca6:	58ea      	ldr	r2, [r5, r3]
  308ca8:	f7fd ffe8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308cac:	4b2f      	ldr	r3, [pc, #188]	(308d6c <_ZN13ScriptManagerC1Ev+0xb00>)
  308cae:	219e      	movs	r1, #158
  308cb0:	1c20      	adds	r0, r4, #0
  308cb2:	58ea      	ldr	r2, [r5, r3]
  308cb4:	f7fd ffe2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308cb8:	4b2d      	ldr	r3, [pc, #180]	(308d70 <_ZN13ScriptManagerC1Ev+0xb04>)
  308cba:	21a2      	movs	r1, #162
  308cbc:	1c20      	adds	r0, r4, #0
  308cbe:	58ea      	ldr	r2, [r5, r3]
  308cc0:	f7fd ffdc 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308cc4:	4b2b      	ldr	r3, [pc, #172]	(308d74 <_ZN13ScriptManagerC1Ev+0xb08>)
  308cc6:	21a3      	movs	r1, #163
  308cc8:	1c20      	adds	r0, r4, #0
  308cca:	58ea      	ldr	r2, [r5, r3]
  308ccc:	f7fd ffd6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308cd0:	4b29      	ldr	r3, [pc, #164]	(308d78 <_ZN13ScriptManagerC1Ev+0xb0c>)
  308cd2:	21a4      	movs	r1, #164
  308cd4:	1c20      	adds	r0, r4, #0
  308cd6:	58ea      	ldr	r2, [r5, r3]
  308cd8:	f7fd ffd0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308cdc:	4b27      	ldr	r3, [pc, #156]	(308d7c <_ZN13ScriptManagerC1Ev+0xb10>)
  308cde:	21a5      	movs	r1, #165
  308ce0:	1c20      	adds	r0, r4, #0
  308ce2:	58ea      	ldr	r2, [r5, r3]
  308ce4:	f7fd ffca 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308ce8:	4b25      	ldr	r3, [pc, #148]	(308d80 <_ZN13ScriptManagerC1Ev+0xb14>)
  308cea:	21a6      	movs	r1, #166
  308cec:	1c20      	adds	r0, r4, #0
  308cee:	58ea      	ldr	r2, [r5, r3]
  308cf0:	f7fd ffc4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308cf4:	4b23      	ldr	r3, [pc, #140]	(308d84 <_ZN13ScriptManagerC1Ev+0xb18>)
  308cf6:	21a7      	movs	r1, #167
  308cf8:	1c20      	adds	r0, r4, #0
  308cfa:	58ea      	ldr	r2, [r5, r3]
  308cfc:	f7fd ffbe 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  308d00:	1c20      	adds	r0, r4, #0
  308d02:	bd70      	pop	{r4, r5, r6, pc}
  308d04:	000007a4 	.word	0x000007a4
  308d08:	00003388 	.word	0x00003388
  308d0c:	000025a0 	.word	0x000025a0
  308d10:	00001978 	.word	0x00001978
  308d14:	00001544 	.word	0x00001544
  308d18:	000017c8 	.word	0x000017c8
  308d1c:	000007a0 	.word	0x000007a0
  308d20:	00002a28 	.word	0x00002a28
  308d24:	00001028 	.word	0x00001028
  308d28:	00000c60 	.word	0x00000c60
  308d2c:	000027a4 	.word	0x000027a4
  308d30:	00000cfc 	.word	0x00000cfc
  308d34:	00000d48 	.word	0x00000d48
  308d38:	000006ac 	.word	0x000006ac
  308d3c:	000028b8 	.word	0x000028b8
  308d40:	00001e7c 	.word	0x00001e7c
  308d44:	000018f8 	.word	0x000018f8
  308d48:	000023f8 	.word	0x000023f8
  308d4c:	00002d9c 	.word	0x00002d9c
  308d50:	0000324c 	.word	0x0000324c
  308d54:	00003314 	.word	0x00003314
  308d58:	00003524 	.word	0x00003524
  308d5c:	00002f90 	.word	0x00002f90
  308d60:	00000cc8 	.word	0x00000cc8
  308d64:	00001de0 	.word	0x00001de0
  308d68:	00001408 	.word	0x00001408
  308d6c:	00001fa4 	.word	0x00001fa4
  308d70:	00000ad0 	.word	0x00000ad0
  308d74:	00001128 	.word	0x00001128
  308d78:	000012d0 	.word	0x000012d0
  308d7c:	000028b4 	.word	0x000028b4
  308d80:	00001460 	.word	0x00001460
  308d84:	0000330c 	.word	0x0000330c
