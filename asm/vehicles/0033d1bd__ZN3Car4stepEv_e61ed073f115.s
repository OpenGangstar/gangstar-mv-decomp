/* _ZN3Car4stepEv
 * Car::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46341
 * Address: 0x0033d1bd  Size: 0xd20
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46341
 * Status: analysis listing
 */

0033d1bc <_ZN3Car4stepEv>:
  33d1bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  33d1be:	465f      	mov	r7, fp
  33d1c0:	4656      	mov	r6, sl
  33d1c2:	464d      	mov	r5, r9
  33d1c4:	4644      	mov	r4, r8
  33d1c6:	b4f0      	push	{r4, r5, r6, r7}
  33d1c8:	b0bf      	sub	sp, #252
  33d1ca:	1c04      	adds	r4, r0, #0
  33d1cc:	f762 faa8 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  33d1d0:	2800      	cmp	r0, #0
  33d1d2:	d101      	bne.n	33d1d8 <_ZN3Car4stepEv+0x1c>
  33d1d4:	f000 fe02 	bl	33dddc <_ZN3Car4stepEv+0xc20>
  33d1d8:	23a0      	movs	r3, #160
  33d1da:	009b      	lsls	r3, r3, #2
  33d1dc:	58e0      	ldr	r0, [r4, r3]
  33d1de:	2800      	cmp	r0, #0
  33d1e0:	d00b      	beq.n	33d1fa <_ZN3Car4stepEv+0x3e>
  33d1e2:	f7cf f945 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  33d1e6:	2800      	cmp	r0, #0
  33d1e8:	d007      	beq.n	33d1fa <_ZN3Car4stepEv+0x3e>
  33d1ea:	6822      	ldr	r2, [r4, #0]
  33d1ec:	23b6      	movs	r3, #182
  33d1ee:	005b      	lsls	r3, r3, #1
  33d1f0:	58d3      	ldr	r3, [r2, r3]
  33d1f2:	1c20      	adds	r0, r4, #0
  33d1f4:	2101      	movs	r1, #1
  33d1f6:	22c0      	movs	r2, #192
  33d1f8:	4798      	blx	r3
  33d1fa:	23c0      	movs	r3, #192
  33d1fc:	005b      	lsls	r3, r3, #1
  33d1fe:	58e2      	ldr	r2, [r4, r3]
  33d200:	210f      	movs	r1, #15
  33d202:	269a      	movs	r6, #154
  33d204:	438a      	bics	r2, r1
  33d206:	50e2      	str	r2, [r4, r3]
  33d208:	23ba      	movs	r3, #186
  33d20a:	005b      	lsls	r3, r3, #1
  33d20c:	2200      	movs	r2, #0
  33d20e:	54e2      	strb	r2, [r4, r3]
  33d210:	23bc      	movs	r3, #188
  33d212:	0076      	lsls	r6, r6, #1
  33d214:	005b      	lsls	r3, r3, #1
  33d216:	2200      	movs	r2, #0
  33d218:	50e2      	str	r2, [r4, r3]
  33d21a:	59a3      	ldr	r3, [r4, r6]
  33d21c:	2194      	movs	r1, #148
  33d21e:	004a      	lsls	r2, r1, #1
  33d220:	259c      	movs	r5, #156
  33d222:	50a3      	str	r3, [r4, r2]
  33d224:	006d      	lsls	r5, r5, #1
  33d226:	2396      	movs	r3, #150
  33d228:	0059      	lsls	r1, r3, #1
  33d22a:	5963      	ldr	r3, [r4, r5]
  33d22c:	279e      	movs	r7, #158
  33d22e:	4690      	mov	r8, r2
  33d230:	007f      	lsls	r7, r7, #1
  33d232:	2298      	movs	r2, #152
  33d234:	5063      	str	r3, [r4, r1]
  33d236:	0053      	lsls	r3, r2, #1
  33d238:	59e2      	ldr	r2, [r4, r7]
  33d23a:	4699      	mov	r9, r3
  33d23c:	468a      	mov	sl, r1
  33d23e:	50e2      	str	r2, [r4, r3]
  33d240:	2394      	movs	r3, #148
  33d242:	009b      	lsls	r3, r3, #2
  33d244:	58e3      	ldr	r3, [r4, r3]
  33d246:	6c18      	ldr	r0, [r3, #64]
  33d248:	6c59      	ldr	r1, [r3, #68]
  33d24a:	51a0      	str	r0, [r4, r6]
  33d24c:	5161      	str	r1, [r4, r5]
  33d24e:	6b98      	ldr	r0, [r3, #56]
  33d250:	49bd      	ldr	r1, [pc, #756]	(33d548 <_ZN3Car4stepEv+0x38c>)
  33d252:	f741 ef9c 	blx	27f18c <_stack+0x1ff18c>
  33d256:	49bd      	ldr	r1, [pc, #756]	(33d54c <_ZN3Car4stepEv+0x390>)
  33d258:	67a0      	str	r0, [r4, #120]
  33d25a:	f741 ef98 	blx	27f18c <_stack+0x1ff18c>
  33d25e:	1c01      	adds	r1, r0, #0
  33d260:	1c20      	adds	r0, r4, #0
  33d262:	f00b f937 	bl	3484d4 <_ZN7Vehicle7_setYawEf>
  33d266:	4642      	mov	r2, r8
  33d268:	58a1      	ldr	r1, [r4, r2]
  33d26a:	59a0      	ldr	r0, [r4, r6]
  33d26c:	f741 eb1a 	blx	27e8a4 <_stack+0x1fe8a4>
  33d270:	4653      	mov	r3, sl
  33d272:	58e1      	ldr	r1, [r4, r3]
  33d274:	4683      	mov	fp, r0
  33d276:	5960      	ldr	r0, [r4, r5]
  33d278:	f741 eb14 	blx	27e8a4 <_stack+0x1fe8a4>
  33d27c:	464a      	mov	r2, r9
  33d27e:	58a1      	ldr	r1, [r4, r2]
  33d280:	4682      	mov	sl, r0
  33d282:	59e0      	ldr	r0, [r4, r7]
  33d284:	f741 eb0e 	blx	27e8a4 <_stack+0x1fe8a4>
  33d288:	2398      	movs	r3, #152
  33d28a:	4680      	mov	r8, r0
  33d28c:	58e0      	ldr	r0, [r4, r3]
  33d28e:	f741 eac8 	blx	27e820 <_stack+0x1fe820>
  33d292:	49af      	ldr	r1, [pc, #700]	(33d550 <_ZN3Car4stepEv+0x394>)
  33d294:	1c05      	adds	r5, r0, #0
  33d296:	f741 ef7a 	blx	27f18c <_stack+0x1ff18c>
  33d29a:	49ae      	ldr	r1, [pc, #696]	(33d554 <_ZN3Car4stepEv+0x398>)
  33d29c:	f741 ef76 	blx	27f18c <_stack+0x1ff18c>
  33d2a0:	6be1      	ldr	r1, [r4, #60]
  33d2a2:	1c06      	adds	r6, r0, #0
  33d2a4:	4658      	mov	r0, fp
  33d2a6:	f741 ef72 	blx	27f18c <_stack+0x1ff18c>
  33d2aa:	6c21      	ldr	r1, [r4, #64]
  33d2ac:	1c07      	adds	r7, r0, #0
  33d2ae:	4650      	mov	r0, sl
  33d2b0:	f741 ef6c 	blx	27f18c <_stack+0x1ff18c>
  33d2b4:	1c01      	adds	r1, r0, #0
  33d2b6:	1c38      	adds	r0, r7, #0
  33d2b8:	f741 ee90 	blx	27efdc <_stack+0x1fefdc>
  33d2bc:	6c61      	ldr	r1, [r4, #68]
  33d2be:	1c07      	adds	r7, r0, #0
  33d2c0:	4640      	mov	r0, r8
  33d2c2:	f741 ef64 	blx	27f18c <_stack+0x1ff18c>
  33d2c6:	1c01      	adds	r1, r0, #0
  33d2c8:	1c38      	adds	r0, r7, #0
  33d2ca:	f741 ee88 	blx	27efdc <_stack+0x1fefdc>
  33d2ce:	1c01      	adds	r1, r0, #0
  33d2d0:	1c28      	adds	r0, r5, #0
  33d2d2:	f741 ef5c 	blx	27f18c <_stack+0x1ff18c>
  33d2d6:	49a0      	ldr	r1, [pc, #640]	(33d558 <_ZN3Car4stepEv+0x39c>)
  33d2d8:	f741 ef58 	blx	27f18c <_stack+0x1ff18c>
  33d2dc:	499f      	ldr	r1, [pc, #636]	(33d55c <_ZN3Car4stepEv+0x3a0>)
  33d2de:	f741 ef56 	blx	27f18c <_stack+0x1ff18c>
  33d2e2:	1c07      	adds	r7, r0, #0
  33d2e4:	1c39      	adds	r1, r7, #0
  33d2e6:	1c30      	adds	r0, r6, #0
  33d2e8:	f741 eadc 	blx	27e8a4 <_stack+0x1fe8a4>
  33d2ec:	21fc      	movs	r1, #252
  33d2ee:	0589      	lsls	r1, r1, #22
  33d2f0:	f741 ef4c 	blx	27f18c <_stack+0x1ff18c>
  33d2f4:	1c39      	adds	r1, r7, #0
  33d2f6:	9001      	str	r0, [sp, #4]
  33d2f8:	1c30      	adds	r0, r6, #0
  33d2fa:	f741 ee70 	blx	27efdc <_stack+0x1fefdc>
  33d2fe:	21fc      	movs	r1, #252
  33d300:	0589      	lsls	r1, r1, #22
  33d302:	f741 ef44 	blx	27f18c <_stack+0x1ff18c>
  33d306:	9002      	str	r0, [sp, #8]
  33d308:	6ca1      	ldr	r1, [r4, #72]
  33d30a:	4658      	mov	r0, fp
  33d30c:	f741 ef3e 	blx	27f18c <_stack+0x1ff18c>
  33d310:	6ce1      	ldr	r1, [r4, #76]
  33d312:	1c06      	adds	r6, r0, #0
  33d314:	4650      	mov	r0, sl
  33d316:	f741 ef3a 	blx	27f18c <_stack+0x1ff18c>
  33d31a:	1c01      	adds	r1, r0, #0
  33d31c:	1c30      	adds	r0, r6, #0
  33d31e:	f741 ee5e 	blx	27efdc <_stack+0x1fefdc>
  33d322:	6d21      	ldr	r1, [r4, #80]
  33d324:	1c06      	adds	r6, r0, #0
  33d326:	4640      	mov	r0, r8
  33d328:	f741 ef30 	blx	27f18c <_stack+0x1ff18c>
  33d32c:	1c01      	adds	r1, r0, #0
  33d32e:	1c30      	adds	r0, r6, #0
  33d330:	f741 ee54 	blx	27efdc <_stack+0x1fefdc>
  33d334:	1c01      	adds	r1, r0, #0
  33d336:	1c28      	adds	r0, r5, #0
  33d338:	f741 ef28 	blx	27f18c <_stack+0x1ff18c>
  33d33c:	4987      	ldr	r1, [pc, #540]	(33d55c <_ZN3Car4stepEv+0x3a0>)
  33d33e:	f741 ef26 	blx	27f18c <_stack+0x1ff18c>
  33d342:	4984      	ldr	r1, [pc, #528]	(33d554 <_ZN3Car4stepEv+0x398>)
  33d344:	1c06      	adds	r6, r0, #0
  33d346:	1c28      	adds	r0, r5, #0
  33d348:	f741 ef20 	blx	27f18c <_stack+0x1ff18c>
  33d34c:	4984      	ldr	r1, [pc, #528]	(33d560 <_ZN3Car4stepEv+0x3a4>)
  33d34e:	f741 ef1e 	blx	27f18c <_stack+0x1ff18c>
  33d352:	1c01      	adds	r1, r0, #0
  33d354:	1c30      	adds	r0, r6, #0
  33d356:	f741 eeae 	blx	27f0b4 <_stack+0x1ff0b4>
  33d35a:	4982      	ldr	r1, [pc, #520]	(33d564 <_ZN3Car4stepEv+0x3a8>)
  33d35c:	4682      	mov	sl, r0
  33d35e:	f741 ee3e 	blx	27efdc <_stack+0x1fefdc>
  33d362:	23f4      	movs	r3, #244
  33d364:	4681      	mov	r9, r0
  33d366:	469b      	mov	fp, r3
  33d368:	58e0      	ldr	r0, [r4, r3]
  33d36a:	23f0      	movs	r3, #240
  33d36c:	58e1      	ldr	r1, [r4, r3]
  33d36e:	f741 ee36 	blx	27efdc <_stack+0x1fefdc>
  33d372:	4651      	mov	r1, sl
  33d374:	4680      	mov	r8, r0
  33d376:	487b      	ldr	r0, [pc, #492]	(33d564 <_ZN3Car4stepEv+0x3a8>)
  33d378:	f741 ea94 	blx	27e8a4 <_stack+0x1fe8a4>
  33d37c:	2688      	movs	r6, #136
  33d37e:	59a7      	ldr	r7, [r4, r6]
  33d380:	9901      	ldr	r1, [sp, #4]
  33d382:	4682      	mov	sl, r0
  33d384:	f741 ef02 	blx	27f18c <_stack+0x1ff18c>
  33d388:	4977      	ldr	r1, [pc, #476]	(33d568 <_ZN3Car4stepEv+0x3ac>)
  33d38a:	f741 ee94 	blx	27f0b4 <_stack+0x1ff0b4>
  33d38e:	2380      	movs	r3, #128
  33d390:	58f9      	ldr	r1, [r7, r3]
  33d392:	f741 ee24 	blx	27efdc <_stack+0x1fefdc>
  33d396:	1c01      	adds	r1, r0, #0
  33d398:	4640      	mov	r0, r8
  33d39a:	f741 eef8 	blx	27f18c <_stack+0x1ff18c>
  33d39e:	1c29      	adds	r1, r5, #0
  33d3a0:	f741 ee88 	blx	27f0b4 <_stack+0x1ff0b4>
  33d3a4:	4971      	ldr	r1, [pc, #452]	(33d56c <_ZN3Car4stepEv+0x3b0>)
  33d3a6:	f741 ee86 	blx	27f0b4 <_stack+0x1ff0b4>
  33d3aa:	1c39      	adds	r1, r7, #0
  33d3ac:	3190      	adds	r1, #144
  33d3ae:	9003      	str	r0, [sp, #12]
  33d3b0:	9802      	ldr	r0, [sp, #8]
  33d3b2:	9104      	str	r1, [sp, #16]
  33d3b4:	4649      	mov	r1, r9
  33d3b6:	f741 eeea 	blx	27f18c <_stack+0x1ff18c>
  33d3ba:	496b      	ldr	r1, [pc, #428]	(33d568 <_ZN3Car4stepEv+0x3ac>)
  33d3bc:	f741 ee7a 	blx	27f0b4 <_stack+0x1ff0b4>
  33d3c0:	9a04      	ldr	r2, [sp, #16]
  33d3c2:	6b91      	ldr	r1, [r2, #56]
  33d3c4:	f741 ee0a 	blx	27efdc <_stack+0x1fefdc>
  33d3c8:	1c01      	adds	r1, r0, #0
  33d3ca:	4640      	mov	r0, r8
  33d3cc:	f741 eede 	blx	27f18c <_stack+0x1ff18c>
  33d3d0:	1c29      	adds	r1, r5, #0
  33d3d2:	f741 ee70 	blx	27f0b4 <_stack+0x1ff0b4>
  33d3d6:	4965      	ldr	r1, [pc, #404]	(33d56c <_ZN3Car4stepEv+0x3b0>)
  33d3d8:	f741 ee6c 	blx	27f0b4 <_stack+0x1ff0b4>
  33d3dc:	1c3b      	adds	r3, r7, #0
  33d3de:	33d8      	adds	r3, #216
  33d3e0:	4651      	mov	r1, sl
  33d3e2:	9004      	str	r0, [sp, #16]
  33d3e4:	9802      	ldr	r0, [sp, #8]
  33d3e6:	9305      	str	r3, [sp, #20]
  33d3e8:	f741 eed0 	blx	27f18c <_stack+0x1ff18c>
  33d3ec:	495e      	ldr	r1, [pc, #376]	(33d568 <_ZN3Car4stepEv+0x3ac>)
  33d3ee:	f741 ee62 	blx	27f0b4 <_stack+0x1ff0b4>
  33d3f2:	9a05      	ldr	r2, [sp, #20]
  33d3f4:	6b91      	ldr	r1, [r2, #56]
  33d3f6:	f741 edf2 	blx	27efdc <_stack+0x1fefdc>
  33d3fa:	1c01      	adds	r1, r0, #0
  33d3fc:	4640      	mov	r0, r8
  33d3fe:	f741 eec6 	blx	27f18c <_stack+0x1ff18c>
  33d402:	1c29      	adds	r1, r5, #0
  33d404:	f741 ee56 	blx	27f0b4 <_stack+0x1ff0b4>
  33d408:	4958      	ldr	r1, [pc, #352]	(33d56c <_ZN3Car4stepEv+0x3b0>)
  33d40a:	f741 ee54 	blx	27f0b4 <_stack+0x1ff0b4>
  33d40e:	9901      	ldr	r1, [sp, #4]
  33d410:	4682      	mov	sl, r0
  33d412:	4648      	mov	r0, r9
  33d414:	f741 eeba 	blx	27f18c <_stack+0x1ff18c>
  33d418:	4953      	ldr	r1, [pc, #332]	(33d568 <_ZN3Car4stepEv+0x3ac>)
  33d41a:	f741 ee4c 	blx	27f0b4 <_stack+0x1ff0b4>
  33d41e:	6bb9      	ldr	r1, [r7, #56]
  33d420:	f741 eddc 	blx	27efdc <_stack+0x1fefdc>
  33d424:	4641      	mov	r1, r8
  33d426:	f741 eeb2 	blx	27f18c <_stack+0x1ff18c>
  33d42a:	1c29      	adds	r1, r5, #0
  33d42c:	f741 ee42 	blx	27f0b4 <_stack+0x1ff0b4>
  33d430:	494e      	ldr	r1, [pc, #312]	(33d56c <_ZN3Car4stepEv+0x3b0>)
  33d432:	f741 ee40 	blx	27f0b4 <_stack+0x1ff0b4>
  33d436:	1c01      	adds	r1, r0, #0
  33d438:	6bf8      	ldr	r0, [r7, #60]
  33d43a:	f741 edd0 	blx	27efdc <_stack+0x1fefdc>
  33d43e:	63f8      	str	r0, [r7, #60]
  33d440:	59a5      	ldr	r5, [r4, r6]
  33d442:	9903      	ldr	r1, [sp, #12]
  33d444:	3548      	adds	r5, #72
  33d446:	6be8      	ldr	r0, [r5, #60]
  33d448:	f741 edc8 	blx	27efdc <_stack+0x1fefdc>
  33d44c:	63e8      	str	r0, [r5, #60]
  33d44e:	59a5      	ldr	r5, [r4, r6]
  33d450:	9904      	ldr	r1, [sp, #16]
  33d452:	3590      	adds	r5, #144
  33d454:	6be8      	ldr	r0, [r5, #60]
  33d456:	f741 edc2 	blx	27efdc <_stack+0x1fefdc>
  33d45a:	63e8      	str	r0, [r5, #60]
  33d45c:	59a5      	ldr	r5, [r4, r6]
  33d45e:	4651      	mov	r1, sl
  33d460:	35d8      	adds	r5, #216
  33d462:	6be8      	ldr	r0, [r5, #60]
  33d464:	f741 edba 	blx	27efdc <_stack+0x1fefdc>
  33d468:	63e8      	str	r0, [r5, #60]
  33d46a:	59a6      	ldr	r6, [r4, r6]
  33d46c:	465b      	mov	r3, fp
  33d46e:	58e5      	ldr	r5, [r4, r3]
  33d470:	2180      	movs	r1, #128
  33d472:	6bf7      	ldr	r7, [r6, #60]
  33d474:	0609      	lsls	r1, r1, #24
  33d476:	186d      	adds	r5, r5, r1
  33d478:	1c28      	adds	r0, r5, #0
  33d47a:	1c39      	adds	r1, r7, #0
  33d47c:	f741 e9dc 	blx	27e838 <_stack+0x1fe838>
  33d480:	2800      	cmp	r0, #0
  33d482:	d101      	bne.n	33d488 <_ZN3Car4stepEv+0x2cc>
  33d484:	f000 fce3 	bl	33de4e <_ZN3Car4stepEv+0xc92>
  33d488:	23f0      	movs	r3, #240
  33d48a:	58e7      	ldr	r7, [r4, r3]
  33d48c:	1c28      	adds	r0, r5, #0
  33d48e:	1c39      	adds	r1, r7, #0
  33d490:	f741 eba6 	blx	27ebe0 <_stack+0x1febe0>
  33d494:	2800      	cmp	r0, #0
  33d496:	d101      	bne.n	33d49c <_ZN3Car4stepEv+0x2e0>
  33d498:	f000 fcd6 	bl	33de48 <_ZN3Car4stepEv+0xc8c>
  33d49c:	63f5      	str	r5, [r6, #60]
  33d49e:	2388      	movs	r3, #136
  33d4a0:	58e6      	ldr	r6, [r4, r3]
  33d4a2:	23f4      	movs	r3, #244
  33d4a4:	58e5      	ldr	r5, [r4, r3]
  33d4a6:	3648      	adds	r6, #72
  33d4a8:	2280      	movs	r2, #128
  33d4aa:	6bf7      	ldr	r7, [r6, #60]
  33d4ac:	0612      	lsls	r2, r2, #24
  33d4ae:	18ad      	adds	r5, r5, r2
  33d4b0:	1c28      	adds	r0, r5, #0
  33d4b2:	1c39      	adds	r1, r7, #0
  33d4b4:	f741 e9c0 	blx	27e838 <_stack+0x1fe838>
  33d4b8:	2800      	cmp	r0, #0
  33d4ba:	d101      	bne.n	33d4c0 <_ZN3Car4stepEv+0x304>
  33d4bc:	f000 fcb8 	bl	33de30 <_ZN3Car4stepEv+0xc74>
  33d4c0:	23f0      	movs	r3, #240
  33d4c2:	58e7      	ldr	r7, [r4, r3]
  33d4c4:	1c28      	adds	r0, r5, #0
  33d4c6:	1c39      	adds	r1, r7, #0
  33d4c8:	f741 eb8a 	blx	27ebe0 <_stack+0x1febe0>
  33d4cc:	2800      	cmp	r0, #0
  33d4ce:	d101      	bne.n	33d4d4 <_ZN3Car4stepEv+0x318>
  33d4d0:	f000 fcab 	bl	33de2a <_ZN3Car4stepEv+0xc6e>
  33d4d4:	63f5      	str	r5, [r6, #60]
  33d4d6:	2388      	movs	r3, #136
  33d4d8:	58e6      	ldr	r6, [r4, r3]
  33d4da:	23f4      	movs	r3, #244
  33d4dc:	58e5      	ldr	r5, [r4, r3]
  33d4de:	3690      	adds	r6, #144
  33d4e0:	2380      	movs	r3, #128
  33d4e2:	6bf7      	ldr	r7, [r6, #60]
  33d4e4:	061b      	lsls	r3, r3, #24
  33d4e6:	18ed      	adds	r5, r5, r3
  33d4e8:	1c28      	adds	r0, r5, #0
  33d4ea:	1c39      	adds	r1, r7, #0
  33d4ec:	f741 e9a4 	blx	27e838 <_stack+0x1fe838>
  33d4f0:	2800      	cmp	r0, #0
  33d4f2:	d101      	bne.n	33d4f8 <_ZN3Car4stepEv+0x33c>
  33d4f4:	f000 fc8d 	bl	33de12 <_ZN3Car4stepEv+0xc56>
  33d4f8:	23f0      	movs	r3, #240
  33d4fa:	58e7      	ldr	r7, [r4, r3]
  33d4fc:	1c28      	adds	r0, r5, #0
  33d4fe:	1c39      	adds	r1, r7, #0
  33d500:	f741 eb6e 	blx	27ebe0 <_stack+0x1febe0>
  33d504:	2800      	cmp	r0, #0
  33d506:	d101      	bne.n	33d50c <_ZN3Car4stepEv+0x350>
  33d508:	f000 fc80 	bl	33de0c <_ZN3Car4stepEv+0xc50>
  33d50c:	63f5      	str	r5, [r6, #60]
  33d50e:	2388      	movs	r3, #136
  33d510:	58e6      	ldr	r6, [r4, r3]
  33d512:	23f4      	movs	r3, #244
  33d514:	58e5      	ldr	r5, [r4, r3]
  33d516:	36d8      	adds	r6, #216
  33d518:	2180      	movs	r1, #128
  33d51a:	6bf7      	ldr	r7, [r6, #60]
  33d51c:	0609      	lsls	r1, r1, #24
  33d51e:	186d      	adds	r5, r5, r1
  33d520:	1c28      	adds	r0, r5, #0
  33d522:	1c39      	adds	r1, r7, #0
  33d524:	f741 e988 	blx	27e838 <_stack+0x1fe838>
  33d528:	2800      	cmp	r0, #0
  33d52a:	d101      	bne.n	33d530 <_ZN3Car4stepEv+0x374>
  33d52c:	f000 fc62 	bl	33ddf4 <_ZN3Car4stepEv+0xc38>
  33d530:	23f0      	movs	r3, #240
  33d532:	58e7      	ldr	r7, [r4, r3]
  33d534:	1c28      	adds	r0, r5, #0
  33d536:	1c39      	adds	r1, r7, #0
  33d538:	f741 eb52 	blx	27ebe0 <_stack+0x1febe0>
  33d53c:	2800      	cmp	r0, #0
  33d53e:	d101      	bne.n	33d544 <_ZN3Car4stepEv+0x388>
  33d540:	f000 fc55 	bl	33ddee <_ZN3Car4stepEv+0xc32>
  33d544:	e014      	b.n	33d570 <_ZN3Car4stepEv+0x3b4>
  33d546:	46c0      	nop			(mov r8, r8)
  33d548:	c2652ee0 	.word	0xc2652ee0
  33d54c:	3c8efa35 	.word	0x3c8efa35
  33d550:	44c80000 	.word	0x44c80000
  33d554:	411ccccd 	.word	0x411ccccd
  33d558:	40a00000 	.word	0x40a00000
  33d55c:	459c4000 	.word	0x459c4000
  33d560:	4a1c4000 	.word	0x4a1c4000
  33d564:	39a3d70a 	.word	0x39a3d70a
  33d568:	c11ccccd 	.word	0xc11ccccd
  33d56c:	40400000 	.word	0x40400000
  33d570:	63f5      	str	r5, [r6, #60]
  33d572:	6920      	ldr	r0, [r4, #16]
  33d574:	2588      	movs	r5, #136
  33d576:	5962      	ldr	r2, [r4, r5]
  33d578:	6803      	ldr	r3, [r0, #0]
  33d57a:	4690      	mov	r8, r2
  33d57c:	6b9b      	ldr	r3, [r3, #56]
  33d57e:	4798      	blx	r3
  33d580:	5963      	ldr	r3, [r4, r5]
  33d582:	1c07      	adds	r7, r0, #0
  33d584:	6a39      	ldr	r1, [r7, #32]
  33d586:	6bde      	ldr	r6, [r3, #60]
  33d588:	3348      	adds	r3, #72
  33d58a:	469a      	mov	sl, r3
  33d58c:	1c30      	adds	r0, r6, #0
  33d58e:	f741 edfe 	blx	27f18c <_stack+0x1ff18c>
  33d592:	4643      	mov	r3, r8
  33d594:	68d9      	ldr	r1, [r3, #12]
  33d596:	f741 ed22 	blx	27efdc <_stack+0x1fefdc>
  33d59a:	4652      	mov	r2, sl
  33d59c:	68d1      	ldr	r1, [r2, #12]
  33d59e:	f741 ed1e 	blx	27efdc <_stack+0x1fefdc>
  33d5a2:	6a79      	ldr	r1, [r7, #36]
  33d5a4:	4683      	mov	fp, r0
  33d5a6:	1c30      	adds	r0, r6, #0
  33d5a8:	f741 edf0 	blx	27f18c <_stack+0x1ff18c>
  33d5ac:	4643      	mov	r3, r8
  33d5ae:	6919      	ldr	r1, [r3, #16]
  33d5b0:	f741 ed14 	blx	27efdc <_stack+0x1fefdc>
  33d5b4:	4652      	mov	r2, sl
  33d5b6:	6911      	ldr	r1, [r2, #16]
  33d5b8:	f741 ed10 	blx	27efdc <_stack+0x1fefdc>
  33d5bc:	9001      	str	r0, [sp, #4]
  33d5be:	6ab9      	ldr	r1, [r7, #40]
  33d5c0:	1c30      	adds	r0, r6, #0
  33d5c2:	f741 ede4 	blx	27f18c <_stack+0x1ff18c>
  33d5c6:	4643      	mov	r3, r8
  33d5c8:	6959      	ldr	r1, [r3, #20]
  33d5ca:	f741 ed08 	blx	27efdc <_stack+0x1fefdc>
  33d5ce:	4652      	mov	r2, sl
  33d5d0:	6951      	ldr	r1, [r2, #20]
  33d5d2:	f741 ed04 	blx	27efdc <_stack+0x1fefdc>
  33d5d6:	4682      	mov	sl, r0
  33d5d8:	6920      	ldr	r0, [r4, #16]
  33d5da:	6803      	ldr	r3, [r0, #0]
  33d5dc:	6b9b      	ldr	r3, [r3, #56]
  33d5de:	4798      	blx	r3
  33d5e0:	5963      	ldr	r3, [r4, r5]
  33d5e2:	2184      	movs	r1, #132
  33d5e4:	4689      	mov	r9, r1
  33d5e6:	1c1a      	adds	r2, r3, #0
  33d5e8:	444a      	add	r2, r9
  33d5ea:	6817      	ldr	r7, [r2, #0]
  33d5ec:	1c06      	adds	r6, r0, #0
  33d5ee:	6a31      	ldr	r1, [r6, #32]
  33d5f0:	1c38      	adds	r0, r7, #0
  33d5f2:	4698      	mov	r8, r3
  33d5f4:	f741 edca 	blx	27f18c <_stack+0x1ff18c>
  33d5f8:	1c01      	adds	r1, r0, #0
  33d5fa:	4658      	mov	r0, fp
  33d5fc:	f741 ecee 	blx	27efdc <_stack+0x1fefdc>
  33d600:	21fc      	movs	r1, #252
  33d602:	0589      	lsls	r1, r1, #22
  33d604:	f741 edc2 	blx	27f18c <_stack+0x1ff18c>
  33d608:	9002      	str	r0, [sp, #8]
  33d60a:	6a71      	ldr	r1, [r6, #36]
  33d60c:	1c38      	adds	r0, r7, #0
  33d60e:	f741 edbe 	blx	27f18c <_stack+0x1ff18c>
  33d612:	1c01      	adds	r1, r0, #0
  33d614:	9801      	ldr	r0, [sp, #4]
  33d616:	f741 ece2 	blx	27efdc <_stack+0x1fefdc>
  33d61a:	21fc      	movs	r1, #252
  33d61c:	0589      	lsls	r1, r1, #22
  33d61e:	f741 edb6 	blx	27f18c <_stack+0x1ff18c>
  33d622:	9001      	str	r0, [sp, #4]
  33d624:	6ab1      	ldr	r1, [r6, #40]
  33d626:	1c38      	adds	r0, r7, #0
  33d628:	f741 edb0 	blx	27f18c <_stack+0x1ff18c>
  33d62c:	1c01      	adds	r1, r0, #0
  33d62e:	4650      	mov	r0, sl
  33d630:	f741 ecd4 	blx	27efdc <_stack+0x1fefdc>
  33d634:	21fc      	movs	r1, #252
  33d636:	0589      	lsls	r1, r1, #22
  33d638:	f741 eda8 	blx	27f18c <_stack+0x1ff18c>
  33d63c:	9003      	str	r0, [sp, #12]
  33d63e:	6920      	ldr	r0, [r4, #16]
  33d640:	2390      	movs	r3, #144
  33d642:	4498      	add	r8, r3
  33d644:	6803      	ldr	r3, [r0, #0]
  33d646:	6b9b      	ldr	r3, [r3, #56]
  33d648:	4798      	blx	r3
  33d64a:	5963      	ldr	r3, [r4, r5]
  33d64c:	1c07      	adds	r7, r0, #0
  33d64e:	6a39      	ldr	r1, [r7, #32]
  33d650:	1c1a      	adds	r2, r3, #0
  33d652:	3290      	adds	r2, #144
  33d654:	6bd6      	ldr	r6, [r2, #60]
  33d656:	33d8      	adds	r3, #216
  33d658:	469a      	mov	sl, r3
  33d65a:	1c30      	adds	r0, r6, #0
  33d65c:	f741 ed96 	blx	27f18c <_stack+0x1ff18c>
  33d660:	4642      	mov	r2, r8
  33d662:	68d1      	ldr	r1, [r2, #12]
  33d664:	f741 ecba 	blx	27efdc <_stack+0x1fefdc>
  33d668:	4653      	mov	r3, sl
  33d66a:	68d9      	ldr	r1, [r3, #12]
  33d66c:	f741 ecb6 	blx	27efdc <_stack+0x1fefdc>
  33d670:	9004      	str	r0, [sp, #16]
  33d672:	6a79      	ldr	r1, [r7, #36]
  33d674:	1c30      	adds	r0, r6, #0
  33d676:	f741 ed8a 	blx	27f18c <_stack+0x1ff18c>
  33d67a:	4642      	mov	r2, r8
  33d67c:	6911      	ldr	r1, [r2, #16]
  33d67e:	f741 ecae 	blx	27efdc <_stack+0x1fefdc>
  33d682:	4653      	mov	r3, sl
  33d684:	6919      	ldr	r1, [r3, #16]
  33d686:	f741 ecaa 	blx	27efdc <_stack+0x1fefdc>
  33d68a:	6ab9      	ldr	r1, [r7, #40]
  33d68c:	4683      	mov	fp, r0
  33d68e:	1c30      	adds	r0, r6, #0
  33d690:	f741 ed7c 	blx	27f18c <_stack+0x1ff18c>
  33d694:	4642      	mov	r2, r8
  33d696:	6951      	ldr	r1, [r2, #20]
  33d698:	f741 eca0 	blx	27efdc <_stack+0x1fefdc>
  33d69c:	4653      	mov	r3, sl
  33d69e:	6959      	ldr	r1, [r3, #20]
  33d6a0:	f741 ec9c 	blx	27efdc <_stack+0x1fefdc>
  33d6a4:	4680      	mov	r8, r0
  33d6a6:	6920      	ldr	r0, [r4, #16]
  33d6a8:	6803      	ldr	r3, [r0, #0]
  33d6aa:	6b9b      	ldr	r3, [r3, #56]
  33d6ac:	4798      	blx	r3
  33d6ae:	5963      	ldr	r3, [r4, r5]
  33d6b0:	1c07      	adds	r7, r0, #0
  33d6b2:	6a79      	ldr	r1, [r7, #36]
  33d6b4:	33d8      	adds	r3, #216
  33d6b6:	6bde      	ldr	r6, [r3, #60]
  33d6b8:	1c30      	adds	r0, r6, #0
  33d6ba:	f741 ed68 	blx	27f18c <_stack+0x1ff18c>
  33d6be:	1c01      	adds	r1, r0, #0
  33d6c0:	4658      	mov	r0, fp
  33d6c2:	f741 ec8c 	blx	27efdc <_stack+0x1fefdc>
  33d6c6:	21fc      	movs	r1, #252
  33d6c8:	0589      	lsls	r1, r1, #22
  33d6ca:	f741 ed60 	blx	27f18c <_stack+0x1ff18c>
  33d6ce:	1c01      	adds	r1, r0, #0
  33d6d0:	9801      	ldr	r0, [sp, #4]
  33d6d2:	f741 e8e8 	blx	27e8a4 <_stack+0x1fe8a4>
  33d6d6:	6ab9      	ldr	r1, [r7, #40]
  33d6d8:	4682      	mov	sl, r0
  33d6da:	1c30      	adds	r0, r6, #0
  33d6dc:	f741 ed56 	blx	27f18c <_stack+0x1ff18c>
  33d6e0:	1c01      	adds	r1, r0, #0
  33d6e2:	4640      	mov	r0, r8
  33d6e4:	f741 ec7a 	blx	27efdc <_stack+0x1fefdc>
  33d6e8:	21fc      	movs	r1, #252
  33d6ea:	0589      	lsls	r1, r1, #22
  33d6ec:	f741 ed4e 	blx	27f18c <_stack+0x1ff18c>
  33d6f0:	1c01      	adds	r1, r0, #0
  33d6f2:	9803      	ldr	r0, [sp, #12]
  33d6f4:	f741 e8d6 	blx	27e8a4 <_stack+0x1fe8a4>
  33d6f8:	4669      	mov	r1, sp
  33d6fa:	31ec      	adds	r1, #236
  33d6fc:	9101      	str	r1, [sp, #4]
  33d6fe:	6a39      	ldr	r1, [r7, #32]
  33d700:	4680      	mov	r8, r0
  33d702:	1c30      	adds	r0, r6, #0
  33d704:	f741 ed42 	blx	27f18c <_stack+0x1ff18c>
  33d708:	1c01      	adds	r1, r0, #0
  33d70a:	9804      	ldr	r0, [sp, #16]
  33d70c:	f741 ec66 	blx	27efdc <_stack+0x1fefdc>
  33d710:	21fc      	movs	r1, #252
  33d712:	0589      	lsls	r1, r1, #22
  33d714:	f741 ed3a 	blx	27f18c <_stack+0x1ff18c>
  33d718:	1c01      	adds	r1, r0, #0
  33d71a:	9802      	ldr	r0, [sp, #8]
  33d71c:	f741 e8c2 	blx	27e8a4 <_stack+0x1fe8a4>
  33d720:	9a01      	ldr	r2, [sp, #4]
  33d722:	4641      	mov	r1, r8
  33d724:	4653      	mov	r3, sl
  33d726:	6053      	str	r3, [r2, #4]
  33d728:	6091      	str	r1, [r2, #8]
  33d72a:	903b      	str	r0, [sp, #236]
  33d72c:	1c10      	adds	r0, r2, #0
  33d72e:	f752 fba3 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33d732:	5963      	ldr	r3, [r4, r5]
  33d734:	6920      	ldr	r0, [r4, #16]
  33d736:	3348      	adds	r3, #72
  33d738:	4698      	mov	r8, r3
  33d73a:	6803      	ldr	r3, [r0, #0]
  33d73c:	6b9b      	ldr	r3, [r3, #56]
  33d73e:	4798      	blx	r3
  33d740:	5963      	ldr	r3, [r4, r5]
  33d742:	464a      	mov	r2, r9
  33d744:	1c07      	adds	r7, r0, #0
  33d746:	589e      	ldr	r6, [r3, r2]
  33d748:	6a39      	ldr	r1, [r7, #32]
  33d74a:	33d8      	adds	r3, #216
  33d74c:	1c30      	adds	r0, r6, #0
  33d74e:	469a      	mov	sl, r3
  33d750:	f741 ed1c 	blx	27f18c <_stack+0x1ff18c>
  33d754:	4643      	mov	r3, r8
  33d756:	68d9      	ldr	r1, [r3, #12]
  33d758:	f741 ec40 	blx	27efdc <_stack+0x1fefdc>
  33d75c:	4652      	mov	r2, sl
  33d75e:	68d1      	ldr	r1, [r2, #12]
  33d760:	f741 ec3c 	blx	27efdc <_stack+0x1fefdc>
  33d764:	6a79      	ldr	r1, [r7, #36]
  33d766:	4681      	mov	r9, r0
  33d768:	1c30      	adds	r0, r6, #0
  33d76a:	f741 ed10 	blx	27f18c <_stack+0x1ff18c>
  33d76e:	4643      	mov	r3, r8
  33d770:	6919      	ldr	r1, [r3, #16]
  33d772:	f741 ec34 	blx	27efdc <_stack+0x1fefdc>
  33d776:	4652      	mov	r2, sl
  33d778:	6911      	ldr	r1, [r2, #16]
  33d77a:	f741 ec30 	blx	27efdc <_stack+0x1fefdc>
  33d77e:	6ab9      	ldr	r1, [r7, #40]
  33d780:	4683      	mov	fp, r0
  33d782:	1c30      	adds	r0, r6, #0
  33d784:	f741 ed02 	blx	27f18c <_stack+0x1ff18c>
  33d788:	4643      	mov	r3, r8
  33d78a:	6959      	ldr	r1, [r3, #20]
  33d78c:	f741 ec26 	blx	27efdc <_stack+0x1fefdc>
  33d790:	4652      	mov	r2, sl
  33d792:	6951      	ldr	r1, [r2, #20]
  33d794:	f741 ec22 	blx	27efdc <_stack+0x1fefdc>
  33d798:	4682      	mov	sl, r0
  33d79a:	6920      	ldr	r0, [r4, #16]
  33d79c:	6803      	ldr	r3, [r0, #0]
  33d79e:	6b9b      	ldr	r3, [r3, #56]
  33d7a0:	4798      	blx	r3
  33d7a2:	5966      	ldr	r6, [r4, r5]
  33d7a4:	4680      	mov	r8, r0
  33d7a6:	1c33      	adds	r3, r6, #0
  33d7a8:	33d8      	adds	r3, #216
  33d7aa:	6bdf      	ldr	r7, [r3, #60]
  33d7ac:	4643      	mov	r3, r8
  33d7ae:	6a19      	ldr	r1, [r3, #32]
  33d7b0:	1c38      	adds	r0, r7, #0
  33d7b2:	f741 ecec 	blx	27f18c <_stack+0x1ff18c>
  33d7b6:	1c01      	adds	r1, r0, #0
  33d7b8:	4648      	mov	r0, r9
  33d7ba:	f741 ec10 	blx	27efdc <_stack+0x1fefdc>
  33d7be:	21fc      	movs	r1, #252
  33d7c0:	0589      	lsls	r1, r1, #22
  33d7c2:	f741 ece4 	blx	27f18c <_stack+0x1ff18c>
  33d7c6:	4642      	mov	r2, r8
  33d7c8:	9002      	str	r0, [sp, #8]
  33d7ca:	6a51      	ldr	r1, [r2, #36]
  33d7cc:	1c38      	adds	r0, r7, #0
  33d7ce:	f741 ecde 	blx	27f18c <_stack+0x1ff18c>
  33d7d2:	1c01      	adds	r1, r0, #0
  33d7d4:	4658      	mov	r0, fp
  33d7d6:	f741 ec02 	blx	27efdc <_stack+0x1fefdc>
  33d7da:	21fc      	movs	r1, #252
  33d7dc:	0589      	lsls	r1, r1, #22
  33d7de:	f741 ecd6 	blx	27f18c <_stack+0x1ff18c>
  33d7e2:	4643      	mov	r3, r8
  33d7e4:	9003      	str	r0, [sp, #12]
  33d7e6:	6a99      	ldr	r1, [r3, #40]
  33d7e8:	1c38      	adds	r0, r7, #0
  33d7ea:	f741 ecd0 	blx	27f18c <_stack+0x1ff18c>
  33d7ee:	1c01      	adds	r1, r0, #0
  33d7f0:	4650      	mov	r0, sl
  33d7f2:	f741 ebf4 	blx	27efdc <_stack+0x1fefdc>
  33d7f6:	21fc      	movs	r1, #252
  33d7f8:	0589      	lsls	r1, r1, #22
  33d7fa:	f741 ecc8 	blx	27f18c <_stack+0x1ff18c>
  33d7fe:	4683      	mov	fp, r0
  33d800:	6920      	ldr	r0, [r4, #16]
  33d802:	6803      	ldr	r3, [r0, #0]
  33d804:	6b9b      	ldr	r3, [r3, #56]
  33d806:	4798      	blx	r3
  33d808:	5963      	ldr	r3, [r4, r5]
  33d80a:	4680      	mov	r8, r0
  33d80c:	4642      	mov	r2, r8
  33d80e:	6bdf      	ldr	r7, [r3, #60]
  33d810:	6a11      	ldr	r1, [r2, #32]
  33d812:	3390      	adds	r3, #144
  33d814:	1c38      	adds	r0, r7, #0
  33d816:	469a      	mov	sl, r3
  33d818:	f741 ecb8 	blx	27f18c <_stack+0x1ff18c>
  33d81c:	68f1      	ldr	r1, [r6, #12]
  33d81e:	f741 ebde 	blx	27efdc <_stack+0x1fefdc>
  33d822:	4653      	mov	r3, sl
  33d824:	68d9      	ldr	r1, [r3, #12]
  33d826:	f741 ebda 	blx	27efdc <_stack+0x1fefdc>
  33d82a:	4642      	mov	r2, r8
  33d82c:	9004      	str	r0, [sp, #16]
  33d82e:	6a51      	ldr	r1, [r2, #36]
  33d830:	1c38      	adds	r0, r7, #0
  33d832:	f741 ecac 	blx	27f18c <_stack+0x1ff18c>
  33d836:	6931      	ldr	r1, [r6, #16]
  33d838:	f741 ebd0 	blx	27efdc <_stack+0x1fefdc>
  33d83c:	4653      	mov	r3, sl
  33d83e:	6919      	ldr	r1, [r3, #16]
  33d840:	f741 ebcc 	blx	27efdc <_stack+0x1fefdc>
  33d844:	4642      	mov	r2, r8
  33d846:	6a91      	ldr	r1, [r2, #40]
  33d848:	4681      	mov	r9, r0
  33d84a:	1c38      	adds	r0, r7, #0
  33d84c:	f741 ec9e 	blx	27f18c <_stack+0x1ff18c>
  33d850:	6971      	ldr	r1, [r6, #20]
  33d852:	f741 ebc4 	blx	27efdc <_stack+0x1fefdc>
  33d856:	4653      	mov	r3, sl
  33d858:	6959      	ldr	r1, [r3, #20]
  33d85a:	f741 ebc0 	blx	27efdc <_stack+0x1fefdc>
  33d85e:	4680      	mov	r8, r0
  33d860:	6920      	ldr	r0, [r4, #16]
  33d862:	6803      	ldr	r3, [r0, #0]
  33d864:	6b9b      	ldr	r3, [r3, #56]
  33d866:	4798      	blx	r3
  33d868:	5963      	ldr	r3, [r4, r5]
  33d86a:	1c07      	adds	r7, r0, #0
  33d86c:	6a79      	ldr	r1, [r7, #36]
  33d86e:	3390      	adds	r3, #144
  33d870:	6bde      	ldr	r6, [r3, #60]
  33d872:	1c30      	adds	r0, r6, #0
  33d874:	f741 ec8a 	blx	27f18c <_stack+0x1ff18c>
  33d878:	1c01      	adds	r1, r0, #0
  33d87a:	4648      	mov	r0, r9
  33d87c:	f741 ebae 	blx	27efdc <_stack+0x1fefdc>
  33d880:	21fc      	movs	r1, #252
  33d882:	0589      	lsls	r1, r1, #22
  33d884:	f741 ec82 	blx	27f18c <_stack+0x1ff18c>
  33d888:	1c01      	adds	r1, r0, #0
  33d88a:	9803      	ldr	r0, [sp, #12]
  33d88c:	f741 e80a 	blx	27e8a4 <_stack+0x1fe8a4>
  33d890:	6ab9      	ldr	r1, [r7, #40]
  33d892:	4681      	mov	r9, r0
  33d894:	1c30      	adds	r0, r6, #0
  33d896:	f741 ec7a 	blx	27f18c <_stack+0x1ff18c>
  33d89a:	1c01      	adds	r1, r0, #0
  33d89c:	4640      	mov	r0, r8
  33d89e:	f741 eb9e 	blx	27efdc <_stack+0x1fefdc>
  33d8a2:	21fc      	movs	r1, #252
  33d8a4:	0589      	lsls	r1, r1, #22
  33d8a6:	f741 ec72 	blx	27f18c <_stack+0x1ff18c>
  33d8aa:	1c01      	adds	r1, r0, #0
  33d8ac:	4658      	mov	r0, fp
  33d8ae:	f740 effa 	blx	27e8a4 <_stack+0x1fe8a4>
  33d8b2:	a938      	add	r1, sp, #224
  33d8b4:	4682      	mov	sl, r0
  33d8b6:	4688      	mov	r8, r1
  33d8b8:	1c30      	adds	r0, r6, #0
  33d8ba:	6a39      	ldr	r1, [r7, #32]
  33d8bc:	f741 ec66 	blx	27f18c <_stack+0x1ff18c>
  33d8c0:	1c01      	adds	r1, r0, #0
  33d8c2:	9804      	ldr	r0, [sp, #16]
  33d8c4:	f741 eb8a 	blx	27efdc <_stack+0x1fefdc>
  33d8c8:	21fc      	movs	r1, #252
  33d8ca:	0589      	lsls	r1, r1, #22
  33d8cc:	f741 ec5e 	blx	27f18c <_stack+0x1ff18c>
  33d8d0:	1c01      	adds	r1, r0, #0
  33d8d2:	9802      	ldr	r0, [sp, #8]
  33d8d4:	f740 efe6 	blx	27e8a4 <_stack+0x1fe8a4>
  33d8d8:	464b      	mov	r3, r9
  33d8da:	4642      	mov	r2, r8
  33d8dc:	4651      	mov	r1, sl
  33d8de:	6053      	str	r3, [r2, #4]
  33d8e0:	6091      	str	r1, [r2, #8]
  33d8e2:	9038      	str	r0, [sp, #224]
  33d8e4:	4640      	mov	r0, r8
  33d8e6:	f752 fac7 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33d8ea:	5965      	ldr	r5, [r4, r5]
  33d8ec:	2248      	movs	r2, #72
  33d8ee:	21d8      	movs	r1, #216
  33d8f0:	1952      	adds	r2, r2, r5
  33d8f2:	1949      	adds	r1, r1, r5
  33d8f4:	2390      	movs	r3, #144
  33d8f6:	4689      	mov	r9, r1
  33d8f8:	6928      	ldr	r0, [r5, #16]
  33d8fa:	6911      	ldr	r1, [r2, #16]
  33d8fc:	195b      	adds	r3, r3, r5
  33d8fe:	469b      	mov	fp, r3
  33d900:	4692      	mov	sl, r2
  33d902:	f741 eb6c 	blx	27efdc <_stack+0x1fefdc>
  33d906:	21fc      	movs	r1, #252
  33d908:	0589      	lsls	r1, r1, #22
  33d90a:	f741 ec40 	blx	27f18c <_stack+0x1ff18c>
  33d90e:	464b      	mov	r3, r9
  33d910:	465a      	mov	r2, fp
  33d912:	6919      	ldr	r1, [r3, #16]
  33d914:	1c06      	adds	r6, r0, #0
  33d916:	6910      	ldr	r0, [r2, #16]
  33d918:	f741 eb60 	blx	27efdc <_stack+0x1fefdc>
  33d91c:	21fc      	movs	r1, #252
  33d91e:	0589      	lsls	r1, r1, #22
  33d920:	f741 ec34 	blx	27f18c <_stack+0x1ff18c>
  33d924:	1c01      	adds	r1, r0, #0
  33d926:	1c30      	adds	r0, r6, #0
  33d928:	f740 efbc 	blx	27e8a4 <_stack+0x1fe8a4>
  33d92c:	4652      	mov	r2, sl
  33d92e:	9002      	str	r0, [sp, #8]
  33d930:	6951      	ldr	r1, [r2, #20]
  33d932:	6968      	ldr	r0, [r5, #20]
  33d934:	f741 eb52 	blx	27efdc <_stack+0x1fefdc>
  33d938:	21fc      	movs	r1, #252
  33d93a:	0589      	lsls	r1, r1, #22
  33d93c:	f741 ec26 	blx	27f18c <_stack+0x1ff18c>
  33d940:	464a      	mov	r2, r9
  33d942:	465b      	mov	r3, fp
  33d944:	6951      	ldr	r1, [r2, #20]
  33d946:	1c06      	adds	r6, r0, #0
  33d948:	6958      	ldr	r0, [r3, #20]
  33d94a:	f741 eb48 	blx	27efdc <_stack+0x1fefdc>
  33d94e:	21fc      	movs	r1, #252
  33d950:	0589      	lsls	r1, r1, #22
  33d952:	f741 ec1c 	blx	27f18c <_stack+0x1ff18c>
  33d956:	1c01      	adds	r1, r0, #0
  33d958:	1c30      	adds	r0, r6, #0
  33d95a:	f740 efa4 	blx	27e8a4 <_stack+0x1fe8a4>
  33d95e:	4653      	mov	r3, sl
  33d960:	9003      	str	r0, [sp, #12]
  33d962:	68d9      	ldr	r1, [r3, #12]
  33d964:	68e8      	ldr	r0, [r5, #12]
  33d966:	f741 eb3a 	blx	27efdc <_stack+0x1fefdc>
  33d96a:	21fc      	movs	r1, #252
  33d96c:	0589      	lsls	r1, r1, #22
  33d96e:	f741 ec0e 	blx	27f18c <_stack+0x1ff18c>
  33d972:	464a      	mov	r2, r9
  33d974:	4659      	mov	r1, fp
  33d976:	1c07      	adds	r7, r0, #0
  33d978:	68c8      	ldr	r0, [r1, #12]
  33d97a:	68d1      	ldr	r1, [r2, #12]
  33d97c:	f741 eb2e 	blx	27efdc <_stack+0x1fefdc>
  33d980:	21fc      	movs	r1, #252
  33d982:	0589      	lsls	r1, r1, #22
  33d984:	f741 ec02 	blx	27f18c <_stack+0x1ff18c>
  33d988:	1c01      	adds	r1, r0, #0
  33d98a:	1c38      	adds	r0, r7, #0
  33d98c:	f740 ef8a 	blx	27e8a4 <_stack+0x1fe8a4>
  33d990:	9b02      	ldr	r3, [sp, #8]
  33d992:	9903      	ldr	r1, [sp, #12]
  33d994:	ae35      	add	r6, sp, #212
  33d996:	6073      	str	r3, [r6, #4]
  33d998:	4652      	mov	r2, sl
  33d99a:	464b      	mov	r3, r9
  33d99c:	60b1      	str	r1, [r6, #8]
  33d99e:	9035      	str	r0, [sp, #212]
  33d9a0:	6919      	ldr	r1, [r3, #16]
  33d9a2:	6910      	ldr	r0, [r2, #16]
  33d9a4:	f741 eb1a 	blx	27efdc <_stack+0x1fefdc>
  33d9a8:	21fc      	movs	r1, #252
  33d9aa:	0589      	lsls	r1, r1, #22
  33d9ac:	f741 ebee 	blx	27f18c <_stack+0x1ff18c>
  33d9b0:	465a      	mov	r2, fp
  33d9b2:	6911      	ldr	r1, [r2, #16]
  33d9b4:	1c07      	adds	r7, r0, #0
  33d9b6:	6928      	ldr	r0, [r5, #16]
  33d9b8:	f741 eb10 	blx	27efdc <_stack+0x1fefdc>
  33d9bc:	21fc      	movs	r1, #252
  33d9be:	0589      	lsls	r1, r1, #22
  33d9c0:	f741 ebe4 	blx	27f18c <_stack+0x1ff18c>
  33d9c4:	1c01      	adds	r1, r0, #0
  33d9c6:	1c38      	adds	r0, r7, #0
  33d9c8:	f740 ef6c 	blx	27e8a4 <_stack+0x1fe8a4>
  33d9cc:	464a      	mov	r2, r9
  33d9ce:	4653      	mov	r3, sl
  33d9d0:	9002      	str	r0, [sp, #8]
  33d9d2:	6951      	ldr	r1, [r2, #20]
  33d9d4:	6958      	ldr	r0, [r3, #20]
  33d9d6:	f741 eb02 	blx	27efdc <_stack+0x1fefdc>
  33d9da:	21fc      	movs	r1, #252
  33d9dc:	0589      	lsls	r1, r1, #22
  33d9de:	f741 ebd6 	blx	27f18c <_stack+0x1ff18c>
  33d9e2:	465b      	mov	r3, fp
  33d9e4:	6959      	ldr	r1, [r3, #20]
  33d9e6:	1c07      	adds	r7, r0, #0
  33d9e8:	6968      	ldr	r0, [r5, #20]
  33d9ea:	f741 eaf8 	blx	27efdc <_stack+0x1fefdc>
  33d9ee:	21fc      	movs	r1, #252
  33d9f0:	0589      	lsls	r1, r1, #22
  33d9f2:	f741 ebcc 	blx	27f18c <_stack+0x1ff18c>
  33d9f6:	1c01      	adds	r1, r0, #0
  33d9f8:	1c38      	adds	r0, r7, #0
  33d9fa:	f740 ef54 	blx	27e8a4 <_stack+0x1fe8a4>
  33d9fe:	464a      	mov	r2, r9
  33da00:	9003      	str	r0, [sp, #12]
  33da02:	4651      	mov	r1, sl
  33da04:	68c8      	ldr	r0, [r1, #12]
  33da06:	68d1      	ldr	r1, [r2, #12]
  33da08:	f741 eae8 	blx	27efdc <_stack+0x1fefdc>
  33da0c:	21fc      	movs	r1, #252
  33da0e:	0589      	lsls	r1, r1, #22
  33da10:	f741 ebbc 	blx	27f18c <_stack+0x1ff18c>
  33da14:	465b      	mov	r3, fp
  33da16:	68d9      	ldr	r1, [r3, #12]
  33da18:	4682      	mov	sl, r0
  33da1a:	68e8      	ldr	r0, [r5, #12]
  33da1c:	f741 eade 	blx	27efdc <_stack+0x1fefdc>
  33da20:	21fc      	movs	r1, #252
  33da22:	0589      	lsls	r1, r1, #22
  33da24:	f741 ebb2 	blx	27f18c <_stack+0x1ff18c>
  33da28:	1c01      	adds	r1, r0, #0
  33da2a:	4650      	mov	r0, sl
  33da2c:	f740 ef3a 	blx	27e8a4 <_stack+0x1fe8a4>
  33da30:	9902      	ldr	r1, [sp, #8]
  33da32:	9a03      	ldr	r2, [sp, #12]
  33da34:	af32      	add	r7, sp, #200
  33da36:	6079      	str	r1, [r7, #4]
  33da38:	60ba      	str	r2, [r7, #8]
  33da3a:	9032      	str	r0, [sp, #200]
  33da3c:	1c30      	adds	r0, r6, #0
  33da3e:	f752 fa1b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33da42:	1c38      	adds	r0, r7, #0
  33da44:	f752 fa18 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33da48:	68bb      	ldr	r3, [r7, #8]
  33da4a:	6872      	ldr	r2, [r6, #4]
  33da4c:	68b1      	ldr	r1, [r6, #8]
  33da4e:	469b      	mov	fp, r3
  33da50:	2380      	movs	r3, #128
  33da52:	061b      	lsls	r3, r3, #24
  33da54:	18d0      	adds	r0, r2, r3
  33da56:	4689      	mov	r9, r1
  33da58:	4659      	mov	r1, fp
  33da5a:	f741 eb98 	blx	27f18c <_stack+0x1ff18c>
  33da5e:	6879      	ldr	r1, [r7, #4]
  33da60:	4682      	mov	sl, r0
  33da62:	4648      	mov	r0, r9
  33da64:	f741 eb92 	blx	27f18c <_stack+0x1ff18c>
  33da68:	1c01      	adds	r1, r0, #0
  33da6a:	4650      	mov	r0, sl
  33da6c:	f741 eab6 	blx	27efdc <_stack+0x1fefdc>
  33da70:	2180      	movs	r1, #128
  33da72:	0609      	lsls	r1, r1, #24
  33da74:	902f      	str	r0, [sp, #188]
  33da76:	1c08      	adds	r0, r1, #0
  33da78:	4448      	add	r0, r9
  33da7a:	9932      	ldr	r1, [sp, #200]
  33da7c:	f741 eb86 	blx	27f18c <_stack+0x1ff18c>
  33da80:	9935      	ldr	r1, [sp, #212]
  33da82:	4682      	mov	sl, r0
  33da84:	4658      	mov	r0, fp
  33da86:	f741 eb82 	blx	27f18c <_stack+0x1ff18c>
  33da8a:	1c01      	adds	r1, r0, #0
  33da8c:	4650      	mov	r0, sl
  33da8e:	f741 eaa6 	blx	27efdc <_stack+0x1fefdc>
  33da92:	9a35      	ldr	r2, [sp, #212]
  33da94:	2380      	movs	r3, #128
  33da96:	061b      	lsls	r3, r3, #24
  33da98:	ad2f      	add	r5, sp, #188
  33da9a:	18d1      	adds	r1, r2, r3
  33da9c:	6068      	str	r0, [r5, #4]
  33da9e:	6878      	ldr	r0, [r7, #4]
  33daa0:	f741 eb74 	blx	27f18c <_stack+0x1ff18c>
  33daa4:	9932      	ldr	r1, [sp, #200]
  33daa6:	4682      	mov	sl, r0
  33daa8:	6870      	ldr	r0, [r6, #4]
  33daaa:	f741 eb70 	blx	27f18c <_stack+0x1ff18c>
  33daae:	1c01      	adds	r1, r0, #0
  33dab0:	4650      	mov	r0, sl
  33dab2:	f741 ea94 	blx	27efdc <_stack+0x1fefdc>
  33dab6:	60a8      	str	r0, [r5, #8]
  33dab8:	1c28      	adds	r0, r5, #0
  33daba:	f752 f9dd 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33dabe:	9935      	ldr	r1, [sp, #212]
  33dac0:	983b      	ldr	r0, [sp, #236]
  33dac2:	f741 eb64 	blx	27f18c <_stack+0x1ff18c>
  33dac6:	9901      	ldr	r1, [sp, #4]
  33dac8:	4682      	mov	sl, r0
  33daca:	6848      	ldr	r0, [r1, #4]
  33dacc:	6871      	ldr	r1, [r6, #4]
  33dace:	f741 eb5e 	blx	27f18c <_stack+0x1ff18c>
  33dad2:	1c01      	adds	r1, r0, #0
  33dad4:	4650      	mov	r0, sl
  33dad6:	f741 ea82 	blx	27efdc <_stack+0x1fefdc>
  33dada:	9a01      	ldr	r2, [sp, #4]
  33dadc:	68b1      	ldr	r1, [r6, #8]
  33dade:	4682      	mov	sl, r0
  33dae0:	6890      	ldr	r0, [r2, #8]
  33dae2:	f741 eb54 	blx	27f18c <_stack+0x1ff18c>
  33dae6:	1c01      	adds	r1, r0, #0
  33dae8:	4650      	mov	r0, sl
  33daea:	f741 ea78 	blx	27efdc <_stack+0x1fefdc>
  33daee:	49de      	ldr	r1, [pc, #888]	(33de68 <_ZN3Car4stepEv+0xcac>)
  33daf0:	1c06      	adds	r6, r0, #0
  33daf2:	f741 e876 	blx	27ebe0 <_stack+0x1febe0>
  33daf6:	2800      	cmp	r0, #0
  33daf8:	d000      	beq.n	33dafc <_ZN3Car4stepEv+0x940>
  33dafa:	e176      	b.n	33ddea <_ZN3Car4stepEv+0xc2e>
  33dafc:	21fe      	movs	r1, #254
  33dafe:	1c30      	adds	r0, r6, #0
  33db00:	0589      	lsls	r1, r1, #22
  33db02:	f741 e86e 	blx	27ebe0 <_stack+0x1febe0>
  33db06:	2800      	cmp	r0, #0
  33db08:	d101      	bne.n	33db0e <_ZN3Car4stepEv+0x952>
  33db0a:	26fe      	movs	r6, #254
  33db0c:	05b6      	lsls	r6, r6, #22
  33db0e:	1c30      	adds	r0, r6, #0
  33db10:	f740 eee0 	blx	27e8d4 <_stack+0x1fe8d4>
  33db14:	2380      	movs	r3, #128
  33db16:	061b      	lsls	r3, r3, #24
  33db18:	18c0      	adds	r0, r0, r3
  33db1a:	67e0      	str	r0, [r4, #124]
  33db1c:	9932      	ldr	r1, [sp, #200]
  33db1e:	9838      	ldr	r0, [sp, #224]
  33db20:	f741 eb34 	blx	27f18c <_stack+0x1ff18c>
  33db24:	4641      	mov	r1, r8
  33db26:	1c06      	adds	r6, r0, #0
  33db28:	6848      	ldr	r0, [r1, #4]
  33db2a:	6879      	ldr	r1, [r7, #4]
  33db2c:	f741 eb2e 	blx	27f18c <_stack+0x1ff18c>
  33db30:	1c01      	adds	r1, r0, #0
  33db32:	1c30      	adds	r0, r6, #0
  33db34:	f741 ea52 	blx	27efdc <_stack+0x1fefdc>
  33db38:	4642      	mov	r2, r8
  33db3a:	1c06      	adds	r6, r0, #0
  33db3c:	68b9      	ldr	r1, [r7, #8]
  33db3e:	6890      	ldr	r0, [r2, #8]
  33db40:	f741 eb24 	blx	27f18c <_stack+0x1ff18c>
  33db44:	1c01      	adds	r1, r0, #0
  33db46:	1c30      	adds	r0, r6, #0
  33db48:	f741 ea48 	blx	27efdc <_stack+0x1fefdc>
  33db4c:	49c6      	ldr	r1, [pc, #792]	(33de68 <_ZN3Car4stepEv+0xcac>)
  33db4e:	1c06      	adds	r6, r0, #0
  33db50:	f741 e846 	blx	27ebe0 <_stack+0x1febe0>
  33db54:	2800      	cmp	r0, #0
  33db56:	d100      	bne.n	33db5a <_ZN3Car4stepEv+0x99e>
  33db58:	e1aa      	b.n	33deb0 <_ZN3Car4stepEv+0xcf4>
  33db5a:	4ec3      	ldr	r6, [pc, #780]	(33de68 <_ZN3Car4stepEv+0xcac>)
  33db5c:	1c30      	adds	r0, r6, #0
  33db5e:	f740 eeba 	blx	27e8d4 <_stack+0x1fe8d4>
  33db62:	2380      	movs	r3, #128
  33db64:	50e0      	str	r0, [r4, r3]
  33db66:	9e2f      	ldr	r6, [sp, #188]
  33db68:	993b      	ldr	r1, [sp, #236]
  33db6a:	686f      	ldr	r7, [r5, #4]
  33db6c:	1c30      	adds	r0, r6, #0
  33db6e:	f741 eb0e 	blx	27f18c <_stack+0x1ff18c>
  33db72:	9b01      	ldr	r3, [sp, #4]
  33db74:	4682      	mov	sl, r0
  33db76:	1c38      	adds	r0, r7, #0
  33db78:	6859      	ldr	r1, [r3, #4]
  33db7a:	f741 eb08 	blx	27f18c <_stack+0x1ff18c>
  33db7e:	1c01      	adds	r1, r0, #0
  33db80:	4650      	mov	r0, sl
  33db82:	f741 ea2c 	blx	27efdc <_stack+0x1fefdc>
  33db86:	68ad      	ldr	r5, [r5, #8]
  33db88:	9a01      	ldr	r2, [sp, #4]
  33db8a:	4682      	mov	sl, r0
  33db8c:	1c28      	adds	r0, r5, #0
  33db8e:	6891      	ldr	r1, [r2, #8]
  33db90:	f741 eafc 	blx	27f18c <_stack+0x1ff18c>
  33db94:	1c01      	adds	r1, r0, #0
  33db96:	4650      	mov	r0, sl
  33db98:	f741 ea20 	blx	27efdc <_stack+0x1fefdc>
  33db9c:	2100      	movs	r1, #0
  33db9e:	f741 e820 	blx	27ebe0 <_stack+0x1febe0>
  33dba2:	2800      	cmp	r0, #0
  33dba4:	d004      	beq.n	33dbb0 <_ZN3Car4stepEv+0x9f4>
  33dba6:	6fe3      	ldr	r3, [r4, #124]
  33dba8:	2180      	movs	r1, #128
  33dbaa:	0609      	lsls	r1, r1, #24
  33dbac:	185b      	adds	r3, r3, r1
  33dbae:	67e3      	str	r3, [r4, #124]
  33dbb0:	1c30      	adds	r0, r6, #0
  33dbb2:	9938      	ldr	r1, [sp, #224]
  33dbb4:	f741 eaea 	blx	27f18c <_stack+0x1ff18c>
  33dbb8:	4642      	mov	r2, r8
  33dbba:	6851      	ldr	r1, [r2, #4]
  33dbbc:	1c06      	adds	r6, r0, #0
  33dbbe:	1c38      	adds	r0, r7, #0
  33dbc0:	f741 eae4 	blx	27f18c <_stack+0x1ff18c>
  33dbc4:	1c01      	adds	r1, r0, #0
  33dbc6:	1c30      	adds	r0, r6, #0
  33dbc8:	f741 ea08 	blx	27efdc <_stack+0x1fefdc>
  33dbcc:	4643      	mov	r3, r8
  33dbce:	6899      	ldr	r1, [r3, #8]
  33dbd0:	1c06      	adds	r6, r0, #0
  33dbd2:	1c28      	adds	r0, r5, #0
  33dbd4:	f741 eada 	blx	27f18c <_stack+0x1ff18c>
  33dbd8:	1c01      	adds	r1, r0, #0
  33dbda:	1c30      	adds	r0, r6, #0
  33dbdc:	f741 e9fe 	blx	27efdc <_stack+0x1fefdc>
  33dbe0:	2100      	movs	r1, #0
  33dbe2:	f740 effe 	blx	27ebe0 <_stack+0x1febe0>
  33dbe6:	2800      	cmp	r0, #0
  33dbe8:	d005      	beq.n	33dbf6 <_ZN3Car4stepEv+0xa3a>
  33dbea:	2380      	movs	r3, #128
  33dbec:	58e2      	ldr	r2, [r4, r3]
  33dbee:	2180      	movs	r1, #128
  33dbf0:	0609      	lsls	r1, r1, #24
  33dbf2:	1852      	adds	r2, r2, r1
  33dbf4:	50e2      	str	r2, [r4, r3]
  33dbf6:	6823      	ldr	r3, [r4, #0]
  33dbf8:	2688      	movs	r6, #136
  33dbfa:	1c20      	adds	r0, r4, #0
  33dbfc:	599b      	ldr	r3, [r3, r6]
  33dbfe:	4798      	blx	r3
  33dc00:	2800      	cmp	r0, #0
  33dc02:	d000      	beq.n	33dc06 <_ZN3Car4stepEv+0xa4a>
  33dc04:	e138      	b.n	33de78 <_ZN3Car4stepEv+0xcbc>
  33dc06:	259e      	movs	r5, #158
  33dc08:	00ad      	lsls	r5, r5, #2
  33dc0a:	5967      	ldr	r7, [r4, r5]
  33dc0c:	23a4      	movs	r3, #164
  33dc0e:	59a6      	ldr	r6, [r4, r6]
  33dc10:	683a      	ldr	r2, [r7, #0]
  33dc12:	6bf0      	ldr	r0, [r6, #60]
  33dc14:	58d3      	ldr	r3, [r2, r3]
  33dc16:	469a      	mov	sl, r3
  33dc18:	2384      	movs	r3, #132
  33dc1a:	58f1      	ldr	r1, [r6, r3]
  33dc1c:	f741 e9de 	blx	27efdc <_stack+0x1fefdc>
  33dc20:	1c33      	adds	r3, r6, #0
  33dc22:	3390      	adds	r3, #144
  33dc24:	6bd9      	ldr	r1, [r3, #60]
  33dc26:	36d8      	adds	r6, #216
  33dc28:	f741 e9d8 	blx	27efdc <_stack+0x1fefdc>
  33dc2c:	6bf1      	ldr	r1, [r6, #60]
  33dc2e:	f741 e9d6 	blx	27efdc <_stack+0x1fefdc>
  33dc32:	21fa      	movs	r1, #250
  33dc34:	0589      	lsls	r1, r1, #22
  33dc36:	f741 eaaa 	blx	27f18c <_stack+0x1ff18c>
  33dc3a:	2200      	movs	r2, #0
  33dc3c:	a92c      	add	r1, sp, #176
  33dc3e:	604a      	str	r2, [r1, #4]
  33dc40:	6088      	str	r0, [r1, #8]
  33dc42:	922c      	str	r2, [sp, #176]
  33dc44:	1c38      	adds	r0, r7, #0
  33dc46:	4690      	mov	r8, r2
  33dc48:	47d0      	blx	sl
  33dc4a:	5966      	ldr	r6, [r4, r5]
  33dc4c:	239c      	movs	r3, #156
  33dc4e:	6fe1      	ldr	r1, [r4, #124]
  33dc50:	6832      	ldr	r2, [r6, #0]
  33dc52:	ad16      	add	r5, sp, #88
  33dc54:	1c28      	adds	r0, r5, #0
  33dc56:	58d7      	ldr	r7, [r2, r3]
  33dc58:	2380      	movs	r3, #128
  33dc5a:	061b      	lsls	r3, r3, #24
  33dc5c:	18c9      	adds	r1, r1, r3
  33dc5e:	2380      	movs	r3, #128
  33dc60:	58e2      	ldr	r2, [r4, r3]
  33dc62:	2380      	movs	r3, #128
  33dc64:	061b      	lsls	r3, r3, #24
  33dc66:	18d2      	adds	r2, r2, r3
  33dc68:	4643      	mov	r3, r8
  33dc6a:	f761 fe5d 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  33dc6e:	1c30      	adds	r0, r6, #0
  33dc70:	1c29      	adds	r1, r5, #0
  33dc72:	47b8      	blx	r7
  33dc74:	2384      	movs	r3, #132
  33dc76:	58e3      	ldr	r3, [r4, r3]
  33dc78:	2b00      	cmp	r3, #0
  33dc7a:	dd34      	ble.n	33dce6 <_ZN3Car4stepEv+0xb2a>
  33dc7c:	2100      	movs	r1, #0
  33dc7e:	2288      	movs	r2, #136
  33dc80:	4688      	mov	r8, r1
  33dc82:	468a      	mov	sl, r1
  33dc84:	af26      	add	r7, sp, #152
  33dc86:	4693      	mov	fp, r2
  33dc88:	1c26      	adds	r6, r4, #0
  33dc8a:	465b      	mov	r3, fp
  33dc8c:	58f4      	ldr	r4, [r6, r3]
  33dc8e:	21a4      	movs	r1, #164
  33dc90:	22fc      	movs	r2, #252
  33dc92:	4444      	add	r4, r8
  33dc94:	6825      	ldr	r5, [r4, #0]
  33dc96:	682b      	ldr	r3, [r5, #0]
  33dc98:	585b      	ldr	r3, [r3, r1]
  33dc9a:	9301      	str	r3, [sp, #4]
  33dc9c:	58b0      	ldr	r0, [r6, r2]
  33dc9e:	f740 edc0 	blx	27e820 <_stack+0x1fe820>
  33dca2:	6aa1      	ldr	r1, [r4, #40]
  33dca4:	f741 e99a 	blx	27efdc <_stack+0x1fefdc>
  33dca8:	2100      	movs	r1, #0
  33dcaa:	4681      	mov	r9, r0
  33dcac:	69e0      	ldr	r0, [r4, #28]
  33dcae:	f741 e996 	blx	27efdc <_stack+0x1fefdc>
  33dcb2:	6a21      	ldr	r1, [r4, #32]
  33dcb4:	6078      	str	r0, [r7, #4]
  33dcb6:	4648      	mov	r0, r9
  33dcb8:	f741 e990 	blx	27efdc <_stack+0x1fefdc>
  33dcbc:	2100      	movs	r1, #0
  33dcbe:	4681      	mov	r9, r0
  33dcc0:	69a0      	ldr	r0, [r4, #24]
  33dcc2:	f741 e98c 	blx	27efdc <_stack+0x1fefdc>
  33dcc6:	464b      	mov	r3, r9
  33dcc8:	6038      	str	r0, [r7, #0]
  33dcca:	60bb      	str	r3, [r7, #8]
  33dccc:	1c39      	adds	r1, r7, #0
  33dcce:	9a01      	ldr	r2, [sp, #4]
  33dcd0:	1c28      	adds	r0, r5, #0
  33dcd2:	4790      	blx	r2
  33dcd4:	2301      	movs	r3, #1
  33dcd6:	2284      	movs	r2, #132
  33dcd8:	449a      	add	sl, r3
  33dcda:	58b3      	ldr	r3, [r6, r2]
  33dcdc:	2148      	movs	r1, #72
  33dcde:	4488      	add	r8, r1
  33dce0:	4553      	cmp	r3, sl
  33dce2:	dcd2      	bgt.n	33dc8a <_ZN3Car4stepEv+0xace>
  33dce4:	1c34      	adds	r4, r6, #0
  33dce6:	6823      	ldr	r3, [r4, #0]
  33dce8:	ad23      	add	r5, sp, #140
  33dcea:	1c28      	adds	r0, r5, #0
  33dcec:	6ddb      	ldr	r3, [r3, #92]
  33dcee:	1c21      	adds	r1, r4, #0
  33dcf0:	4798      	blx	r3
  33dcf2:	239b      	movs	r3, #155
  33dcf4:	009b      	lsls	r3, r3, #2
  33dcf6:	58e0      	ldr	r0, [r4, r3]
  33dcf8:	495c      	ldr	r1, [pc, #368]	(33de6c <_ZN3Car4stepEv+0xcb0>)
  33dcfa:	f741 e970 	blx	27efdc <_stack+0x1fefdc>
  33dcfe:	239c      	movs	r3, #156
  33dd00:	60a8      	str	r0, [r5, #8]
  33dd02:	009b      	lsls	r3, r3, #2
  33dd04:	58e0      	ldr	r0, [r4, r3]
  33dd06:	23a4      	movs	r3, #164
  33dd08:	1c29      	adds	r1, r5, #0
  33dd0a:	6802      	ldr	r2, [r0, #0]
  33dd0c:	2500      	movs	r5, #0
  33dd0e:	af0a      	add	r7, sp, #40
  33dd10:	58d3      	ldr	r3, [r2, r3]
  33dd12:	4798      	blx	r3
  33dd14:	69a6      	ldr	r6, [r4, #24]
  33dd16:	aa0e      	add	r2, sp, #56
  33dd18:	4690      	mov	r8, r2
  33dd1a:	6b33      	ldr	r3, [r6, #48]
  33dd1c:	6ad9      	ldr	r1, [r3, #44]
  33dd1e:	6a98      	ldr	r0, [r3, #40]
  33dd20:	6b1b      	ldr	r3, [r3, #48]
  33dd22:	4689      	mov	r9, r1
  33dd24:	6055      	str	r5, [r2, #4]
  33dd26:	9301      	str	r3, [sp, #4]
  33dd28:	23fe      	movs	r3, #254
  33dd2a:	059b      	lsls	r3, r3, #22
  33dd2c:	6095      	str	r5, [r2, #8]
  33dd2e:	60d3      	str	r3, [r2, #12]
  33dd30:	60fb      	str	r3, [r7, #12]
  33dd32:	1c29      	adds	r1, r5, #0
  33dd34:	607d      	str	r5, [r7, #4]
  33dd36:	60bd      	str	r5, [r7, #8]
  33dd38:	469a      	mov	sl, r3
  33dd3a:	950e      	str	r5, [sp, #56]
  33dd3c:	950a      	str	r5, [sp, #40]
  33dd3e:	f741 ea26 	blx	27f18c <_stack+0x1ff18c>
  33dd42:	1c29      	adds	r1, r5, #0
  33dd44:	4683      	mov	fp, r0
  33dd46:	4648      	mov	r0, r9
  33dd48:	f741 ea20 	blx	27f18c <_stack+0x1ff18c>
  33dd4c:	1c01      	adds	r1, r0, #0
  33dd4e:	4658      	mov	r0, fp
  33dd50:	f741 e944 	blx	27efdc <_stack+0x1fefdc>
  33dd54:	1c01      	adds	r1, r0, #0
  33dd56:	9801      	ldr	r0, [sp, #4]
  33dd58:	f741 e940 	blx	27efdc <_stack+0x1fefdc>
  33dd5c:	4942      	ldr	r1, [pc, #264]	(33de68 <_ZN3Car4stepEv+0xcac>)
  33dd5e:	f741 e836 	blx	27edcc <_stack+0x1fedcc>
  33dd62:	2800      	cmp	r0, #0
  33dd64:	d100      	bne.n	33dd68 <_ZN3Car4stepEv+0xbac>
  33dd66:	e0ae      	b.n	33dec6 <_ZN3Car4stepEv+0xd0a>
  33dd68:	aa20      	add	r2, sp, #128
  33dd6a:	4651      	mov	r1, sl
  33dd6c:	6091      	str	r1, [r2, #8]
  33dd6e:	6055      	str	r5, [r2, #4]
  33dd70:	1c38      	adds	r0, r7, #0
  33dd72:	493f      	ldr	r1, [pc, #252]	(33de70 <_ZN3Car4stepEv+0xcb4>)
  33dd74:	9520      	str	r5, [sp, #128]
  33dd76:	f767 f985 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  33dd7a:	6fa0      	ldr	r0, [r4, #120]
  33dd7c:	493d      	ldr	r1, [pc, #244]	(33de74 <_ZN3Car4stepEv+0xcb8>)
  33dd7e:	f741 ea06 	blx	27f18c <_stack+0x1ff18c>
  33dd82:	aa1a      	add	r2, sp, #104
  33dd84:	2300      	movs	r3, #0
  33dd86:	6053      	str	r3, [r2, #4]
  33dd88:	931a      	str	r3, [sp, #104]
  33dd8a:	469a      	mov	sl, r3
  33dd8c:	23fe      	movs	r3, #254
  33dd8e:	059b      	lsls	r3, r3, #22
  33dd90:	1c01      	adds	r1, r0, #0
  33dd92:	6093      	str	r3, [r2, #8]
  33dd94:	4640      	mov	r0, r8
  33dd96:	f767 f975 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  33dd9a:	239c      	movs	r3, #156
  33dd9c:	009b      	lsls	r3, r3, #2
  33dd9e:	58e6      	ldr	r6, [r4, r3]
  33dda0:	239c      	movs	r3, #156
  33dda2:	ad06      	add	r5, sp, #24
  33dda4:	6832      	ldr	r2, [r6, #0]
  33dda6:	1c28      	adds	r0, r5, #0
  33dda8:	1c39      	adds	r1, r7, #0
  33ddaa:	58d3      	ldr	r3, [r2, r3]
  33ddac:	4642      	mov	r2, r8
  33ddae:	4699      	mov	r9, r3
  33ddb0:	f7ce f836 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  33ddb4:	1c30      	adds	r0, r6, #0
  33ddb6:	1c29      	adds	r1, r5, #0
  33ddb8:	47c8      	blx	r9
  33ddba:	2384      	movs	r3, #132
  33ddbc:	58e3      	ldr	r3, [r4, r3]
  33ddbe:	2b00      	cmp	r3, #0
  33ddc0:	dd0c      	ble.n	33dddc <_ZN3Car4stepEv+0xc20>
  33ddc2:	2200      	movs	r2, #0
  33ddc4:	2300      	movs	r3, #0
  33ddc6:	2688      	movs	r6, #136
  33ddc8:	4655      	mov	r5, sl
  33ddca:	2084      	movs	r0, #132
  33ddcc:	59a1      	ldr	r1, [r4, r6]
  33ddce:	3301      	adds	r3, #1
  33ddd0:	1889      	adds	r1, r1, r2
  33ddd2:	624d      	str	r5, [r1, #36]
  33ddd4:	5821      	ldr	r1, [r4, r0]
  33ddd6:	3248      	adds	r2, #72
  33ddd8:	4299      	cmp	r1, r3
  33ddda:	dcf7      	bgt.n	33ddcc <_ZN3Car4stepEv+0xc10>
  33dddc:	b03f      	add	sp, #252
  33ddde:	bc3c      	pop	{r2, r3, r4, r5}
  33dde0:	4690      	mov	r8, r2
  33dde2:	4699      	mov	r9, r3
  33dde4:	46a2      	mov	sl, r4
  33dde6:	46ab      	mov	fp, r5
  33dde8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33ddea:	4e1f      	ldr	r6, [pc, #124]	(33de68 <_ZN3Car4stepEv+0xcac>)
  33ddec:	e68f      	b.n	33db0e <_ZN3Car4stepEv+0x952>
  33ddee:	1c3d      	adds	r5, r7, #0
  33ddf0:	f7ff fbbe 	bl	33d570 <_ZN3Car4stepEv+0x3b4>
  33ddf4:	23f0      	movs	r3, #240
  33ddf6:	1c3d      	adds	r5, r7, #0
  33ddf8:	58e7      	ldr	r7, [r4, r3]
  33ddfa:	1c28      	adds	r0, r5, #0
  33ddfc:	1c39      	adds	r1, r7, #0
  33ddfe:	f740 eef0 	blx	27ebe0 <_stack+0x1febe0>
  33de02:	2800      	cmp	r0, #0
  33de04:	d001      	beq.n	33de0a <_ZN3Car4stepEv+0xc4e>
  33de06:	f7ff fbb3 	bl	33d570 <_ZN3Car4stepEv+0x3b4>
  33de0a:	e7f0      	b.n	33ddee <_ZN3Car4stepEv+0xc32>
  33de0c:	1c3d      	adds	r5, r7, #0
  33de0e:	f7ff fb7d 	bl	33d50c <_ZN3Car4stepEv+0x350>
  33de12:	23f0      	movs	r3, #240
  33de14:	1c3d      	adds	r5, r7, #0
  33de16:	58e7      	ldr	r7, [r4, r3]
  33de18:	1c28      	adds	r0, r5, #0
  33de1a:	1c39      	adds	r1, r7, #0
  33de1c:	f740 eee0 	blx	27ebe0 <_stack+0x1febe0>
  33de20:	2800      	cmp	r0, #0
  33de22:	d001      	beq.n	33de28 <_ZN3Car4stepEv+0xc6c>
  33de24:	f7ff fb72 	bl	33d50c <_ZN3Car4stepEv+0x350>
  33de28:	e7f0      	b.n	33de0c <_ZN3Car4stepEv+0xc50>
  33de2a:	1c3d      	adds	r5, r7, #0
  33de2c:	f7ff fb52 	bl	33d4d4 <_ZN3Car4stepEv+0x318>
  33de30:	23f0      	movs	r3, #240
  33de32:	1c3d      	adds	r5, r7, #0
  33de34:	58e7      	ldr	r7, [r4, r3]
  33de36:	1c28      	adds	r0, r5, #0
  33de38:	1c39      	adds	r1, r7, #0
  33de3a:	f740 eed2 	blx	27ebe0 <_stack+0x1febe0>
  33de3e:	2800      	cmp	r0, #0
  33de40:	d001      	beq.n	33de46 <_ZN3Car4stepEv+0xc8a>
  33de42:	f7ff fb47 	bl	33d4d4 <_ZN3Car4stepEv+0x318>
  33de46:	e7f0      	b.n	33de2a <_ZN3Car4stepEv+0xc6e>
  33de48:	1c3d      	adds	r5, r7, #0
  33de4a:	f7ff fb27 	bl	33d49c <_ZN3Car4stepEv+0x2e0>
  33de4e:	23f0      	movs	r3, #240
  33de50:	1c3d      	adds	r5, r7, #0
  33de52:	58e7      	ldr	r7, [r4, r3]
  33de54:	1c28      	adds	r0, r5, #0
  33de56:	1c39      	adds	r1, r7, #0
  33de58:	f740 eec2 	blx	27ebe0 <_stack+0x1febe0>
  33de5c:	2800      	cmp	r0, #0
  33de5e:	d001      	beq.n	33de64 <_ZN3Car4stepEv+0xca8>
  33de60:	f7ff fb1c 	bl	33d49c <_ZN3Car4stepEv+0x2e0>
  33de64:	e7f0      	b.n	33de48 <_ZN3Car4stepEv+0xc8c>
  33de66:	46c0      	nop			(mov r8, r8)
  33de68:	bf800000 	.word	0xbf800000
  33de6c:	40400000 	.word	0x40400000
  33de70:	40490fdb 	.word	0x40490fdb
  33de74:	3c8efa35 	.word	0x3c8efa35
  33de78:	269e      	movs	r6, #158
  33de7a:	00b6      	lsls	r6, r6, #2
  33de7c:	59a0      	ldr	r0, [r4, r6]
  33de7e:	2500      	movs	r5, #0
  33de80:	a929      	add	r1, sp, #164
  33de82:	6802      	ldr	r2, [r0, #0]
  33de84:	23a4      	movs	r3, #164
  33de86:	58d3      	ldr	r3, [r2, r3]
  33de88:	604d      	str	r5, [r1, #4]
  33de8a:	608d      	str	r5, [r1, #8]
  33de8c:	9529      	str	r5, [sp, #164]
  33de8e:	4798      	blx	r3
  33de90:	59a7      	ldr	r7, [r4, r6]
  33de92:	239c      	movs	r3, #156
  33de94:	ae12      	add	r6, sp, #72
  33de96:	683a      	ldr	r2, [r7, #0]
  33de98:	1c29      	adds	r1, r5, #0
  33de9a:	1c30      	adds	r0, r6, #0
  33de9c:	58d3      	ldr	r3, [r2, r3]
  33de9e:	1c2a      	adds	r2, r5, #0
  33dea0:	4698      	mov	r8, r3
  33dea2:	1c2b      	adds	r3, r5, #0
  33dea4:	f761 fd40 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  33dea8:	1c38      	adds	r0, r7, #0
  33deaa:	1c31      	adds	r1, r6, #0
  33deac:	47c0      	blx	r8
  33deae:	e6e1      	b.n	33dc74 <_ZN3Car4stepEv+0xab8>
  33deb0:	21fe      	movs	r1, #254
  33deb2:	1c30      	adds	r0, r6, #0
  33deb4:	0589      	lsls	r1, r1, #22
  33deb6:	f740 ee94 	blx	27ebe0 <_stack+0x1febe0>
  33deba:	2800      	cmp	r0, #0
  33debc:	d000      	beq.n	33dec0 <_ZN3Car4stepEv+0xd04>
  33debe:	e64d      	b.n	33db5c <_ZN3Car4stepEv+0x9a0>
  33dec0:	26fe      	movs	r6, #254
  33dec2:	05b6      	lsls	r6, r6, #22
  33dec4:	e64a      	b.n	33db5c <_ZN3Car4stepEv+0x9a0>
  33dec6:	6b31      	ldr	r1, [r6, #48]
  33dec8:	aa1d      	add	r2, sp, #116
  33deca:	4653      	mov	r3, sl
  33decc:	3128      	adds	r1, #40
  33dece:	6055      	str	r5, [r2, #4]
  33ded0:	6093      	str	r3, [r2, #8]
  33ded2:	1c38      	adds	r0, r7, #0
  33ded4:	951d      	str	r5, [sp, #116]
  33ded6:	f76a fd4f 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  33deda:	e74e      	b.n	33dd7a <_ZN3Car4stepEv+0xbbe>
