/* _ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE
 * RenderFX::ForceTexturesToVRAM(bool, gameswf::player_context*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49055
 * Address: 0x003b22f1  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49055
 * Status: analysis listing
 */

003b22f0 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE>:
  3b22f0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b22f2:	465f      	mov	r7, fp
  3b22f4:	4656      	mov	r6, sl
  3b22f6:	464d      	mov	r5, r9
  3b22f8:	4644      	mov	r4, r8
  3b22fa:	b4f0      	push	{r4, r5, r6, r7}
  3b22fc:	b09b      	sub	sp, #108
  3b22fe:	466b      	mov	r3, sp
  3b2300:	3354      	adds	r3, #84
  3b2302:	9305      	str	r3, [sp, #20]
  3b2304:	9f05      	ldr	r7, [sp, #20]
  3b2306:	4a52      	ldr	r2, [pc, #328]	(3b2450 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x160>)
  3b2308:	468b      	mov	fp, r1
  3b230a:	4669      	mov	r1, sp
  3b230c:	2300      	movs	r3, #0
  3b230e:	3144      	adds	r1, #68
  3b2310:	60bb      	str	r3, [r7, #8]
  3b2312:	607b      	str	r3, [r7, #4]
  3b2314:	60fb      	str	r3, [r7, #12]
  3b2316:	608b      	str	r3, [r1, #8]
  3b2318:	447a      	add	r2, pc
  3b231a:	9315      	str	r3, [sp, #84]
  3b231c:	9311      	str	r3, [sp, #68]
  3b231e:	ab19      	add	r3, sp, #100
  3b2320:	9204      	str	r2, [sp, #16]
  3b2322:	4699      	mov	r9, r3
  3b2324:	22fe      	movs	r2, #254
  3b2326:	2301      	movs	r3, #1
  3b2328:	0592      	lsls	r2, r2, #22
  3b232a:	425b      	negs	r3, r3
  3b232c:	464f      	mov	r7, r9
  3b232e:	604a      	str	r2, [r1, #4]
  3b2330:	60ca      	str	r2, [r1, #12]
  3b2332:	703b      	strb	r3, [r7, #0]
  3b2334:	707b      	strb	r3, [r7, #1]
  3b2336:	70bb      	strb	r3, [r7, #2]
  3b2338:	70fb      	strb	r3, [r7, #3]
  3b233a:	9106      	str	r1, [sp, #24]
  3b233c:	2300      	movs	r3, #0
  3b233e:	3918      	subs	r1, #24
  3b2340:	920b      	str	r2, [sp, #44]
  3b2342:	9107      	str	r1, [sp, #28]
  3b2344:	930c      	str	r3, [sp, #48]
  3b2346:	930d      	str	r3, [sp, #52]
  3b2348:	930e      	str	r3, [sp, #56]
  3b234a:	9310      	str	r3, [sp, #64]
  3b234c:	610a      	str	r2, [r1, #16]
  3b234e:	465a      	mov	r2, fp
  3b2350:	4682      	mov	sl, r0
  3b2352:	2a00      	cmp	r2, #0
  3b2354:	d100      	bne.n	3b2358 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x68>
  3b2356:	e074      	b.n	3b2442 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x152>
  3b2358:	4659      	mov	r1, fp
  3b235a:	68cb      	ldr	r3, [r1, #12]
  3b235c:	695b      	ldr	r3, [r3, #20]
  3b235e:	2b00      	cmp	r3, #0
  3b2360:	d003      	beq.n	3b236a <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x7a>
  3b2362:	6b58      	ldr	r0, [r3, #52]
  3b2364:	6803      	ldr	r3, [r0, #0]
  3b2366:	689b      	ldr	r3, [r3, #8]
  3b2368:	4798      	blx	r3
  3b236a:	465a      	mov	r2, fp
  3b236c:	6913      	ldr	r3, [r2, #16]
  3b236e:	68db      	ldr	r3, [r3, #12]
  3b2370:	2b00      	cmp	r3, #0
  3b2372:	d003      	beq.n	3b237c <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x8c>
  3b2374:	6b58      	ldr	r0, [r3, #52]
  3b2376:	6803      	ldr	r3, [r0, #0]
  3b2378:	689b      	ldr	r3, [r3, #8]
  3b237a:	4798      	blx	r3
  3b237c:	465f      	mov	r7, fp
  3b237e:	69bb      	ldr	r3, [r7, #24]
  3b2380:	2b00      	cmp	r3, #0
  3b2382:	dd4b      	ble.n	3b241c <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x12c>
  3b2384:	4b33      	ldr	r3, [pc, #204]	(3b2454 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x164>)
  3b2386:	2100      	movs	r1, #0
  3b2388:	22a0      	movs	r2, #160
  3b238a:	9102      	str	r1, [sp, #8]
  3b238c:	4690      	mov	r8, r2
  3b238e:	269c      	movs	r6, #156
  3b2390:	9308      	str	r3, [sp, #32]
  3b2392:	465f      	mov	r7, fp
  3b2394:	9902      	ldr	r1, [sp, #8]
  3b2396:	697b      	ldr	r3, [r7, #20]
  3b2398:	008a      	lsls	r2, r1, #2
  3b239a:	58d2      	ldr	r2, [r2, r3]
  3b239c:	9209      	str	r2, [sp, #36]
  3b239e:	4652      	mov	r2, sl
  3b23a0:	2a00      	cmp	r2, #0
  3b23a2:	d148      	bne.n	3b2436 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x146>
  3b23a4:	9809      	ldr	r0, [sp, #36]
  3b23a6:	f7d5 ff09 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b23aa:	68c4      	ldr	r4, [r0, #12]
  3b23ac:	4647      	mov	r7, r8
  3b23ae:	59e3      	ldr	r3, [r4, r7]
  3b23b0:	2b00      	cmp	r3, #0
  3b23b2:	dd29      	ble.n	3b2408 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x118>
  3b23b4:	4669      	mov	r1, sp
  3b23b6:	3104      	adds	r1, #4
  3b23b8:	2500      	movs	r5, #0
  3b23ba:	9103      	str	r1, [sp, #12]
  3b23bc:	e004      	b.n	3b23c8 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0xd8>
  3b23be:	4642      	mov	r2, r8
  3b23c0:	58a3      	ldr	r3, [r4, r2]
  3b23c2:	3501      	adds	r5, #1
  3b23c4:	429d      	cmp	r5, r3
  3b23c6:	da1f      	bge.n	3b2408 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x118>
  3b23c8:	59a3      	ldr	r3, [r4, r6]
  3b23ca:	00af      	lsls	r7, r5, #2
  3b23cc:	59d8      	ldr	r0, [r3, r7]
  3b23ce:	6803      	ldr	r3, [r0, #0]
  3b23d0:	689b      	ldr	r3, [r3, #8]
  3b23d2:	4798      	blx	r3
  3b23d4:	4652      	mov	r2, sl
  3b23d6:	2a00      	cmp	r2, #0
  3b23d8:	d0f1      	beq.n	3b23be <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0xce>
  3b23da:	9904      	ldr	r1, [sp, #16]
  3b23dc:	9a08      	ldr	r2, [sp, #32]
  3b23de:	3501      	adds	r5, #1
  3b23e0:	588b      	ldr	r3, [r1, r2]
  3b23e2:	59a2      	ldr	r2, [r4, r6]
  3b23e4:	6818      	ldr	r0, [r3, #0]
  3b23e6:	59d2      	ldr	r2, [r2, r7]
  3b23e8:	9f06      	ldr	r7, [sp, #24]
  3b23ea:	6803      	ldr	r3, [r0, #0]
  3b23ec:	9700      	str	r7, [sp, #0]
  3b23ee:	464f      	mov	r7, r9
  3b23f0:	6839      	ldr	r1, [r7, #0]
  3b23f2:	9f03      	ldr	r7, [sp, #12]
  3b23f4:	6039      	str	r1, [r7, #0]
  3b23f6:	2180      	movs	r1, #128
  3b23f8:	585f      	ldr	r7, [r3, r1]
  3b23fa:	9b05      	ldr	r3, [sp, #20]
  3b23fc:	9907      	ldr	r1, [sp, #28]
  3b23fe:	47b8      	blx	r7
  3b2400:	4642      	mov	r2, r8
  3b2402:	58a3      	ldr	r3, [r4, r2]
  3b2404:	429d      	cmp	r5, r3
  3b2406:	dbdf      	blt.n	3b23c8 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0xd8>
  3b2408:	4653      	mov	r3, sl
  3b240a:	2b00      	cmp	r3, #0
  3b240c:	d10d      	bne.n	3b242a <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x13a>
  3b240e:	9f02      	ldr	r7, [sp, #8]
  3b2410:	4659      	mov	r1, fp
  3b2412:	3701      	adds	r7, #1
  3b2414:	9702      	str	r7, [sp, #8]
  3b2416:	698b      	ldr	r3, [r1, #24]
  3b2418:	429f      	cmp	r7, r3
  3b241a:	dbba      	blt.n	3b2392 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0xa2>
  3b241c:	b01b      	add	sp, #108
  3b241e:	bc3c      	pop	{r2, r3, r4, r5}
  3b2420:	4690      	mov	r8, r2
  3b2422:	4699      	mov	r9, r3
  3b2424:	46a2      	mov	sl, r4
  3b2426:	46ab      	mov	fp, r5
  3b2428:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b242a:	9809      	ldr	r0, [sp, #36]
  3b242c:	f7d5 fec6 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b2430:	f7da fcb2 	bl	38cd98 <_ZN7gameswf4root11end_displayEv>
  3b2434:	e7eb      	b.n	3b240e <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x11e>
  3b2436:	9809      	ldr	r0, [sp, #36]
  3b2438:	f7d5 fec0 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b243c:	f7db f984 	bl	38d748 <_ZN7gameswf4root13begin_displayEv>
  3b2440:	e7b0      	b.n	3b23a4 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0xb4>
  3b2442:	4b05      	ldr	r3, [pc, #20]	(3b2458 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x168>)
  3b2444:	9f04      	ldr	r7, [sp, #16]
  3b2446:	58fb      	ldr	r3, [r7, r3]
  3b2448:	681b      	ldr	r3, [r3, #0]
  3b244a:	469b      	mov	fp, r3
  3b244c:	e784      	b.n	3b2358 <_ZN8RenderFX19ForceTexturesToVRAMEbPN7gameswf14player_contextE+0x68>
  3b244e:	46c0      	nop			(mov r8, r8)
  3b2450:	002c186c 	.word	0x002c186c
  3b2454:	000029f0 	.word	0x000029f0
  3b2458:	000034b0 	.word	0x000034b0
