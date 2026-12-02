/* _ZN16TouchScreenWin327onEventERKN6glitch6SEventE
 * TouchScreenWin32::onEvent(glitch::SEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63443
 * Address: 0x00368319  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenWin32
 * Source file candidate: TouchScreenWin32.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63443
 * Status: analysis listing
 */

00368318 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE>:
  368318:	b5f0      	push	{r4, r5, r6, r7, lr}
  36831a:	4657      	mov	r7, sl
  36831c:	4646      	mov	r6, r8
  36831e:	b4c0      	push	{r6, r7}
  368320:	4c2f      	ldr	r4, [pc, #188]	(3683e0 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0xc8>)
  368322:	680b      	ldr	r3, [r1, #0]
  368324:	b083      	sub	sp, #12
  368326:	447c      	add	r4, pc
  368328:	1c06      	adds	r6, r0, #0
  36832a:	1c0d      	adds	r5, r1, #0
  36832c:	2b01      	cmp	r3, #1
  36832e:	d005      	beq.n	36833c <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x24>
  368330:	2000      	movs	r0, #0
  368332:	b003      	add	sp, #12
  368334:	bc0c      	pop	{r2, r3}
  368336:	4690      	mov	r8, r2
  368338:	469a      	mov	sl, r3
  36833a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36833c:	4b29      	ldr	r3, [pc, #164]	(3683e4 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0xcc>)
  36833e:	8909      	ldrh	r1, [r1, #8]
  368340:	89aa      	ldrh	r2, [r5, #12]
  368342:	58e3      	ldr	r3, [r4, r3]
  368344:	466f      	mov	r7, sp
  368346:	80b9      	strh	r1, [r7, #4]
  368348:	3308      	adds	r3, #8
  36834a:	9300      	str	r3, [sp, #0]
  36834c:	4b26      	ldr	r3, [pc, #152]	(3683e8 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0xd0>)
  36834e:	80fa      	strh	r2, [r7, #6]
  368350:	58e3      	ldr	r3, [r4, r3]
  368352:	681b      	ldr	r3, [r3, #0]
  368354:	2b01      	cmp	r3, #1
  368356:	d021      	beq.n	36839c <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x84>
  368358:	696b      	ldr	r3, [r5, #20]
  36835a:	2b03      	cmp	r3, #3
  36835c:	d017      	beq.n	36838e <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x76>
  36835e:	2b06      	cmp	r3, #6
  368360:	d00d      	beq.n	36837e <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x66>
  368362:	2b00      	cmp	r3, #0
  368364:	d1e4      	bne.n	368330 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x18>
  368366:	4b21      	ldr	r3, [pc, #132]	(3683ec <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0xd4>)
  368368:	18e4      	adds	r4, r4, r3
  36836a:	2301      	movs	r3, #1
  36836c:	7323      	strb	r3, [r4, #12]
  36836e:	6833      	ldr	r3, [r6, #0]
  368370:	6a5b      	ldr	r3, [r3, #36]
  368372:	1c30      	adds	r0, r6, #0
  368374:	4669      	mov	r1, sp
  368376:	2200      	movs	r2, #0
  368378:	4798      	blx	r3
  36837a:	2001      	movs	r0, #1
  36837c:	e7d9      	b.n	368332 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x1a>
  36837e:	4b1b      	ldr	r3, [pc, #108]	(3683ec <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0xd4>)
  368380:	18e4      	adds	r4, r4, r3
  368382:	7b23      	ldrb	r3, [r4, #12]
  368384:	2b00      	cmp	r3, #0
  368386:	d0d3      	beq.n	368330 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x18>
  368388:	6833      	ldr	r3, [r6, #0]
  36838a:	6a9b      	ldr	r3, [r3, #40]
  36838c:	e7f1      	b.n	368372 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x5a>
  36838e:	4b17      	ldr	r3, [pc, #92]	(3683ec <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0xd4>)
  368390:	18e4      	adds	r4, r4, r3
  368392:	2300      	movs	r3, #0
  368394:	7323      	strb	r3, [r4, #12]
  368396:	6833      	ldr	r3, [r6, #0]
  368398:	6adb      	ldr	r3, [r3, #44]
  36839a:	e7ea      	b.n	368372 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x5a>
  36839c:	f71a f834 	bl	282408 <_ZN11Application11GetInstanceEv>
  3683a0:	4a13      	ldr	r2, [pc, #76]	(3683f0 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0xd8>)
  3683a2:	5883      	ldr	r3, [r0, r2]
  3683a4:	4690      	mov	r8, r2
  3683a6:	22cc      	movs	r2, #204
  3683a8:	691b      	ldr	r3, [r3, #16]
  3683aa:	4692      	mov	sl, r2
  3683ac:	589b      	ldr	r3, [r3, r2]
  3683ae:	3b04      	subs	r3, #4
  3683b0:	681b      	ldr	r3, [r3, #0]
  3683b2:	69da      	ldr	r2, [r3, #28]
  3683b4:	695b      	ldr	r3, [r3, #20]
  3683b6:	1ad3      	subs	r3, r2, r3
  3683b8:	88ba      	ldrh	r2, [r7, #4]
  3683ba:	1a9b      	subs	r3, r3, r2
  3683bc:	80bb      	strh	r3, [r7, #4]
  3683be:	f71a f823 	bl	282408 <_ZN11Application11GetInstanceEv>
  3683c2:	4642      	mov	r2, r8
  3683c4:	5883      	ldr	r3, [r0, r2]
  3683c6:	4652      	mov	r2, sl
  3683c8:	691b      	ldr	r3, [r3, #16]
  3683ca:	589b      	ldr	r3, [r3, r2]
  3683cc:	3b04      	subs	r3, #4
  3683ce:	681b      	ldr	r3, [r3, #0]
  3683d0:	6a1a      	ldr	r2, [r3, #32]
  3683d2:	699b      	ldr	r3, [r3, #24]
  3683d4:	1ad3      	subs	r3, r2, r3
  3683d6:	88fa      	ldrh	r2, [r7, #6]
  3683d8:	1a9b      	subs	r3, r3, r2
  3683da:	80fb      	strh	r3, [r7, #6]
  3683dc:	e7bc      	b.n	368358 <_ZN16TouchScreenWin327onEventERKN6glitch6SEventE+0x40>
  3683de:	46c0      	nop			(mov r8, r8)
  3683e0:	0030b85e 	.word	0x0030b85e
  3683e4:	00001940 	.word	0x00001940
  3683e8:	00000984 	.word	0x00000984
  3683ec:	00435828 	.word	0x00435828
  3683f0:	000179bc 	.word	0x000179bc
