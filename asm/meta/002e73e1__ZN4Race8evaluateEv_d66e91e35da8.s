/* _ZN4Race8evaluateEv
 * Race::evaluate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68167
 * Address: 0x002e73e1  Size: 0x568
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68167
 * Status: analysis listing
 */

002e73e0 <_ZN4Race8evaluateEv>:
  2e73e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e73e2:	465f      	mov	r7, fp
  2e73e4:	4656      	mov	r6, sl
  2e73e6:	464d      	mov	r5, r9
  2e73e8:	4644      	mov	r4, r8
  2e73ea:	b4f0      	push	{r4, r5, r6, r7}
  2e73ec:	4d7d      	ldr	r5, [pc, #500]	(2e75e4 <_ZN4Race8evaluateEv+0x204>)
  2e73ee:	1c06      	adds	r6, r0, #0
  2e73f0:	487d      	ldr	r0, [pc, #500]	(2e75e8 <_ZN4Race8evaluateEv+0x208>)
  2e73f2:	447d      	add	r5, pc
  2e73f4:	b0b1      	sub	sp, #196
  2e73f6:	582b      	ldr	r3, [r5, r0]
  2e73f8:	900a      	str	r0, [sp, #40]
  2e73fa:	681b      	ldr	r3, [r3, #0]
  2e73fc:	932f      	str	r3, [sp, #188]
  2e73fe:	68f3      	ldr	r3, [r6, #12]
  2e7400:	2b00      	cmp	r3, #0
  2e7402:	dc00      	bgt.n	2e7406 <_ZN4Race8evaluateEv+0x26>
  2e7404:	e0e9      	b.n	2e75da <_ZN4Race8evaluateEv+0x1fa>
  2e7406:	4a79      	ldr	r2, [pc, #484]	(2e75ec <_ZN4Race8evaluateEv+0x20c>)
  2e7408:	21b4      	movs	r1, #180
  2e740a:	2700      	movs	r7, #0
  2e740c:	58a8      	ldr	r0, [r5, r2]
  2e740e:	920b      	str	r2, [sp, #44]
  2e7410:	00ca      	lsls	r2, r1, #3
  2e7412:	4682      	mov	sl, r0
  2e7414:	4690      	mov	r8, r2
  2e7416:	a828      	add	r0, sp, #160
  2e7418:	466a      	mov	r2, sp
  2e741a:	3288      	adds	r2, #136
  2e741c:	4683      	mov	fp, r0
  2e741e:	4669      	mov	r1, sp
  2e7420:	4668      	mov	r0, sp
  2e7422:	3194      	adds	r1, #148
  2e7424:	9208      	str	r2, [sp, #32]
  2e7426:	307c      	adds	r0, #124
  2e7428:	1c2a      	adds	r2, r5, #0
  2e742a:	1c34      	adds	r4, r6, #0
  2e742c:	9107      	str	r1, [sp, #28]
  2e742e:	9009      	str	r0, [sp, #36]
  2e7430:	1c3d      	adds	r5, r7, #0
  2e7432:	4691      	mov	r9, r2
  2e7434:	4651      	mov	r1, sl
  2e7436:	680a      	ldr	r2, [r1, #0]
  2e7438:	4641      	mov	r1, r8
  2e743a:	69a0      	ldr	r0, [r4, #24]
  2e743c:	5851      	ldr	r1, [r2, r1]
  2e743e:	9103      	str	r1, [sp, #12]
  2e7440:	496b      	ldr	r1, [pc, #428]	(2e75f0 <_ZN4Race8evaluateEv+0x210>)
  2e7442:	5841      	ldr	r1, [r0, r1]
  2e7444:	9803      	ldr	r0, [sp, #12]
  2e7446:	468c      	mov	ip, r1
  2e7448:	4560      	cmp	r0, ip
  2e744a:	da4b      	bge.n	2e74e4 <_ZN4Race8evaluateEv+0x104>
  2e744c:	3501      	adds	r5, #1
  2e744e:	3701      	adds	r7, #1
  2e7450:	3404      	adds	r4, #4
  2e7452:	42bb      	cmp	r3, r7
  2e7454:	dcee      	bgt.n	2e7434 <_ZN4Race8evaluateEv+0x54>
  2e7456:	464a      	mov	r2, r9
  2e7458:	46a9      	mov	r9, r5
  2e745a:	1c15      	adds	r5, r2, #0
  2e745c:	464a      	mov	r2, r9
  2e745e:	3201      	adds	r2, #1
  2e7460:	4964      	ldr	r1, [pc, #400]	(2e75f4 <_ZN4Race8evaluateEv+0x214>)
  2e7462:	ac2b      	add	r4, sp, #172
  2e7464:	3301      	adds	r3, #1
  2e7466:	1869      	adds	r1, r5, r1
  2e7468:	1c20      	adds	r0, r4, #0
  2e746a:	f797 ed3a 	blx	27eee0 <_stack+0x1feee0>
  2e746e:	f06e fd35 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e7472:	2300      	movs	r3, #0
  2e7474:	2113      	movs	r1, #19
  2e7476:	1c22      	adds	r2, r4, #0
  2e7478:	f06d fcc6 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e747c:	9b0b      	ldr	r3, [sp, #44]
  2e747e:	58ef      	ldr	r7, [r5, r3]
  2e7480:	4b5d      	ldr	r3, [pc, #372]	(2e75f8 <_ZN4Race8evaluateEv+0x218>)
  2e7482:	6838      	ldr	r0, [r7, #0]
  2e7484:	58c3      	ldr	r3, [r0, r3]
  2e7486:	2b00      	cmp	r3, #0
  2e7488:	d019      	beq.n	2e74be <_ZN4Race8evaluateEv+0xde>
  2e748a:	6872      	ldr	r2, [r6, #4]
  2e748c:	2a00      	cmp	r2, #0
  2e748e:	d016      	beq.n	2e74be <_ZN4Race8evaluateEv+0xde>
  2e7490:	6ed9      	ldr	r1, [r3, #108]
  2e7492:	6e9b      	ldr	r3, [r3, #104]
  2e7494:	24be      	movs	r4, #190
  2e7496:	00e4      	lsls	r4, r4, #3
  2e7498:	1acb      	subs	r3, r1, r3
  2e749a:	4958      	ldr	r1, [pc, #352]	(2e75fc <_ZN4Race8evaluateEv+0x21c>)
  2e749c:	109b      	asrs	r3, r3, #2
  2e749e:	434b      	muls	r3, r1
  2e74a0:	5901      	ldr	r1, [r0, r4]
  2e74a2:	4299      	cmp	r1, r3
  2e74a4:	d100      	bne.n	2e74a8 <_ZN4Race8evaluateEv+0xc8>
  2e74a6:	e091      	b.n	2e75cc <_ZN4Race8evaluateEv+0x1ec>
  2e74a8:	6803      	ldr	r3, [r0, #0]
  2e74aa:	6cd2      	ldr	r2, [r2, #76]
  2e74ac:	6c5b      	ldr	r3, [r3, #68]
  2e74ae:	4690      	mov	r8, r2
  2e74b0:	4798      	blx	r3
  2e74b2:	1e01      	subs	r1, r0, #0
  2e74b4:	d003      	beq.n	2e74be <_ZN4Race8evaluateEv+0xde>
  2e74b6:	6933      	ldr	r3, [r6, #16]
  2e74b8:	2b00      	cmp	r3, #0
  2e74ba:	dc00      	bgt.n	2e74be <_ZN4Race8evaluateEv+0xde>
  2e74bc:	e0a0      	b.n	2e7600 <_ZN4Race8evaluateEv+0x220>
  2e74be:	2300      	movs	r3, #0
  2e74c0:	6133      	str	r3, [r6, #16]
  2e74c2:	2303      	movs	r3, #3
  2e74c4:	6173      	str	r3, [r6, #20]
  2e74c6:	2000      	movs	r0, #0
  2e74c8:	990a      	ldr	r1, [sp, #40]
  2e74ca:	9a2f      	ldr	r2, [sp, #188]
  2e74cc:	586b      	ldr	r3, [r5, r1]
  2e74ce:	681b      	ldr	r3, [r3, #0]
  2e74d0:	429a      	cmp	r2, r3
  2e74d2:	d000      	beq.n	2e74d6 <_ZN4Race8evaluateEv+0xf6>
  2e74d4:	e22b      	b.n	2e792e <_ZN4Race8evaluateEv+0x54e>
  2e74d6:	b031      	add	sp, #196
  2e74d8:	bc3c      	pop	{r2, r3, r4, r5}
  2e74da:	4690      	mov	r8, r2
  2e74dc:	4699      	mov	r9, r3
  2e74de:	46a2      	mov	sl, r4
  2e74e0:	46ab      	mov	fp, r5
  2e74e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e74e4:	6853      	ldr	r3, [r2, #4]
  2e74e6:	1d11      	adds	r1, r2, #4
  2e74e8:	4658      	mov	r0, fp
  2e74ea:	6ddb      	ldr	r3, [r3, #92]
  2e74ec:	4798      	blx	r3
  2e74ee:	6871      	ldr	r1, [r6, #4]
  2e74f0:	9807      	ldr	r0, [sp, #28]
  2e74f2:	680b      	ldr	r3, [r1, #0]
  2e74f4:	6ddb      	ldr	r3, [r3, #92]
  2e74f6:	4798      	blx	r3
  2e74f8:	9a07      	ldr	r2, [sp, #28]
  2e74fa:	4659      	mov	r1, fp
  2e74fc:	6808      	ldr	r0, [r1, #0]
  2e74fe:	6811      	ldr	r1, [r2, #0]
  2e7500:	f797 e9d0 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7504:	9a07      	ldr	r2, [sp, #28]
  2e7506:	9005      	str	r0, [sp, #20]
  2e7508:	465b      	mov	r3, fp
  2e750a:	6851      	ldr	r1, [r2, #4]
  2e750c:	6858      	ldr	r0, [r3, #4]
  2e750e:	f797 e9ca 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7512:	9a07      	ldr	r2, [sp, #28]
  2e7514:	9006      	str	r0, [sp, #24]
  2e7516:	465b      	mov	r3, fp
  2e7518:	6891      	ldr	r1, [r2, #8]
  2e751a:	6898      	ldr	r0, [r3, #8]
  2e751c:	f797 e9c2 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7520:	900c      	str	r0, [sp, #48]
  2e7522:	69a1      	ldr	r1, [r4, #24]
  2e7524:	9808      	ldr	r0, [sp, #32]
  2e7526:	680b      	ldr	r3, [r1, #0]
  2e7528:	6ddb      	ldr	r3, [r3, #92]
  2e752a:	4798      	blx	r3
  2e752c:	6871      	ldr	r1, [r6, #4]
  2e752e:	9809      	ldr	r0, [sp, #36]
  2e7530:	680b      	ldr	r3, [r1, #0]
  2e7532:	6ddb      	ldr	r3, [r3, #92]
  2e7534:	4798      	blx	r3
  2e7536:	9b08      	ldr	r3, [sp, #32]
  2e7538:	9a09      	ldr	r2, [sp, #36]
  2e753a:	6818      	ldr	r0, [r3, #0]
  2e753c:	6811      	ldr	r1, [r2, #0]
  2e753e:	f797 e9b2 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7542:	9b08      	ldr	r3, [sp, #32]
  2e7544:	9a09      	ldr	r2, [sp, #36]
  2e7546:	900d      	str	r0, [sp, #52]
  2e7548:	6858      	ldr	r0, [r3, #4]
  2e754a:	6851      	ldr	r1, [r2, #4]
  2e754c:	f797 e9aa 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7550:	9b08      	ldr	r3, [sp, #32]
  2e7552:	9a09      	ldr	r2, [sp, #36]
  2e7554:	900e      	str	r0, [sp, #56]
  2e7556:	6898      	ldr	r0, [r3, #8]
  2e7558:	6891      	ldr	r1, [r2, #8]
  2e755a:	f797 e9a4 	blx	27e8a4 <_stack+0x1fe8a4>
  2e755e:	900f      	str	r0, [sp, #60]
  2e7560:	9805      	ldr	r0, [sp, #20]
  2e7562:	1c01      	adds	r1, r0, #0
  2e7564:	f797 ee12 	blx	27f18c <_stack+0x1ff18c>
  2e7568:	9005      	str	r0, [sp, #20]
  2e756a:	9806      	ldr	r0, [sp, #24]
  2e756c:	1c01      	adds	r1, r0, #0
  2e756e:	f797 ee0e 	blx	27f18c <_stack+0x1ff18c>
  2e7572:	1c01      	adds	r1, r0, #0
  2e7574:	9805      	ldr	r0, [sp, #20]
  2e7576:	f797 ed32 	blx	27efdc <_stack+0x1fefdc>
  2e757a:	9005      	str	r0, [sp, #20]
  2e757c:	980c      	ldr	r0, [sp, #48]
  2e757e:	1c01      	adds	r1, r0, #0
  2e7580:	f797 ee04 	blx	27f18c <_stack+0x1ff18c>
  2e7584:	1c01      	adds	r1, r0, #0
  2e7586:	9805      	ldr	r0, [sp, #20]
  2e7588:	f797 ed28 	blx	27efdc <_stack+0x1fefdc>
  2e758c:	9005      	str	r0, [sp, #20]
  2e758e:	980d      	ldr	r0, [sp, #52]
  2e7590:	1c01      	adds	r1, r0, #0
  2e7592:	f797 edfc 	blx	27f18c <_stack+0x1ff18c>
  2e7596:	9006      	str	r0, [sp, #24]
  2e7598:	980e      	ldr	r0, [sp, #56]
  2e759a:	1c01      	adds	r1, r0, #0
  2e759c:	f797 edf6 	blx	27f18c <_stack+0x1ff18c>
  2e75a0:	1c01      	adds	r1, r0, #0
  2e75a2:	9806      	ldr	r0, [sp, #24]
  2e75a4:	f797 ed1a 	blx	27efdc <_stack+0x1fefdc>
  2e75a8:	9006      	str	r0, [sp, #24]
  2e75aa:	980f      	ldr	r0, [sp, #60]
  2e75ac:	1c01      	adds	r1, r0, #0
  2e75ae:	f797 edee 	blx	27f18c <_stack+0x1ff18c>
  2e75b2:	1c01      	adds	r1, r0, #0
  2e75b4:	9806      	ldr	r0, [sp, #24]
  2e75b6:	f797 ed12 	blx	27efdc <_stack+0x1fefdc>
  2e75ba:	1c01      	adds	r1, r0, #0
  2e75bc:	9805      	ldr	r0, [sp, #20]
  2e75be:	f797 e93c 	blx	27e838 <_stack+0x1fe838>
  2e75c2:	2800      	cmp	r0, #0
  2e75c4:	d000      	beq.n	2e75c8 <_ZN4Race8evaluateEv+0x1e8>
  2e75c6:	3501      	adds	r5, #1
  2e75c8:	68f3      	ldr	r3, [r6, #12]
  2e75ca:	e740      	b.n	2e744e <_ZN4Race8evaluateEv+0x6e>
  2e75cc:	6933      	ldr	r3, [r6, #16]
  2e75ce:	2000      	movs	r0, #0
  2e75d0:	3301      	adds	r3, #1
  2e75d2:	6133      	str	r3, [r6, #16]
  2e75d4:	2303      	movs	r3, #3
  2e75d6:	6173      	str	r3, [r6, #20]
  2e75d8:	e776      	b.n	2e74c8 <_ZN4Race8evaluateEv+0xe8>
  2e75da:	4904      	ldr	r1, [pc, #16]	(2e75ec <_ZN4Race8evaluateEv+0x20c>)
  2e75dc:	2201      	movs	r2, #1
  2e75de:	910b      	str	r1, [sp, #44]
  2e75e0:	e73e      	b.n	2e7460 <_ZN4Race8evaluateEv+0x80>
  2e75e2:	46c0      	nop			(mov r8, r8)
  2e75e4:	0038c792 	.word	0x0038c792
  2e75e8:	00002ec8 	.word	0x00002ec8
  2e75ec:	00002844 	.word	0x00002844
  2e75f0:	0000059c 	.word	0x0000059c
  2e75f4:	fff48930 	.word	0xfff48930
  2e75f8:	000005e4 	.word	0x000005e4
  2e75fc:	aaaaaaab 	.word	0xaaaaaaab
  2e7600:	680b      	ldr	r3, [r1, #0]
  2e7602:	a81c      	add	r0, sp, #112
  2e7604:	4682      	mov	sl, r0
  2e7606:	6ddb      	ldr	r3, [r3, #92]
  2e7608:	4798      	blx	r3
  2e760a:	4652      	mov	r2, sl
  2e760c:	2100      	movs	r1, #0
  2e760e:	6091      	str	r1, [r2, #8]
  2e7610:	4689      	mov	r9, r1
  2e7612:	6871      	ldr	r1, [r6, #4]
  2e7614:	ab19      	add	r3, sp, #100
  2e7616:	469b      	mov	fp, r3
  2e7618:	680b      	ldr	r3, [r1, #0]
  2e761a:	4658      	mov	r0, fp
  2e761c:	6ddb      	ldr	r3, [r3, #92]
  2e761e:	4798      	blx	r3
  2e7620:	683a      	ldr	r2, [r7, #0]
  2e7622:	4649      	mov	r1, r9
  2e7624:	4658      	mov	r0, fp
  2e7626:	6081      	str	r1, [r0, #8]
  2e7628:	5913      	ldr	r3, [r2, r4]
  2e762a:	4641      	mov	r1, r8
  2e762c:	4640      	mov	r0, r8
  2e762e:	4348      	muls	r0, r1
  2e7630:	4691      	mov	r9, r2
  2e7632:	9308      	str	r3, [sp, #32]
  2e7634:	f797 ebac 	blx	27ed90 <_stack+0x1fed90>
  2e7638:	9919      	ldr	r1, [sp, #100]
  2e763a:	9006      	str	r0, [sp, #24]
  2e763c:	981c      	ldr	r0, [sp, #112]
  2e763e:	f797 e932 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7642:	4652      	mov	r2, sl
  2e7644:	465b      	mov	r3, fp
  2e7646:	6859      	ldr	r1, [r3, #4]
  2e7648:	9007      	str	r0, [sp, #28]
  2e764a:	6850      	ldr	r0, [r2, #4]
  2e764c:	f797 e92a 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7650:	4683      	mov	fp, r0
  2e7652:	4650      	mov	r0, sl
  2e7654:	6880      	ldr	r0, [r0, #8]
  2e7656:	4680      	mov	r8, r0
  2e7658:	9807      	ldr	r0, [sp, #28]
  2e765a:	1c01      	adds	r1, r0, #0
  2e765c:	f797 ed96 	blx	27f18c <_stack+0x1ff18c>
  2e7660:	4659      	mov	r1, fp
  2e7662:	4682      	mov	sl, r0
  2e7664:	4658      	mov	r0, fp
  2e7666:	f797 ed92 	blx	27f18c <_stack+0x1ff18c>
  2e766a:	1c01      	adds	r1, r0, #0
  2e766c:	4650      	mov	r0, sl
  2e766e:	f797 ecb6 	blx	27efdc <_stack+0x1fefdc>
  2e7672:	4641      	mov	r1, r8
  2e7674:	4682      	mov	sl, r0
  2e7676:	4640      	mov	r0, r8
  2e7678:	f797 ed88 	blx	27f18c <_stack+0x1ff18c>
  2e767c:	1c01      	adds	r1, r0, #0
  2e767e:	4650      	mov	r0, sl
  2e7680:	f797 ecac 	blx	27efdc <_stack+0x1fefdc>
  2e7684:	1c01      	adds	r1, r0, #0
  2e7686:	9806      	ldr	r0, [sp, #24]
  2e7688:	f797 e8d6 	blx	27e838 <_stack+0x1fe838>
  2e768c:	2800      	cmp	r0, #0
  2e768e:	d039      	beq.n	2e7704 <_ZN4Race8evaluateEv+0x324>
  2e7690:	4ba8      	ldr	r3, [pc, #672]	(2e7934 <_ZN4Race8evaluateEv+0x554>)
  2e7692:	4649      	mov	r1, r9
  2e7694:	9808      	ldr	r0, [sp, #32]
  2e7696:	58ca      	ldr	r2, [r1, r3]
  2e7698:	4290      	cmp	r0, r2
  2e769a:	d009      	beq.n	2e76b0 <_ZN4Race8evaluateEv+0x2d0>
  2e769c:	50c8      	str	r0, [r1, r3]
  2e769e:	683a      	ldr	r2, [r7, #0]
  2e76a0:	23b4      	movs	r3, #180
  2e76a2:	00db      	lsls	r3, r3, #3
  2e76a4:	58d1      	ldr	r1, [r2, r3]
  2e76a6:	3101      	adds	r1, #1
  2e76a8:	50d1      	str	r1, [r2, r3]
  2e76aa:	683f      	ldr	r7, [r7, #0]
  2e76ac:	593a      	ldr	r2, [r7, r4]
  2e76ae:	46b9      	mov	r9, r7
  2e76b0:	23be      	movs	r3, #190
  2e76b2:	00db      	lsls	r3, r3, #3
  2e76b4:	3201      	adds	r2, #1
  2e76b6:	4649      	mov	r1, r9
  2e76b8:	50ca      	str	r2, [r1, r3]
  2e76ba:	980b      	ldr	r0, [sp, #44]
  2e76bc:	582a      	ldr	r2, [r5, r0]
  2e76be:	489e      	ldr	r0, [pc, #632]	(2e7938 <_ZN4Race8evaluateEv+0x558>)
  2e76c0:	6812      	ldr	r2, [r2, #0]
  2e76c2:	5811      	ldr	r1, [r2, r0]
  2e76c4:	58d4      	ldr	r4, [r2, r3]
  2e76c6:	6ecf      	ldr	r7, [r1, #108]
  2e76c8:	6e89      	ldr	r1, [r1, #104]
  2e76ca:	1a79      	subs	r1, r7, r1
  2e76cc:	4f9b      	ldr	r7, [pc, #620]	(2e793c <_ZN4Race8evaluateEv+0x55c>)
  2e76ce:	1089      	asrs	r1, r1, #2
  2e76d0:	4379      	muls	r1, r7
  2e76d2:	3901      	subs	r1, #1
  2e76d4:	42a1      	cmp	r1, r4
  2e76d6:	dc00      	bgt.n	2e76da <_ZN4Race8evaluateEv+0x2fa>
  2e76d8:	e0e5      	b.n	2e78a6 <_ZN4Race8evaluateEv+0x4c6>
  2e76da:	2100      	movs	r1, #0
  2e76dc:	af16      	add	r7, sp, #88
  2e76de:	9116      	str	r1, [sp, #88]
  2e76e0:	6079      	str	r1, [r7, #4]
  2e76e2:	60b9      	str	r1, [r7, #8]
  2e76e4:	5810      	ldr	r0, [r2, r0]
  2e76e6:	58d1      	ldr	r1, [r2, r3]
  2e76e8:	1c3a      	adds	r2, r7, #0
  2e76ea:	f03f fb55 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  2e76ee:	2800      	cmp	r0, #0
  2e76f0:	d000      	beq.n	2e76f4 <_ZN4Race8evaluateEv+0x314>
  2e76f2:	e108      	b.n	2e7906 <_ZN4Race8evaluateEv+0x526>
  2e76f4:	f79d fc52 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2e76f8:	2300      	movs	r3, #0
  2e76fa:	2167      	movs	r1, #103
  2e76fc:	2200      	movs	r2, #0
  2e76fe:	9300      	str	r3, [sp, #0]
  2e7700:	f087 f914 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2e7704:	68f3      	ldr	r3, [r6, #12]
  2e7706:	2b00      	cmp	r3, #0
  2e7708:	dd7d      	ble.n	2e7806 <_ZN4Race8evaluateEv+0x426>
  2e770a:	22bc      	movs	r2, #188
  2e770c:	2100      	movs	r1, #0
  2e770e:	00d2      	lsls	r2, r2, #3
  2e7710:	2300      	movs	r3, #0
  2e7712:	20b4      	movs	r0, #180
  2e7714:	4688      	mov	r8, r1
  2e7716:	9205      	str	r2, [sp, #20]
  2e7718:	469a      	mov	sl, r3
  2e771a:	00c1      	lsls	r1, r0, #3
  2e771c:	1c2b      	adds	r3, r5, #0
  2e771e:	aa10      	add	r2, sp, #64
  2e7720:	4645      	mov	r5, r8
  2e7722:	1c34      	adds	r4, r6, #0
  2e7724:	af16      	add	r7, sp, #88
  2e7726:	468b      	mov	fp, r1
  2e7728:	4691      	mov	r9, r2
  2e772a:	4698      	mov	r8, r3
  2e772c:	69a0      	ldr	r0, [r4, #24]
  2e772e:	9905      	ldr	r1, [sp, #20]
  2e7730:	5843      	ldr	r3, [r0, r1]
  2e7732:	2b00      	cmp	r3, #0
  2e7734:	d100      	bne.n	2e7738 <_ZN4Race8evaluateEv+0x358>
  2e7736:	e0a5      	b.n	2e7884 <_ZN4Race8evaluateEv+0x4a4>
  2e7738:	6eda      	ldr	r2, [r3, #108]
  2e773a:	6e9b      	ldr	r3, [r3, #104]
  2e773c:	4980      	ldr	r1, [pc, #512]	(2e7940 <_ZN4Race8evaluateEv+0x560>)
  2e773e:	1ad3      	subs	r3, r2, r3
  2e7740:	4a7e      	ldr	r2, [pc, #504]	(2e793c <_ZN4Race8evaluateEv+0x55c>)
  2e7742:	109b      	asrs	r3, r3, #2
  2e7744:	4353      	muls	r3, r2
  2e7746:	5842      	ldr	r2, [r0, r1]
  2e7748:	4293      	cmp	r3, r2
  2e774a:	d100      	bne.n	2e774e <_ZN4Race8evaluateEv+0x36e>
  2e774c:	e0a7      	b.n	2e789e <_ZN4Race8evaluateEv+0x4be>
  2e774e:	4653      	mov	r3, sl
  2e7750:	603b      	str	r3, [r7, #0]
  2e7752:	607b      	str	r3, [r7, #4]
  2e7754:	60bb      	str	r3, [r7, #8]
  2e7756:	69a3      	ldr	r3, [r4, #24]
  2e7758:	4658      	mov	r0, fp
  2e775a:	4642      	mov	r2, r8
  2e775c:	5819      	ldr	r1, [r3, r0]
  2e775e:	980b      	ldr	r0, [sp, #44]
  2e7760:	5813      	ldr	r3, [r2, r0]
  2e7762:	4a75      	ldr	r2, [pc, #468]	(2e7938 <_ZN4Race8evaluateEv+0x558>)
  2e7764:	681b      	ldr	r3, [r3, #0]
  2e7766:	5898      	ldr	r0, [r3, r2]
  2e7768:	6ec2      	ldr	r2, [r0, #108]
  2e776a:	6e83      	ldr	r3, [r0, #104]
  2e776c:	1ad3      	subs	r3, r2, r3
  2e776e:	4a73      	ldr	r2, [pc, #460]	(2e793c <_ZN4Race8evaluateEv+0x55c>)
  2e7770:	109b      	asrs	r3, r3, #2
  2e7772:	4353      	muls	r3, r2
  2e7774:	4299      	cmp	r1, r3
  2e7776:	d048      	beq.n	2e780a <_ZN4Race8evaluateEv+0x42a>
  2e7778:	1c3a      	adds	r2, r7, #0
  2e777a:	3101      	adds	r1, #1
  2e777c:	f03f fb0c 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  2e7780:	69a1      	ldr	r1, [r4, #24]
  2e7782:	4648      	mov	r0, r9
  2e7784:	680b      	ldr	r3, [r1, #0]
  2e7786:	6ddb      	ldr	r3, [r3, #92]
  2e7788:	4798      	blx	r3
  2e778a:	4649      	mov	r1, r9
  2e778c:	6808      	ldr	r0, [r1, #0]
  2e778e:	6839      	ldr	r1, [r7, #0]
  2e7790:	f797 e888 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7794:	464a      	mov	r2, r9
  2e7796:	9007      	str	r0, [sp, #28]
  2e7798:	6850      	ldr	r0, [r2, #4]
  2e779a:	6879      	ldr	r1, [r7, #4]
  2e779c:	f797 e882 	blx	27e8a4 <_stack+0x1fe8a4>
  2e77a0:	464b      	mov	r3, r9
  2e77a2:	9008      	str	r0, [sp, #32]
  2e77a4:	6898      	ldr	r0, [r3, #8]
  2e77a6:	68b9      	ldr	r1, [r7, #8]
  2e77a8:	f797 e87c 	blx	27e8a4 <_stack+0x1fe8a4>
  2e77ac:	9009      	str	r0, [sp, #36]
  2e77ae:	9807      	ldr	r0, [sp, #28]
  2e77b0:	1c01      	adds	r1, r0, #0
  2e77b2:	f797 ecec 	blx	27f18c <_stack+0x1ff18c>
  2e77b6:	9007      	str	r0, [sp, #28]
  2e77b8:	9808      	ldr	r0, [sp, #32]
  2e77ba:	1c01      	adds	r1, r0, #0
  2e77bc:	f797 ece6 	blx	27f18c <_stack+0x1ff18c>
  2e77c0:	1c01      	adds	r1, r0, #0
  2e77c2:	9807      	ldr	r0, [sp, #28]
  2e77c4:	f797 ec0a 	blx	27efdc <_stack+0x1fefdc>
  2e77c8:	9007      	str	r0, [sp, #28]
  2e77ca:	9809      	ldr	r0, [sp, #36]
  2e77cc:	1c01      	adds	r1, r0, #0
  2e77ce:	f797 ecde 	blx	27f18c <_stack+0x1ff18c>
  2e77d2:	1c01      	adds	r1, r0, #0
  2e77d4:	9807      	ldr	r0, [sp, #28]
  2e77d6:	f797 ec02 	blx	27efdc <_stack+0x1fefdc>
  2e77da:	1c01      	adds	r1, r0, #0
  2e77dc:	9806      	ldr	r0, [sp, #24]
  2e77de:	f797 e82c 	blx	27e838 <_stack+0x1fe838>
  2e77e2:	2800      	cmp	r0, #0
  2e77e4:	d009      	beq.n	2e77fa <_ZN4Race8evaluateEv+0x41a>
  2e77e6:	69a3      	ldr	r3, [r4, #24]
  2e77e8:	4658      	mov	r0, fp
  2e77ea:	581a      	ldr	r2, [r3, r0]
  2e77ec:	3201      	adds	r2, #1
  2e77ee:	501a      	str	r2, [r3, r0]
  2e77f0:	69a2      	ldr	r2, [r4, #24]
  2e77f2:	4b54      	ldr	r3, [pc, #336]	(2e7944 <_ZN4Race8evaluateEv+0x564>)
  2e77f4:	58d1      	ldr	r1, [r2, r3]
  2e77f6:	3101      	adds	r1, #1
  2e77f8:	50d1      	str	r1, [r2, r3]
  2e77fa:	68f3      	ldr	r3, [r6, #12]
  2e77fc:	3501      	adds	r5, #1
  2e77fe:	3404      	adds	r4, #4
  2e7800:	42ab      	cmp	r3, r5
  2e7802:	dc93      	bgt.n	2e772c <_ZN4Race8evaluateEv+0x34c>
  2e7804:	4645      	mov	r5, r8
  2e7806:	2001      	movs	r0, #1
  2e7808:	e65e      	b.n	2e74c8 <_ZN4Race8evaluateEv+0xe8>
  2e780a:	1c3a      	adds	r2, r7, #0
  2e780c:	2100      	movs	r1, #0
  2e780e:	f03f fac3 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  2e7812:	69a1      	ldr	r1, [r4, #24]
  2e7814:	466b      	mov	r3, sp
  2e7816:	334c      	adds	r3, #76
  2e7818:	9307      	str	r3, [sp, #28]
  2e781a:	680b      	ldr	r3, [r1, #0]
  2e781c:	9807      	ldr	r0, [sp, #28]
  2e781e:	6ddb      	ldr	r3, [r3, #92]
  2e7820:	4798      	blx	r3
  2e7822:	6839      	ldr	r1, [r7, #0]
  2e7824:	9813      	ldr	r0, [sp, #76]
  2e7826:	f797 e83e 	blx	27e8a4 <_stack+0x1fe8a4>
  2e782a:	9907      	ldr	r1, [sp, #28]
  2e782c:	9008      	str	r0, [sp, #32]
  2e782e:	6848      	ldr	r0, [r1, #4]
  2e7830:	6879      	ldr	r1, [r7, #4]
  2e7832:	f797 e838 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7836:	9a07      	ldr	r2, [sp, #28]
  2e7838:	9009      	str	r0, [sp, #36]
  2e783a:	68b9      	ldr	r1, [r7, #8]
  2e783c:	6890      	ldr	r0, [r2, #8]
  2e783e:	f797 e832 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7842:	9007      	str	r0, [sp, #28]
  2e7844:	9808      	ldr	r0, [sp, #32]
  2e7846:	1c01      	adds	r1, r0, #0
  2e7848:	f797 eca0 	blx	27f18c <_stack+0x1ff18c>
  2e784c:	9008      	str	r0, [sp, #32]
  2e784e:	9809      	ldr	r0, [sp, #36]
  2e7850:	1c01      	adds	r1, r0, #0
  2e7852:	f797 ec9c 	blx	27f18c <_stack+0x1ff18c>
  2e7856:	1c01      	adds	r1, r0, #0
  2e7858:	9808      	ldr	r0, [sp, #32]
  2e785a:	f797 ebc0 	blx	27efdc <_stack+0x1fefdc>
  2e785e:	9008      	str	r0, [sp, #32]
  2e7860:	9807      	ldr	r0, [sp, #28]
  2e7862:	1c01      	adds	r1, r0, #0
  2e7864:	f797 ec92 	blx	27f18c <_stack+0x1ff18c>
  2e7868:	1c01      	adds	r1, r0, #0
  2e786a:	9808      	ldr	r0, [sp, #32]
  2e786c:	f797 ebb6 	blx	27efdc <_stack+0x1fefdc>
  2e7870:	1c01      	adds	r1, r0, #0
  2e7872:	9806      	ldr	r0, [sp, #24]
  2e7874:	f796 efe0 	blx	27e838 <_stack+0x1fe838>
  2e7878:	2800      	cmp	r0, #0
  2e787a:	d0be      	beq.n	2e77fa <_ZN4Race8evaluateEv+0x41a>
  2e787c:	69a3      	ldr	r3, [r4, #24]
  2e787e:	2200      	movs	r2, #0
  2e7880:	4658      	mov	r0, fp
  2e7882:	e7b4      	b.n	2e77ee <_ZN4Race8evaluateEv+0x40e>
  2e7884:	6803      	ldr	r3, [r0, #0]
  2e7886:	2288      	movs	r2, #136
  2e7888:	589b      	ldr	r3, [r3, r2]
  2e788a:	4798      	blx	r3
  2e788c:	2800      	cmp	r0, #0
  2e788e:	d000      	beq.n	2e7892 <_ZN4Race8evaluateEv+0x4b2>
  2e7890:	e75d      	b.n	2e774e <_ZN4Race8evaluateEv+0x36e>
  2e7892:	69a0      	ldr	r0, [r4, #24]
  2e7894:	f7b7 ff44 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2e7898:	2800      	cmp	r0, #0
  2e789a:	d100      	bne.n	2e789e <_ZN4Race8evaluateEv+0x4be>
  2e789c:	e757      	b.n	2e774e <_ZN4Race8evaluateEv+0x36e>
  2e789e:	6933      	ldr	r3, [r6, #16]
  2e78a0:	3301      	adds	r3, #1
  2e78a2:	6133      	str	r3, [r6, #16]
  2e78a4:	e753      	b.n	2e774e <_ZN4Race8evaluateEv+0x36e>
  2e78a6:	42a1      	cmp	r1, r4
  2e78a8:	d000      	beq.n	2e78ac <_ZN4Race8evaluateEv+0x4cc>
  2e78aa:	e723      	b.n	2e76f4 <_ZN4Race8evaluateEv+0x314>
  2e78ac:	2100      	movs	r1, #0
  2e78ae:	af16      	add	r7, sp, #88
  2e78b0:	9116      	str	r1, [sp, #88]
  2e78b2:	6079      	str	r1, [r7, #4]
  2e78b4:	60b9      	str	r1, [r7, #8]
  2e78b6:	5810      	ldr	r0, [r2, r0]
  2e78b8:	58d1      	ldr	r1, [r2, r3]
  2e78ba:	1c3a      	adds	r2, r7, #0
  2e78bc:	f03f fa6c 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  2e78c0:	2800      	cmp	r0, #0
  2e78c2:	d100      	bne.n	2e78c6 <_ZN4Race8evaluateEv+0x4e6>
  2e78c4:	e716      	b.n	2e76f4 <_ZN4Race8evaluateEv+0x314>
  2e78c6:	6870      	ldr	r0, [r6, #4]
  2e78c8:	1c39      	adds	r1, r7, #0
  2e78ca:	6803      	ldr	r3, [r0, #0]
  2e78cc:	6edb      	ldr	r3, [r3, #108]
  2e78ce:	4798      	blx	r3
  2e78d0:	6873      	ldr	r3, [r6, #4]
  2e78d2:	2100      	movs	r1, #0
  2e78d4:	6918      	ldr	r0, [r3, #16]
  2e78d6:	6803      	ldr	r3, [r0, #0]
  2e78d8:	6c9b      	ldr	r3, [r3, #72]
  2e78da:	4798      	blx	r3
  2e78dc:	68b0      	ldr	r0, [r6, #8]
  2e78de:	23a8      	movs	r3, #168
  2e78e0:	6802      	ldr	r2, [r0, #0]
  2e78e2:	58d3      	ldr	r3, [r2, r3]
  2e78e4:	4798      	blx	r3
  2e78e6:	68b0      	ldr	r0, [r6, #8]
  2e78e8:	1c39      	adds	r1, r7, #0
  2e78ea:	6803      	ldr	r3, [r0, #0]
  2e78ec:	6edb      	ldr	r3, [r3, #108]
  2e78ee:	4798      	blx	r3
  2e78f0:	68b0      	ldr	r0, [r6, #8]
  2e78f2:	2101      	movs	r1, #1
  2e78f4:	2201      	movs	r2, #1
  2e78f6:	f7cf f821 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e78fa:	6870      	ldr	r0, [r6, #4]
  2e78fc:	2100      	movs	r1, #0
  2e78fe:	2201      	movs	r2, #1
  2e7900:	f7cf f81c 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e7904:	e6f6      	b.n	2e76f4 <_ZN4Race8evaluateEv+0x314>
  2e7906:	6870      	ldr	r0, [r6, #4]
  2e7908:	23ac      	movs	r3, #172
  2e790a:	6802      	ldr	r2, [r0, #0]
  2e790c:	58d3      	ldr	r3, [r2, r3]
  2e790e:	4798      	blx	r3
  2e7910:	1c39      	adds	r1, r7, #0
  2e7912:	1c30      	adds	r0, r6, #0
  2e7914:	f7ff fcfc 	bl	2e7310 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE>
  2e7918:	6870      	ldr	r0, [r6, #4]
  2e791a:	23a8      	movs	r3, #168
  2e791c:	6802      	ldr	r2, [r0, #0]
  2e791e:	58d3      	ldr	r3, [r2, r3]
  2e7920:	4798      	blx	r3
  2e7922:	6870      	ldr	r0, [r6, #4]
  2e7924:	1c39      	adds	r1, r7, #0
  2e7926:	6803      	ldr	r3, [r0, #0]
  2e7928:	6edb      	ldr	r3, [r3, #108]
  2e792a:	4798      	blx	r3
  2e792c:	e6e2      	b.n	2e76f4 <_ZN4Race8evaluateEv+0x314>
  2e792e:	f796 ef90 	blx	27e850 <_stack+0x1fe850>
  2e7932:	46c0      	nop			(mov r8, r8)
  2e7934:	000005a4 	.word	0x000005a4
  2e7938:	000005e4 	.word	0x000005e4
  2e793c:	aaaaaaab 	.word	0xaaaaaaab
  2e7940:	000005ec 	.word	0x000005ec
  2e7944:	0000059c 	.word	0x0000059c
