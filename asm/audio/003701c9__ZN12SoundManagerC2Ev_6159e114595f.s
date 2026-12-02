/* _ZN12SoundManagerC2Ev
 * SoundManager::SoundManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69353
 * Address: 0x003701c9  Size: 0x390
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69353
 * Status: analysis listing
 */

003701c8 <_ZN12SoundManagerC2Ev>:
  3701c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3701ca:	465f      	mov	r7, fp
  3701cc:	4656      	mov	r6, sl
  3701ce:	464d      	mov	r5, r9
  3701d0:	4644      	mov	r4, r8
  3701d2:	b4f0      	push	{r4, r5, r6, r7}
  3701d4:	49ca      	ldr	r1, [pc, #808]	(370500 <_ZN12SoundManagerC2Ev+0x338>)
  3701d6:	4bcb      	ldr	r3, [pc, #812]	(370504 <_ZN12SoundManagerC2Ev+0x33c>)
  3701d8:	2501      	movs	r5, #1
  3701da:	4688      	mov	r8, r1
  3701dc:	44f8      	add	r8, pc
  3701de:	4642      	mov	r2, r8
  3701e0:	58d3      	ldr	r3, [r2, r3]
  3701e2:	426d      	negs	r5, r5
  3701e4:	2400      	movs	r4, #0
  3701e6:	3308      	adds	r3, #8
  3701e8:	6003      	str	r3, [r0, #0]
  3701ea:	238a      	movs	r3, #138
  3701ec:	009b      	lsls	r3, r3, #2
  3701ee:	50c5      	str	r5, [r0, r3]
  3701f0:	238b      	movs	r3, #139
  3701f2:	009b      	lsls	r3, r3, #2
  3701f4:	50c4      	str	r4, [r0, r3]
  3701f6:	238c      	movs	r3, #140
  3701f8:	009b      	lsls	r3, r3, #2
  3701fa:	50c4      	str	r4, [r0, r3]
  3701fc:	238d      	movs	r3, #141
  3701fe:	009b      	lsls	r3, r3, #2
  370200:	2200      	movs	r2, #0
  370202:	50c2      	str	r2, [r0, r3]
  370204:	238e      	movs	r3, #142
  370206:	2202      	movs	r2, #2
  370208:	009b      	lsls	r3, r3, #2
  37020a:	4252      	negs	r2, r2
  37020c:	50c2      	str	r2, [r0, r3]
  37020e:	4bbe      	ldr	r3, [pc, #760]	(370508 <_ZN12SoundManagerC2Ev+0x340>)
  370210:	4646      	mov	r6, r8
  370212:	1c07      	adds	r7, r0, #0
  370214:	58f3      	ldr	r3, [r6, r3]
  370216:	6084      	str	r4, [r0, #8]
  370218:	60c4      	str	r4, [r0, #12]
  37021a:	681a      	ldr	r2, [r3, #0]
  37021c:	6104      	str	r4, [r0, #16]
  37021e:	6204      	str	r4, [r0, #32]
  370220:	6858      	ldr	r0, [r3, #4]
  370222:	689b      	ldr	r3, [r3, #8]
  370224:	49b9      	ldr	r1, [pc, #740]	(37050c <_ZN12SoundManagerC2Ev+0x344>)
  370226:	1880      	adds	r0, r0, r2
  370228:	18c0      	adds	r0, r0, r3
  37022a:	2390      	movs	r3, #144
  37022c:	009b      	lsls	r3, r3, #2
  37022e:	50f8      	str	r0, [r7, r3]
  370230:	4689      	mov	r9, r1
  370232:	2391      	movs	r3, #145
  370234:	46c2      	mov	sl, r8
  370236:	009b      	lsls	r3, r3, #2
  370238:	44ca      	add	sl, r9
  37023a:	b087      	sub	sp, #28
  37023c:	4651      	mov	r1, sl
  37023e:	4ab4      	ldr	r2, [pc, #720]	(370510 <_ZN12SoundManagerC2Ev+0x348>)
  370240:	50f8      	str	r0, [r7, r3]
  370242:	2302      	movs	r3, #2
  370244:	0080      	lsls	r0, r0, #2
  370246:	f711 f96b 	bl	281520 <_Z11CustomAllocjPKcii>
  37024a:	2392      	movs	r3, #146
  37024c:	009b      	lsls	r3, r3, #2
  37024e:	50f8      	str	r0, [r7, r3]
  370250:	2393      	movs	r3, #147
  370252:	009b      	lsls	r3, r3, #2
  370254:	54fc      	strb	r4, [r7, r3]
  370256:	2396      	movs	r3, #150
  370258:	009b      	lsls	r3, r3, #2
  37025a:	50fd      	str	r5, [r7, r3]
  37025c:	2695      	movs	r6, #149
  37025e:	2397      	movs	r3, #151
  370260:	009b      	lsls	r3, r3, #2
  370262:	00b6      	lsls	r6, r6, #2
  370264:	51bc      	str	r4, [r7, r6]
  370266:	18f8      	adds	r0, r7, r3
  370268:	f7fd fce2 	bl	36dc30 <_ZN22RadioStationControllerC1Ev>
  37026c:	239f      	movs	r3, #159
  37026e:	009b      	lsls	r3, r3, #2
  370270:	54fc      	strb	r4, [r7, r3]
  370272:	4ba8      	ldr	r3, [pc, #672]	(370514 <_ZN12SoundManagerC2Ev+0x34c>)
  370274:	4da8      	ldr	r5, [pc, #672]	(370518 <_ZN12SoundManagerC2Ev+0x350>)
  370276:	1c38      	adds	r0, r7, #0
  370278:	54fc      	strb	r4, [r7, r3]
  37027a:	f7fe f883 	bl	36e384 <_ZN12SoundManager17_resetFrequenciesEv>
  37027e:	46ab      	mov	fp, r5
  370280:	4640      	mov	r0, r8
  370282:	4458      	add	r0, fp
  370284:	6803      	ldr	r3, [r0, #0]
  370286:	49a5      	ldr	r1, [pc, #660]	(37051c <_ZN12SoundManagerC2Ev+0x354>)
  370288:	627c      	str	r4, [r7, #36]
  37028a:	6818      	ldr	r0, [r3, #0]
  37028c:	9101      	str	r1, [sp, #4]
  37028e:	2200      	movs	r2, #0
  370290:	4441      	add	r1, r8
  370292:	2300      	movs	r3, #0
  370294:	f711 fbee 	bl	281a74 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii>
  370298:	1c04      	adds	r4, r0, #0
  37029a:	51b8      	str	r0, [r7, r6]
  37029c:	0080      	lsls	r0, r0, #2
  37029e:	1900      	adds	r0, r0, r4
  3702a0:	3001      	adds	r0, #1
  3702a2:	2302      	movs	r3, #2
  3702a4:	00c0      	lsls	r0, r0, #3
  3702a6:	4651      	mov	r1, sl
  3702a8:	4a9d      	ldr	r2, [pc, #628]	(370520 <_ZN12SoundManagerC2Ev+0x358>)
  3702aa:	f711 f939 	bl	281520 <_Z11CustomAllocjPKcii>
  3702ae:	2328      	movs	r3, #40
  3702b0:	6003      	str	r3, [r0, #0]
  3702b2:	6044      	str	r4, [r0, #4]
  3702b4:	3008      	adds	r0, #8
  3702b6:	4684      	mov	ip, r0
  3702b8:	2c00      	cmp	r4, #0
  3702ba:	d017      	beq.n	3702ec <_ZN12SoundManagerC2Ev+0x124>
  3702bc:	4d99      	ldr	r5, [pc, #612]	(370524 <_ZN12SoundManagerC2Ev+0x35c>)
  3702be:	1c03      	adds	r3, r0, #0
  3702c0:	4640      	mov	r0, r8
  3702c2:	46aa      	mov	sl, r5
  3702c4:	4450      	add	r0, sl
  3702c6:	6800      	ldr	r0, [r0, #0]
  3702c8:	2100      	movs	r1, #0
  3702ca:	2501      	movs	r5, #1
  3702cc:	426d      	negs	r5, r5
  3702ce:	17ee      	asrs	r6, r5, #31
  3702d0:	2200      	movs	r2, #0
  3702d2:	3008      	adds	r0, #8
  3702d4:	3101      	adds	r1, #1
  3702d6:	609d      	str	r5, [r3, #8]
  3702d8:	60de      	str	r6, [r3, #12]
  3702da:	611a      	str	r2, [r3, #16]
  3702dc:	615a      	str	r2, [r3, #20]
  3702de:	619a      	str	r2, [r3, #24]
  3702e0:	61da      	str	r2, [r3, #28]
  3702e2:	621a      	str	r2, [r3, #32]
  3702e4:	6018      	str	r0, [r3, #0]
  3702e6:	3328      	adds	r3, #40
  3702e8:	428c      	cmp	r4, r1
  3702ea:	d1f3      	bne.n	3702d4 <_ZN12SoundManagerC2Ev+0x10c>
  3702ec:	2495      	movs	r4, #149
  3702ee:	00a4      	lsls	r4, r4, #2
  3702f0:	5938      	ldr	r0, [r7, r4]
  3702f2:	4645      	mov	r5, r8
  3702f4:	4661      	mov	r1, ip
  3702f6:	444d      	add	r5, r9
  3702f8:	61b9      	str	r1, [r7, #24]
  3702fa:	4a8b      	ldr	r2, [pc, #556]	(370528 <_ZN12SoundManagerC2Ev+0x360>)
  3702fc:	1c29      	adds	r1, r5, #0
  3702fe:	2302      	movs	r3, #2
  370300:	0100      	lsls	r0, r0, #4
  370302:	f711 f90d 	bl	281520 <_Z11CustomAllocjPKcii>
  370306:	593c      	ldr	r4, [r7, r4]
  370308:	61f8      	str	r0, [r7, #28]
  37030a:	2302      	movs	r3, #2
  37030c:	00e0      	lsls	r0, r4, #3
  37030e:	1b00      	subs	r0, r0, r4
  370310:	3001      	adds	r0, #1
  370312:	00c0      	lsls	r0, r0, #3
  370314:	1c29      	adds	r1, r5, #0
  370316:	4a85      	ldr	r2, [pc, #532]	(37052c <_ZN12SoundManagerC2Ev+0x364>)
  370318:	f711 f902 	bl	281520 <_Z11CustomAllocjPKcii>
  37031c:	2338      	movs	r3, #56
  37031e:	6003      	str	r3, [r0, #0]
  370320:	6044      	str	r4, [r0, #4]
  370322:	3008      	adds	r0, #8
  370324:	4681      	mov	r9, r0
  370326:	2c00      	cmp	r4, #0
  370328:	d020      	beq.n	37036c <_ZN12SoundManagerC2Ev+0x1a4>
  37032a:	4d7e      	ldr	r5, [pc, #504]	(370524 <_ZN12SoundManagerC2Ev+0x35c>)
  37032c:	2601      	movs	r6, #1
  37032e:	1c03      	adds	r3, r0, #0
  370330:	46aa      	mov	sl, r5
  370332:	4270      	negs	r0, r6
  370334:	4646      	mov	r6, r8
  370336:	4456      	add	r6, sl
  370338:	6835      	ldr	r5, [r6, #0]
  37033a:	4684      	mov	ip, r0
  37033c:	2100      	movs	r1, #0
  37033e:	1c28      	adds	r0, r5, #0
  370340:	2200      	movs	r2, #0
  370342:	3008      	adds	r0, #8
  370344:	4665      	mov	r5, ip
  370346:	605d      	str	r5, [r3, #4]
  370348:	3101      	adds	r1, #1
  37034a:	2501      	movs	r5, #1
  37034c:	426d      	negs	r5, r5
  37034e:	17ee      	asrs	r6, r5, #31
  370350:	601a      	str	r2, [r3, #0]
  370352:	609a      	str	r2, [r3, #8]
  370354:	619d      	str	r5, [r3, #24]
  370356:	61de      	str	r6, [r3, #28]
  370358:	621a      	str	r2, [r3, #32]
  37035a:	625a      	str	r2, [r3, #36]
  37035c:	629a      	str	r2, [r3, #40]
  37035e:	62da      	str	r2, [r3, #44]
  370360:	631a      	str	r2, [r3, #48]
  370362:	6118      	str	r0, [r3, #16]
  370364:	731a      	strb	r2, [r3, #12]
  370366:	3338      	adds	r3, #56
  370368:	42a1      	cmp	r1, r4
  37036a:	d1eb      	bne.n	370344 <_ZN12SoundManagerC2Ev+0x17c>
  37036c:	2394      	movs	r3, #148
  37036e:	009b      	lsls	r3, r3, #2
  370370:	464e      	mov	r6, r9
  370372:	50fe      	str	r6, [r7, r3]
  370374:	ac02      	add	r4, sp, #8
  370376:	2300      	movs	r3, #0
  370378:	2295      	movs	r2, #149
  37037a:	6063      	str	r3, [r4, #4]
  37037c:	60a3      	str	r3, [r4, #8]
  37037e:	9302      	str	r3, [sp, #8]
  370380:	0092      	lsls	r2, r2, #2
  370382:	58b9      	ldr	r1, [r7, r2]
  370384:	1c20      	adds	r0, r4, #0
  370386:	aa05      	add	r2, sp, #20
  370388:	9305      	str	r3, [sp, #20]
  37038a:	f76c fcaf 	bl	2dccec <_ZNSt6vectorIi13GameAllocatorIiEE6resizeEjRKi>
  37038e:	4640      	mov	r0, r8
  370390:	4458      	add	r0, fp
  370392:	6803      	ldr	r3, [r0, #0]
  370394:	9a02      	ldr	r2, [sp, #8]
  370396:	4d66      	ldr	r5, [pc, #408]	(370530 <_ZN12SoundManagerC2Ev+0x368>)
  370398:	6818      	ldr	r0, [r3, #0]
  37039a:	9b01      	ldr	r3, [sp, #4]
  37039c:	46aa      	mov	sl, r5
  37039e:	4646      	mov	r6, r8
  3703a0:	1c19      	adds	r1, r3, #0
  3703a2:	6863      	ldr	r3, [r4, #4]
  3703a4:	4441      	add	r1, r8
  3703a6:	4456      	add	r6, sl
  3703a8:	1a9b      	subs	r3, r3, r2
  3703aa:	109b      	asrs	r3, r3, #2
  3703ac:	f711 fb62 	bl	281a74 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii>
  3703b0:	9a02      	ldr	r2, [sp, #8]
  3703b2:	2396      	movs	r3, #150
  3703b4:	009b      	lsls	r3, r3, #2
  3703b6:	6812      	ldr	r2, [r2, #0]
  3703b8:	6835      	ldr	r5, [r6, #0]
  3703ba:	2400      	movs	r4, #0
  3703bc:	50fa      	str	r2, [r7, r3]
  3703be:	2301      	movs	r3, #1
  3703c0:	425b      	negs	r3, r3
  3703c2:	4a5c      	ldr	r2, [pc, #368]	(370534 <_ZN12SoundManagerC2Ev+0x36c>)
  3703c4:	617b      	str	r3, [r7, #20]
  3703c6:	23a1      	movs	r3, #161
  3703c8:	009b      	lsls	r3, r3, #2
  3703ca:	50fa      	str	r2, [r7, r3]
  3703cc:	23a2      	movs	r3, #162
  3703ce:	22ca      	movs	r2, #202
  3703d0:	009b      	lsls	r3, r3, #2
  3703d2:	00d2      	lsls	r2, r2, #3
  3703d4:	50fa      	str	r2, [r7, r3]
  3703d6:	4a58      	ldr	r2, [pc, #352]	(370538 <_ZN12SoundManagerC2Ev+0x370>)
  3703d8:	23a3      	movs	r3, #163
  3703da:	009b      	lsls	r3, r3, #2
  3703dc:	50fa      	str	r2, [r7, r3]
  3703de:	23a4      	movs	r3, #164
  3703e0:	009b      	lsls	r3, r3, #2
  3703e2:	320d      	adds	r2, #13
  3703e4:	50fa      	str	r2, [r7, r3]
  3703e6:	23a5      	movs	r3, #165
  3703e8:	009b      	lsls	r3, r3, #2
  3703ea:	3201      	adds	r2, #1
  3703ec:	50fa      	str	r2, [r7, r3]
  3703ee:	23a6      	movs	r3, #166
  3703f0:	009b      	lsls	r3, r3, #2
  3703f2:	3203      	adds	r2, #3
  3703f4:	50fa      	str	r2, [r7, r3]
  3703f6:	23a7      	movs	r3, #167
  3703f8:	009b      	lsls	r3, r3, #2
  3703fa:	3201      	adds	r2, #1
  3703fc:	50fa      	str	r2, [r7, r3]
  3703fe:	23a8      	movs	r3, #168
  370400:	22cd      	movs	r2, #205
  370402:	009b      	lsls	r3, r3, #2
  370404:	00d2      	lsls	r2, r2, #3
  370406:	50fa      	str	r2, [r7, r3]
  370408:	4a4c      	ldr	r2, [pc, #304]	(37053c <_ZN12SoundManagerC2Ev+0x374>)
  37040a:	23a9      	movs	r3, #169
  37040c:	009b      	lsls	r3, r3, #2
  37040e:	50fa      	str	r2, [r7, r3]
  370410:	23aa      	movs	r3, #170
  370412:	009b      	lsls	r3, r3, #2
  370414:	320b      	adds	r2, #11
  370416:	50fa      	str	r2, [r7, r3]
  370418:	23ab      	movs	r3, #171
  37041a:	009b      	lsls	r3, r3, #2
  37041c:	3201      	adds	r2, #1
  37041e:	50fa      	str	r2, [r7, r3]
  370420:	23ac      	movs	r3, #172
  370422:	22d0      	movs	r2, #208
  370424:	009b      	lsls	r3, r3, #2
  370426:	00d2      	lsls	r2, r2, #3
  370428:	50fa      	str	r2, [r7, r3]
  37042a:	4a45      	ldr	r2, [pc, #276]	(370540 <_ZN12SoundManagerC2Ev+0x378>)
  37042c:	23ad      	movs	r3, #173
  37042e:	009b      	lsls	r3, r3, #2
  370430:	50fa      	str	r2, [r7, r3]
  370432:	23ae      	movs	r3, #174
  370434:	009b      	lsls	r3, r3, #2
  370436:	320d      	adds	r2, #13
  370438:	50fa      	str	r2, [r7, r3]
  37043a:	23af      	movs	r3, #175
  37043c:	009b      	lsls	r3, r3, #2
  37043e:	3201      	adds	r2, #1
  370440:	50fa      	str	r2, [r7, r3]
  370442:	23b0      	movs	r3, #176
  370444:	009b      	lsls	r3, r3, #2
  370446:	320d      	adds	r2, #13
  370448:	50fa      	str	r2, [r7, r3]
  37044a:	23b1      	movs	r3, #177
  37044c:	009b      	lsls	r3, r3, #2
  37044e:	3201      	adds	r2, #1
  370450:	50fa      	str	r2, [r7, r3]
  370452:	23b2      	movs	r3, #178
  370454:	009b      	lsls	r3, r3, #2
  370456:	320c      	adds	r2, #12
  370458:	50fa      	str	r2, [r7, r3]
  37045a:	23b3      	movs	r3, #179
  37045c:	009b      	lsls	r3, r3, #2
  37045e:	3201      	adds	r2, #1
  370460:	50fa      	str	r2, [r7, r3]
  370462:	23b4      	movs	r3, #180
  370464:	009b      	lsls	r3, r3, #2
  370466:	320b      	adds	r2, #11
  370468:	50fa      	str	r2, [r7, r3]
  37046a:	23b5      	movs	r3, #181
  37046c:	009b      	lsls	r3, r3, #2
  37046e:	3201      	adds	r2, #1
  370470:	50fa      	str	r2, [r7, r3]
  370472:	23b6      	movs	r3, #182
  370474:	009b      	lsls	r3, r3, #2
  370476:	320f      	adds	r2, #15
  370478:	50fa      	str	r2, [r7, r3]
  37047a:	23b7      	movs	r3, #183
  37047c:	009b      	lsls	r3, r3, #2
  37047e:	3201      	adds	r2, #1
  370480:	50fa      	str	r2, [r7, r3]
  370482:	23b8      	movs	r3, #184
  370484:	22d9      	movs	r2, #217
  370486:	009b      	lsls	r3, r3, #2
  370488:	00d2      	lsls	r2, r2, #3
  37048a:	50fa      	str	r2, [r7, r3]
  37048c:	23a0      	movs	r3, #160
  37048e:	009b      	lsls	r3, r3, #2
  370490:	220a      	movs	r2, #10
  370492:	50fa      	str	r2, [r7, r3]
  370494:	4e2b      	ldr	r6, [pc, #172]	(370544 <_ZN12SoundManagerC2Ev+0x37c>)
  370496:	e003      	b.n	3704a0 <_ZN12SoundManagerC2Ev+0x2d8>
  370498:	3401      	adds	r4, #1
  37049a:	3502      	adds	r5, #2
  37049c:	42b4      	cmp	r4, r6
  37049e:	d00b      	beq.n	3704b8 <_ZN12SoundManagerC2Ev+0x2f0>
  3704a0:	2000      	movs	r0, #0
  3704a2:	5e2b      	ldrsh	r3, [r5, r0]
  3704a4:	2b02      	cmp	r3, #2
  3704a6:	d1f7      	bne.n	370498 <_ZN12SoundManagerC2Ev+0x2d0>
  3704a8:	1c20      	adds	r0, r4, #0
  3704aa:	2102      	movs	r1, #2
  3704ac:	3401      	adds	r4, #1
  3704ae:	f003 fc27 	bl	373d00 <nativeLoadSound>
  3704b2:	3502      	adds	r5, #2
  3704b4:	42b4      	cmp	r4, r6
  3704b6:	d1f3      	bne.n	3704a0 <_ZN12SoundManagerC2Ev+0x2d8>
  3704b8:	4641      	mov	r1, r8
  3704ba:	4451      	add	r1, sl
  3704bc:	680d      	ldr	r5, [r1, #0]
  3704be:	4a22      	ldr	r2, [pc, #136]	(370548 <_ZN12SoundManagerC2Ev+0x380>)
  3704c0:	4c22      	ldr	r4, [pc, #136]	(37054c <_ZN12SoundManagerC2Ev+0x384>)
  3704c2:	4e23      	ldr	r6, [pc, #140]	(370550 <_ZN12SoundManagerC2Ev+0x388>)
  3704c4:	18ad      	adds	r5, r5, r2
  3704c6:	2300      	movs	r3, #0
  3704c8:	5ee9      	ldrsh	r1, [r5, r3]
  3704ca:	1c20      	adds	r0, r4, #0
  3704cc:	3401      	adds	r4, #1
  3704ce:	f003 fc17 	bl	373d00 <nativeLoadSound>
  3704d2:	3502      	adds	r5, #2
  3704d4:	42b4      	cmp	r4, r6
  3704d6:	d1f6      	bne.n	3704c6 <_ZN12SoundManagerC2Ev+0x2fe>
  3704d8:	238f      	movs	r3, #143
  3704da:	009b      	lsls	r3, r3, #2
  3704dc:	2200      	movs	r2, #0
  3704de:	54fa      	strb	r2, [r7, r3]
  3704e0:	4b1c      	ldr	r3, [pc, #112]	(370554 <_ZN12SoundManagerC2Ev+0x38c>)
  3704e2:	54fa      	strb	r2, [r7, r3]
  3704e4:	9802      	ldr	r0, [sp, #8]
  3704e6:	2800      	cmp	r0, #0
  3704e8:	d002      	beq.n	3704f0 <_ZN12SoundManagerC2Ev+0x328>
  3704ea:	2100      	movs	r1, #0
  3704ec:	f710 ff64 	bl	2813b8 <_Z10CustomFreePvi>
  3704f0:	b007      	add	sp, #28
  3704f2:	1c38      	adds	r0, r7, #0
  3704f4:	bc3c      	pop	{r2, r3, r4, r5}
  3704f6:	4690      	mov	r8, r2
  3704f8:	4699      	mov	r9, r3
  3704fa:	46a2      	mov	sl, r4
  3704fc:	46ab      	mov	fp, r5
  3704fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  370500:	003039a8 	.word	0x003039a8
  370504:	000035ec 	.word	0x000035ec
  370508:	00002e40 	.word	0x00002e40
  37050c:	fff51844 	.word	0xfff51844
  370510:	00001bea 	.word	0x00001bea
  370514:	0000027d 	.word	0x0000027d
  370518:	00002900 	.word	0x00002900
  37051c:	fff87614 	.word	0xfff87614
  370520:	00001bfb 	.word	0x00001bfb
  370524:	000012cc 	.word	0x000012cc
  370528:	00001bfc 	.word	0x00001bfc
  37052c:	00001bfe 	.word	0x00001bfe
  370530:	000012a4 	.word	0x000012a4
  370534:	0000064d 	.word	0x0000064d
  370538:	00000651 	.word	0x00000651
  37053c:	00000669 	.word	0x00000669
  370540:	00000681 	.word	0x00000681
  370544:	000006c9 	.word	0x000006c9
  370548:	00000d6c 	.word	0x00000d6c
  37054c:	000006b6 	.word	0x000006b6
  370550:	000006c5 	.word	0x000006c5
  370554:	0000023d 	.word	0x0000023d
