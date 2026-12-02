/* _ZN16PhysicAttributes21UpdateEdgesCollisionsEi
 * PhysicAttributes::UpdateEdgesCollisions(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62752
 * Address: 0x002ad245  Size: 0x27c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62752
 * Status: analysis listing
 */

002ad244 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi>:
  2ad244:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ad246:	465f      	mov	r7, fp
  2ad248:	4656      	mov	r6, sl
  2ad24a:	464d      	mov	r5, r9
  2ad24c:	4644      	mov	r4, r8
  2ad24e:	b4f0      	push	{r4, r5, r6, r7}
  2ad250:	4a95      	ldr	r2, [pc, #596]	(2ad4a8 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x264>)
  2ad252:	b091      	sub	sp, #68
  2ad254:	900b      	str	r0, [sp, #44]
  2ad256:	447a      	add	r2, pc
  2ad258:	9201      	str	r2, [sp, #4]
  2ad25a:	910c      	str	r1, [sp, #48]
  2ad25c:	23d0      	movs	r3, #208
  2ad25e:	434b      	muls	r3, r1
  2ad260:	6b02      	ldr	r2, [r0, #48]
  2ad262:	18d2      	adds	r2, r2, r3
  2ad264:	9209      	str	r2, [sp, #36]
  2ad266:	238c      	movs	r3, #140
  2ad268:	5cd3      	ldrb	r3, [r2, r3]
  2ad26a:	2b00      	cmp	r3, #0
  2ad26c:	d100      	bne.n	2ad270 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x2c>
  2ad26e:	e0f7      	b.n	2ad460 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x21c>
  2ad270:	4b8e      	ldr	r3, [pc, #568]	(2ad4ac <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x268>)
  2ad272:	9801      	ldr	r0, [sp, #4]
  2ad274:	1c14      	adds	r4, r2, #0
  2ad276:	345c      	adds	r4, #92
  2ad278:	2600      	movs	r6, #0
  2ad27a:	2790      	movs	r7, #144
  2ad27c:	469a      	mov	sl, r3
  2ad27e:	46b0      	mov	r8, r6
  2ad280:	1c25      	adds	r5, r4, #0
  2ad282:	4681      	mov	r9, r0
  2ad284:	6829      	ldr	r1, [r5, #0]
  2ad286:	2900      	cmp	r1, #0
  2ad288:	d014      	beq.n	2ad2b4 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x70>
  2ad28a:	59cc      	ldr	r4, [r1, r7]
  2ad28c:	2c00      	cmp	r4, #0
  2ad28e:	d009      	beq.n	2ad2a4 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x60>
  2ad290:	1c20      	adds	r0, r4, #0
  2ad292:	f7e1 fa7f 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  2ad296:	1c20      	adds	r0, r4, #0
  2ad298:	f7e2 f98e 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  2ad29c:	682b      	ldr	r3, [r5, #0]
  2ad29e:	4641      	mov	r1, r8
  2ad2a0:	51d9      	str	r1, [r3, r7]
  2ad2a2:	6829      	ldr	r1, [r5, #0]
  2ad2a4:	464a      	mov	r2, r9
  2ad2a6:	4452      	add	r2, sl
  2ad2a8:	6813      	ldr	r3, [r2, #0]
  2ad2aa:	6818      	ldr	r0, [r3, #0]
  2ad2ac:	f2bf fc58 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  2ad2b0:	4643      	mov	r3, r8
  2ad2b2:	602b      	str	r3, [r5, #0]
  2ad2b4:	3601      	adds	r6, #1
  2ad2b6:	3504      	adds	r5, #4
  2ad2b8:	2e0c      	cmp	r6, #12
  2ad2ba:	d1e3      	bne.n	2ad284 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x40>
  2ad2bc:	4e7c      	ldr	r6, [pc, #496]	(2ad4b0 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x26c>)
  2ad2be:	9801      	ldr	r0, [sp, #4]
  2ad2c0:	9d09      	ldr	r5, [sp, #36]
  2ad2c2:	ac0e      	add	r4, sp, #56
  2ad2c4:	5983      	ldr	r3, [r0, r6]
  2ad2c6:	882a      	ldrh	r2, [r5, #0]
  2ad2c8:	9603      	str	r6, [sp, #12]
  2ad2ca:	681b      	ldr	r3, [r3, #0]
  2ad2cc:	0092      	lsls	r2, r2, #2
  2ad2ce:	2618      	movs	r6, #24
  2ad2d0:	58d3      	ldr	r3, [r2, r3]
  2ad2d2:	886a      	ldrh	r2, [r5, #2]
  2ad2d4:	2514      	movs	r5, #20
  2ad2d6:	2028      	movs	r0, #40
  2ad2d8:	0051      	lsls	r1, r2, #1
  2ad2da:	5ac9      	ldrh	r1, [r1, r3]
  2ad2dc:	9105      	str	r1, [sp, #20]
  2ad2de:	4669      	mov	r1, sp
  2ad2e0:	5a69      	ldrh	r1, [r5, r1]
  2ad2e2:	466d      	mov	r5, sp
  2ad2e4:	8021      	strh	r1, [r4, #0]
  2ad2e6:	1c51      	adds	r1, r2, #1
  2ad2e8:	0049      	lsls	r1, r1, #1
  2ad2ea:	5ac9      	ldrh	r1, [r1, r3]
  2ad2ec:	3202      	adds	r2, #2
  2ad2ee:	0052      	lsls	r2, r2, #1
  2ad2f0:	9106      	str	r1, [sp, #24]
  2ad2f2:	5b75      	ldrh	r5, [r6, r5]
  2ad2f4:	466e      	mov	r6, sp
  2ad2f6:	990c      	ldr	r1, [sp, #48]
  2ad2f8:	8065      	strh	r5, [r4, #2]
  2ad2fa:	5ad2      	ldrh	r2, [r2, r3]
  2ad2fc:	920a      	str	r2, [sp, #40]
  2ad2fe:	5b86      	ldrh	r6, [r0, r6]
  2ad300:	9a05      	ldr	r2, [sp, #20]
  2ad302:	980b      	ldr	r0, [sp, #44]
  2ad304:	80a6      	strh	r6, [r4, #4]
  2ad306:	f7ff fbef 	bl	2acae8 <_ZN16PhysicAttributes18AddCollisionShapesEit>
  2ad30a:	980b      	ldr	r0, [sp, #44]
  2ad30c:	990c      	ldr	r1, [sp, #48]
  2ad30e:	9a06      	ldr	r2, [sp, #24]
  2ad310:	f7ff fbea 	bl	2acae8 <_ZN16PhysicAttributes18AddCollisionShapesEit>
  2ad314:	980b      	ldr	r0, [sp, #44]
  2ad316:	990c      	ldr	r1, [sp, #48]
  2ad318:	9a0a      	ldr	r2, [sp, #40]
  2ad31a:	f7ff fbe5 	bl	2acae8 <_ZN16PhysicAttributes18AddCollisionShapesEit>
  2ad31e:	4965      	ldr	r1, [pc, #404]	(2ad4b4 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x270>)
  2ad320:	4a65      	ldr	r2, [pc, #404]	(2ad4b8 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x274>)
  2ad322:	2000      	movs	r0, #0
  2ad324:	9402      	str	r4, [sp, #8]
  2ad326:	9007      	str	r0, [sp, #28]
  2ad328:	910d      	str	r1, [sp, #52]
  2ad32a:	4693      	mov	fp, r2
  2ad32c:	9b09      	ldr	r3, [sp, #36]
  2ad32e:	9d01      	ldr	r5, [sp, #4]
  2ad330:	9e0d      	ldr	r6, [sp, #52]
  2ad332:	885c      	ldrh	r4, [r3, #2]
  2ad334:	881f      	ldrh	r7, [r3, #0]
  2ad336:	59ab      	ldr	r3, [r5, r6]
  2ad338:	2103      	movs	r1, #3
  2ad33a:	00bd      	lsls	r5, r7, #2
  2ad33c:	681e      	ldr	r6, [r3, #0]
  2ad33e:	5970      	ldr	r0, [r6, r5]
  2ad340:	4680      	mov	r8, r0
  2ad342:	1c20      	adds	r0, r4, #0
  2ad344:	f7d1 ee8c 	blx	27f060 <_stack+0x1ff060>
  2ad348:	9a07      	ldr	r2, [sp, #28]
  2ad34a:	4641      	mov	r1, r8
  2ad34c:	0400      	lsls	r0, r0, #16
  2ad34e:	588b      	ldr	r3, [r1, r2]
  2ad350:	0bc0      	lsrs	r0, r0, #15
  2ad352:	5ac2      	ldrh	r2, [r0, r3]
  2ad354:	465b      	mov	r3, fp
  2ad356:	4013      	ands	r3, r2
  2ad358:	0059      	lsls	r1, r3, #1
  2ad35a:	18c9      	adds	r1, r1, r3
  2ad35c:	4b57      	ldr	r3, [pc, #348]	(2ad4bc <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x278>)
  2ad35e:	468a      	mov	sl, r1
  2ad360:	459a      	cmp	sl, r3
  2ad362:	d074      	beq.n	2ad44e <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x20a>
  2ad364:	9801      	ldr	r0, [sp, #4]
  2ad366:	9903      	ldr	r1, [sp, #12]
  2ad368:	0b52      	lsrs	r2, r2, #13
  2ad36a:	9208      	str	r2, [sp, #32]
  2ad36c:	5843      	ldr	r3, [r0, r1]
  2ad36e:	0061      	lsls	r1, r4, #1
  2ad370:	681a      	ldr	r2, [r3, #0]
  2ad372:	9b08      	ldr	r3, [sp, #32]
  2ad374:	009b      	lsls	r3, r3, #2
  2ad376:	4699      	mov	r9, r3
  2ad378:	5953      	ldr	r3, [r2, r5]
  2ad37a:	4655      	mov	r5, sl
  2ad37c:	5ac8      	ldrh	r0, [r1, r3]
  2ad37e:	1c61      	adds	r1, r4, #1
  2ad380:	0049      	lsls	r1, r1, #1
  2ad382:	18c9      	adds	r1, r1, r3
  2ad384:	468c      	mov	ip, r1
  2ad386:	1ca1      	adds	r1, r4, #2
  2ad388:	0049      	lsls	r1, r1, #1
  2ad38a:	185b      	adds	r3, r3, r1
  2ad38c:	4698      	mov	r8, r3
  2ad38e:	006b      	lsls	r3, r5, #1
  2ad390:	464d      	mov	r5, r9
  2ad392:	5951      	ldr	r1, [r2, r5]
  2ad394:	9600      	str	r6, [sp, #0]
  2ad396:	18c9      	adds	r1, r1, r3
  2ad398:	2300      	movs	r3, #0
  2ad39a:	880a      	ldrh	r2, [r1, #0]
  2ad39c:	4290      	cmp	r0, r2
  2ad39e:	d008      	beq.n	2ad3b2 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x16e>
  2ad3a0:	4666      	mov	r6, ip
  2ad3a2:	8835      	ldrh	r5, [r6, #0]
  2ad3a4:	4295      	cmp	r5, r2
  2ad3a6:	d004      	beq.n	2ad3b2 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x16e>
  2ad3a8:	4646      	mov	r6, r8
  2ad3aa:	8835      	ldrh	r5, [r6, #0]
  2ad3ac:	4295      	cmp	r5, r2
  2ad3ae:	d000      	beq.n	2ad3b2 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x16e>
  2ad3b0:	e070      	b.n	2ad494 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x250>
  2ad3b2:	3301      	adds	r3, #1
  2ad3b4:	3102      	adds	r1, #2
  2ad3b6:	2b03      	cmp	r3, #3
  2ad3b8:	d1ef      	bne.n	2ad39a <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x156>
  2ad3ba:	9e00      	ldr	r6, [sp, #0]
  2ad3bc:	464a      	mov	r2, r9
  2ad3be:	9400      	str	r4, [sp, #0]
  2ad3c0:	9704      	str	r7, [sp, #16]
  2ad3c2:	58b6      	ldr	r6, [r6, r2]
  2ad3c4:	46b1      	mov	r9, r6
  2ad3c6:	2400      	movs	r4, #0
  2ad3c8:	4650      	mov	r0, sl
  2ad3ca:	2103      	movs	r1, #3
  2ad3cc:	f7d1 ea16 	blx	27e7fc <_stack+0x1fe7fc>
  2ad3d0:	00a5      	lsls	r5, r4, #2
  2ad3d2:	464e      	mov	r6, r9
  2ad3d4:	59ab      	ldr	r3, [r5, r6]
  2ad3d6:	0040      	lsls	r0, r0, #1
  2ad3d8:	5ac6      	ldrh	r6, [r0, r3]
  2ad3da:	465b      	mov	r3, fp
  2ad3dc:	4837      	ldr	r0, [pc, #220]	(2ad4bc <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x278>)
  2ad3de:	4033      	ands	r3, r6
  2ad3e0:	005d      	lsls	r5, r3, #1
  2ad3e2:	18ed      	adds	r5, r5, r3
  2ad3e4:	4285      	cmp	r5, r0
  2ad3e6:	d032      	beq.n	2ad44e <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x20a>
  2ad3e8:	9900      	ldr	r1, [sp, #0]
  2ad3ea:	0b76      	lsrs	r6, r6, #13
  2ad3ec:	42a9      	cmp	r1, r5
  2ad3ee:	d017      	beq.n	2ad420 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x1dc>
  2ad3f0:	00b0      	lsls	r0, r6, #2
  2ad3f2:	9b02      	ldr	r3, [sp, #8]
  2ad3f4:	4680      	mov	r8, r0
  2ad3f6:	9a01      	ldr	r2, [sp, #4]
  2ad3f8:	9803      	ldr	r0, [sp, #12]
  2ad3fa:	8819      	ldrh	r1, [r3, #0]
  2ad3fc:	5813      	ldr	r3, [r2, r0]
  2ad3fe:	4642      	mov	r2, r8
  2ad400:	2000      	movs	r0, #0
  2ad402:	681b      	ldr	r3, [r3, #0]
  2ad404:	589f      	ldr	r7, [r3, r2]
  2ad406:	006b      	lsls	r3, r5, #1
  2ad408:	18fb      	adds	r3, r7, r3
  2ad40a:	881a      	ldrh	r2, [r3, #0]
  2ad40c:	428a      	cmp	r2, r1
  2ad40e:	d00e      	beq.n	2ad42e <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x1ea>
  2ad410:	3001      	adds	r0, #1
  2ad412:	3302      	adds	r3, #2
  2ad414:	2803      	cmp	r0, #3
  2ad416:	d1f8      	bne.n	2ad40a <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x1c6>
  2ad418:	3401      	adds	r4, #1
  2ad41a:	2c02      	cmp	r4, #2
  2ad41c:	ddd4      	ble.n	2ad3c8 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x184>
  2ad41e:	e7d2      	b.n	2ad3c6 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x182>
  2ad420:	9a04      	ldr	r2, [sp, #16]
  2ad422:	42b2      	cmp	r2, r6
  2ad424:	d1e4      	bne.n	2ad3f0 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x1ac>
  2ad426:	3401      	adds	r4, #1
  2ad428:	2c02      	cmp	r4, #2
  2ad42a:	ddcd      	ble.n	2ad3c8 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x184>
  2ad42c:	e7cb      	b.n	2ad3c6 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x182>
  2ad42e:	3002      	adds	r0, #2
  2ad430:	2103      	movs	r1, #3
  2ad432:	f7d1 ec7e 	blx	27ed30 <_stack+0x1fed30>
  2ad436:	1949      	adds	r1, r1, r5
  2ad438:	0049      	lsls	r1, r1, #1
  2ad43a:	5bca      	ldrh	r2, [r1, r7]
  2ad43c:	9b05      	ldr	r3, [sp, #20]
  2ad43e:	4293      	cmp	r3, r2
  2ad440:	d005      	beq.n	2ad44e <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x20a>
  2ad442:	9806      	ldr	r0, [sp, #24]
  2ad444:	4290      	cmp	r0, r2
  2ad446:	d002      	beq.n	2ad44e <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x20a>
  2ad448:	990a      	ldr	r1, [sp, #40]
  2ad44a:	4291      	cmp	r1, r2
  2ad44c:	d10f      	bne.n	2ad46e <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x22a>
  2ad44e:	9807      	ldr	r0, [sp, #28]
  2ad450:	9902      	ldr	r1, [sp, #8]
  2ad452:	3004      	adds	r0, #4
  2ad454:	3102      	adds	r1, #2
  2ad456:	9007      	str	r0, [sp, #28]
  2ad458:	9102      	str	r1, [sp, #8]
  2ad45a:	280c      	cmp	r0, #12
  2ad45c:	d000      	beq.n	2ad460 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x21c>
  2ad45e:	e765      	b.n	2ad32c <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0xe8>
  2ad460:	b011      	add	sp, #68
  2ad462:	bc3c      	pop	{r2, r3, r4, r5}
  2ad464:	4690      	mov	r8, r2
  2ad466:	4699      	mov	r9, r3
  2ad468:	46a2      	mov	sl, r4
  2ad46a:	46ab      	mov	fp, r5
  2ad46c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ad46e:	980b      	ldr	r0, [sp, #44]
  2ad470:	990c      	ldr	r1, [sp, #48]
  2ad472:	f7ff fb39 	bl	2acae8 <_ZN16PhysicAttributes18AddCollisionShapesEit>
  2ad476:	9a01      	ldr	r2, [sp, #4]
  2ad478:	980d      	ldr	r0, [sp, #52]
  2ad47a:	4641      	mov	r1, r8
  2ad47c:	2401      	movs	r4, #1
  2ad47e:	5813      	ldr	r3, [r2, r0]
  2ad480:	9a08      	ldr	r2, [sp, #32]
  2ad482:	681b      	ldr	r3, [r3, #0]
  2ad484:	585b      	ldr	r3, [r3, r1]
  2ad486:	9204      	str	r2, [sp, #16]
  2ad488:	9608      	str	r6, [sp, #32]
  2ad48a:	4699      	mov	r9, r3
  2ad48c:	4653      	mov	r3, sl
  2ad48e:	9300      	str	r3, [sp, #0]
  2ad490:	46aa      	mov	sl, r5
  2ad492:	e799      	b.n	2ad3c8 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x184>
  2ad494:	980b      	ldr	r0, [sp, #44]
  2ad496:	990c      	ldr	r1, [sp, #48]
  2ad498:	f7ff fb26 	bl	2acae8 <_ZN16PhysicAttributes18AddCollisionShapesEit>
  2ad49c:	9801      	ldr	r0, [sp, #4]
  2ad49e:	990d      	ldr	r1, [sp, #52]
  2ad4a0:	5843      	ldr	r3, [r0, r1]
  2ad4a2:	681e      	ldr	r6, [r3, #0]
  2ad4a4:	e78a      	b.n	2ad3bc <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi+0x178>
  2ad4a6:	46c0      	nop			(mov r8, r8)
  2ad4a8:	003c692e 	.word	0x003c692e
  2ad4ac:	000012ac 	.word	0x000012ac
  2ad4b0:	000024c4 	.word	0x000024c4
  2ad4b4:	00003640 	.word	0x00003640
  2ad4b8:	00001fff 	.word	0x00001fff
  2ad4bc:	00005ffd 	.word	0x00005ffd
