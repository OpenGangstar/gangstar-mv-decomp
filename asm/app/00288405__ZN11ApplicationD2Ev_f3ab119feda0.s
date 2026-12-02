/* _ZN11ApplicationD2Ev
 * Application::~Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71525
 * Address: 0x00288405  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71525
 * Status: analysis listing
 */

00288404 <_ZN11ApplicationD2Ev>:
  288404:	b5f0      	push	{r4, r5, r6, r7, lr}
  288406:	4647      	mov	r7, r8
  288408:	b480      	push	{r7}
  28840a:	4f4c      	ldr	r7, [pc, #304]	(28853c <_ZN11ApplicationD2Ev+0x138>)
  28840c:	4b4c      	ldr	r3, [pc, #304]	(288540 <_ZN11ApplicationD2Ev+0x13c>)
  28840e:	4c4d      	ldr	r4, [pc, #308]	(288544 <_ZN11ApplicationD2Ev+0x140>)
  288410:	447f      	add	r7, pc
  288412:	58fb      	ldr	r3, [r7, r3]
  288414:	1c05      	adds	r5, r0, #0
  288416:	1c1a      	adds	r2, r3, #0
  288418:	3208      	adds	r2, #8
  28841a:	6002      	str	r2, [r0, #0]
  28841c:	4a4a      	ldr	r2, [pc, #296]	(288548 <_ZN11ApplicationD2Ev+0x144>)
  28841e:	3360      	adds	r3, #96
  288420:	5083      	str	r3, [r0, r2]
  288422:	593b      	ldr	r3, [r7, r4]
  288424:	6818      	ldr	r0, [r3, #0]
  288426:	2800      	cmp	r0, #0
  288428:	d002      	beq.n	288430 <_ZN11ApplicationD2Ev+0x2c>
  28842a:	6803      	ldr	r3, [r0, #0]
  28842c:	685b      	ldr	r3, [r3, #4]
  28842e:	4798      	blx	r3
  288430:	593b      	ldr	r3, [r7, r4]
  288432:	4c46      	ldr	r4, [pc, #280]	(28854c <_ZN11ApplicationD2Ev+0x148>)
  288434:	2200      	movs	r2, #0
  288436:	601a      	str	r2, [r3, #0]
  288438:	593b      	ldr	r3, [r7, r4]
  28843a:	6818      	ldr	r0, [r3, #0]
  28843c:	2800      	cmp	r0, #0
  28843e:	d002      	beq.n	288446 <_ZN11ApplicationD2Ev+0x42>
  288440:	6803      	ldr	r3, [r0, #0]
  288442:	685b      	ldr	r3, [r3, #4]
  288444:	4798      	blx	r3
  288446:	593b      	ldr	r3, [r7, r4]
  288448:	4e41      	ldr	r6, [pc, #260]	(288550 <_ZN11ApplicationD2Ev+0x14c>)
  28844a:	2200      	movs	r2, #0
  28844c:	601a      	str	r2, [r3, #0]
  28844e:	59bb      	ldr	r3, [r7, r6]
  288450:	6818      	ldr	r0, [r3, #0]
  288452:	2800      	cmp	r0, #0
  288454:	d002      	beq.n	28845c <_ZN11ApplicationD2Ev+0x58>
  288456:	6803      	ldr	r3, [r0, #0]
  288458:	685b      	ldr	r3, [r3, #4]
  28845a:	4798      	blx	r3
  28845c:	59bb      	ldr	r3, [r7, r6]
  28845e:	4c3d      	ldr	r4, [pc, #244]	(288554 <_ZN11ApplicationD2Ev+0x150>)
  288460:	2200      	movs	r2, #0
  288462:	601a      	str	r2, [r3, #0]
  288464:	593b      	ldr	r3, [r7, r4]
  288466:	6818      	ldr	r0, [r3, #0]
  288468:	2800      	cmp	r0, #0
  28846a:	d002      	beq.n	288472 <_ZN11ApplicationD2Ev+0x6e>
  28846c:	6803      	ldr	r3, [r0, #0]
  28846e:	685b      	ldr	r3, [r3, #4]
  288470:	4798      	blx	r3
  288472:	593c      	ldr	r4, [r7, r4]
  288474:	4b38      	ldr	r3, [pc, #224]	(288558 <_ZN11ApplicationD2Ev+0x154>)
  288476:	2200      	movs	r2, #0
  288478:	6022      	str	r2, [r4, #0]
  28847a:	4690      	mov	r8, r2
  28847c:	58e8      	ldr	r0, [r5, r3]
  28847e:	f7f9 fe35 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  288482:	f7f9 fe03 	bl	28208c <_ZN11FileManager7DestroyEv>
  288486:	4643      	mov	r3, r8
  288488:	6023      	str	r3, [r4, #0]
  28848a:	59bb      	ldr	r3, [r7, r6]
  28848c:	4642      	mov	r2, r8
  28848e:	601a      	str	r2, [r3, #0]
  288490:	4b32      	ldr	r3, [pc, #200]	(28855c <_ZN11ApplicationD2Ev+0x158>)
  288492:	58e8      	ldr	r0, [r5, r3]
  288494:	2800      	cmp	r0, #0
  288496:	d001      	beq.n	28849c <_ZN11ApplicationD2Ev+0x98>
  288498:	f7f9 fe28 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  28849c:	4b30      	ldr	r3, [pc, #192]	(288560 <_ZN11ApplicationD2Ev+0x15c>)
  28849e:	58e8      	ldr	r0, [r5, r3]
  2884a0:	18ee      	adds	r6, r5, r3
  2884a2:	4286      	cmp	r6, r0
  2884a4:	d101      	bne.n	2884aa <_ZN11ApplicationD2Ev+0xa6>
  2884a6:	e006      	b.n	2884b6 <_ZN11ApplicationD2Ev+0xb2>
  2884a8:	1c20      	adds	r0, r4, #0
  2884aa:	6804      	ldr	r4, [r0, #0]
  2884ac:	2100      	movs	r1, #0
  2884ae:	f7f8 ff83 	bl	2813b8 <_Z10CustomFreePvi>
  2884b2:	42a6      	cmp	r6, r4
  2884b4:	d1f8      	bne.n	2884a8 <_ZN11ApplicationD2Ev+0xa4>
  2884b6:	4a2b      	ldr	r2, [pc, #172]	(288564 <_ZN11ApplicationD2Ev+0x160>)
  2884b8:	4b29      	ldr	r3, [pc, #164]	(288560 <_ZN11ApplicationD2Ev+0x15c>)
  2884ba:	58a8      	ldr	r0, [r5, r2]
  2884bc:	50ee      	str	r6, [r5, r3]
  2884be:	3304      	adds	r3, #4
  2884c0:	50ee      	str	r6, [r5, r3]
  2884c2:	18ae      	adds	r6, r5, r2
  2884c4:	4286      	cmp	r6, r0
  2884c6:	d101      	bne.n	2884cc <_ZN11ApplicationD2Ev+0xc8>
  2884c8:	e006      	b.n	2884d8 <_ZN11ApplicationD2Ev+0xd4>
  2884ca:	1c20      	adds	r0, r4, #0
  2884cc:	6804      	ldr	r4, [r0, #0]
  2884ce:	2100      	movs	r1, #0
  2884d0:	f7f8 ff72 	bl	2813b8 <_Z10CustomFreePvi>
  2884d4:	42a6      	cmp	r6, r4
  2884d6:	d1f8      	bne.n	2884ca <_ZN11ApplicationD2Ev+0xc6>
  2884d8:	4b22      	ldr	r3, [pc, #136]	(288564 <_ZN11ApplicationD2Ev+0x160>)
  2884da:	50ee      	str	r6, [r5, r3]
  2884dc:	3304      	adds	r3, #4
  2884de:	50ee      	str	r6, [r5, r3]
  2884e0:	3b0c      	subs	r3, #12
  2884e2:	58e8      	ldr	r0, [r5, r3]
  2884e4:	18ee      	adds	r6, r5, r3
  2884e6:	4286      	cmp	r6, r0
  2884e8:	d101      	bne.n	2884ee <_ZN11ApplicationD2Ev+0xea>
  2884ea:	e006      	b.n	2884fa <_ZN11ApplicationD2Ev+0xf6>
  2884ec:	1c20      	adds	r0, r4, #0
  2884ee:	6804      	ldr	r4, [r0, #0]
  2884f0:	2100      	movs	r1, #0
  2884f2:	f7f8 ff61 	bl	2813b8 <_Z10CustomFreePvi>
  2884f6:	42a6      	cmp	r6, r4
  2884f8:	d1f8      	bne.n	2884ec <_ZN11ApplicationD2Ev+0xe8>
  2884fa:	4a1b      	ldr	r2, [pc, #108]	(288568 <_ZN11ApplicationD2Ev+0x164>)
  2884fc:	4b1b      	ldr	r3, [pc, #108]	(28856c <_ZN11ApplicationD2Ev+0x168>)
  2884fe:	58a8      	ldr	r0, [r5, r2]
  288500:	50ee      	str	r6, [r5, r3]
  288502:	3304      	adds	r3, #4
  288504:	50ee      	str	r6, [r5, r3]
  288506:	18ae      	adds	r6, r5, r2
  288508:	4286      	cmp	r6, r0
  28850a:	d101      	bne.n	288510 <_ZN11ApplicationD2Ev+0x10c>
  28850c:	e006      	b.n	28851c <_ZN11ApplicationD2Ev+0x118>
  28850e:	1c20      	adds	r0, r4, #0
  288510:	6804      	ldr	r4, [r0, #0]
  288512:	2100      	movs	r1, #0
  288514:	f7f8 ff50 	bl	2813b8 <_Z10CustomFreePvi>
  288518:	42a6      	cmp	r6, r4
  28851a:	d1f8      	bne.n	28850e <_ZN11ApplicationD2Ev+0x10a>
  28851c:	4b12      	ldr	r3, [pc, #72]	(288568 <_ZN11ApplicationD2Ev+0x164>)
  28851e:	4a0a      	ldr	r2, [pc, #40]	(288548 <_ZN11ApplicationD2Ev+0x144>)
  288520:	1c28      	adds	r0, r5, #0
  288522:	50ee      	str	r6, [r5, r3]
  288524:	3304      	adds	r3, #4
  288526:	50ee      	str	r6, [r5, r3]
  288528:	4b11      	ldr	r3, [pc, #68]	(288570 <_ZN11ApplicationD2Ev+0x16c>)
  28852a:	58fb      	ldr	r3, [r7, r3]
  28852c:	3308      	adds	r3, #8
  28852e:	50ab      	str	r3, [r5, r2]
  288530:	f28c ff26 	bl	515380 <_ZN3glf3AppD2Ev>
  288534:	1c28      	adds	r0, r5, #0
  288536:	bc04      	pop	{r2}
  288538:	4690      	mov	r8, r2
  28853a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28853c:	003eb774 	.word	0x003eb774
  288540:	00000ab0 	.word	0x00000ab0
  288544:	0000215c 	.word	0x0000215c
  288548:	00017998 	.word	0x00017998
  28854c:	00001620 	.word	0x00001620
  288550:	000022a0 	.word	0x000022a0
  288554:	00002c0c 	.word	0x00002c0c
  288558:	000179bc 	.word	0x000179bc
  28855c:	00017a04 	.word	0x00017a04
  288560:	000179b4 	.word	0x000179b4
  288564:	000179ac 	.word	0x000179ac
  288568:	0001799c 	.word	0x0001799c
  28856c:	000179a4 	.word	0x000179a4
  288570:	00001c70 	.word	0x00001c70
