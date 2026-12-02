/* _ZNK12TargetMarker4drawEv
 * TargetMarker::draw() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58154
 * Address: 0x002bf211  Size: 0x350
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:TargetMarker
 * Source file candidate: TargetMarker.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58154
 * Status: analysis listing
 */

002bf210 <_ZNK12TargetMarker4drawEv>:
  2bf210:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bf212:	465f      	mov	r7, fp
  2bf214:	4656      	mov	r6, sl
  2bf216:	464d      	mov	r5, r9
  2bf218:	4644      	mov	r4, r8
  2bf21a:	b4f0      	push	{r4, r5, r6, r7}
  2bf21c:	7c02      	ldrb	r2, [r0, #16]
  2bf21e:	2301      	movs	r3, #1
  2bf220:	4ecd      	ldr	r6, [pc, #820]	(2bf558 <_ZNK12TargetMarker4drawEv+0x348>)
  2bf222:	4053      	eors	r3, r2
  2bf224:	061b      	lsls	r3, r3, #24
  2bf226:	0e1b      	lsrs	r3, r3, #24
  2bf228:	447e      	add	r6, pc
  2bf22a:	b0c5      	sub	sp, #276
  2bf22c:	1c04      	adds	r4, r0, #0
  2bf22e:	469a      	mov	sl, r3
  2bf230:	2b00      	cmp	r3, #0
  2bf232:	d000      	beq.n	2bf236 <_ZNK12TargetMarker4drawEv+0x26>
  2bf234:	e189      	b.n	2bf54a <_ZNK12TargetMarker4drawEv+0x33a>
  2bf236:	f7c3 f8e7 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bf23a:	68a1      	ldr	r1, [r4, #8]
  2bf23c:	6820      	ldr	r0, [r4, #0]
  2bf23e:	f0a4 f92b 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bf242:	1c03      	adds	r3, r0, #0
  2bf244:	7d59      	ldrb	r1, [r3, #21]
  2bf246:	7d1a      	ldrb	r2, [r3, #20]
  2bf248:	6820      	ldr	r0, [r4, #0]
  2bf24a:	0209      	lsls	r1, r1, #8
  2bf24c:	4311      	orrs	r1, r2
  2bf24e:	0409      	lsls	r1, r1, #16
  2bf250:	1409      	asrs	r1, r1, #16
  2bf252:	f0a4 f929 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bf256:	1c03      	adds	r3, r0, #0
  2bf258:	7859      	ldrb	r1, [r3, #1]
  2bf25a:	781a      	ldrb	r2, [r3, #0]
  2bf25c:	6820      	ldr	r0, [r4, #0]
  2bf25e:	0209      	lsls	r1, r1, #8
  2bf260:	4311      	orrs	r1, r2
  2bf262:	f0a4 f927 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bf266:	6962      	ldr	r2, [r4, #20]
  2bf268:	ad2d      	add	r5, sp, #180
  2bf26a:	4683      	mov	fp, r0
  2bf26c:	9208      	str	r2, [sp, #32]
  2bf26e:	69a3      	ldr	r3, [r4, #24]
  2bf270:	2240      	movs	r2, #64
  2bf272:	1c28      	adds	r0, r5, #0
  2bf274:	2100      	movs	r1, #0
  2bf276:	4691      	mov	r9, r2
  2bf278:	9307      	str	r3, [sp, #28]
  2bf27a:	f7bf eb6e 	blx	27e958 <_stack+0x1fe958>
  2bf27e:	23fe      	movs	r3, #254
  2bf280:	059b      	lsls	r3, r3, #22
  2bf282:	616b      	str	r3, [r5, #20]
  2bf284:	62ab      	str	r3, [r5, #40]
  2bf286:	63eb      	str	r3, [r5, #60]
  2bf288:	932d      	str	r3, [sp, #180]
  2bf28a:	4698      	mov	r8, r3
  2bf28c:	464a      	mov	r2, r9
  2bf28e:	2301      	movs	r3, #1
  2bf290:	54ab      	strb	r3, [r5, r2]
  2bf292:	68e3      	ldr	r3, [r4, #12]
  2bf294:	2700      	movs	r7, #0
  2bf296:	a941      	add	r1, sp, #260
  2bf298:	608b      	str	r3, [r1, #8]
  2bf29a:	604f      	str	r7, [r1, #4]
  2bf29c:	1c28      	adds	r0, r5, #0
  2bf29e:	9741      	str	r7, [sp, #260]
  2bf2a0:	f7ff feea 	bl	2bf078 <_ZN6glitch4core8CMatrix4IfE18setRotationRadiansERKNS0_8vector3dIfEE>
  2bf2a4:	9a08      	ldr	r2, [sp, #32]
  2bf2a6:	4250      	negs	r0, r2
  2bf2a8:	f7bf ed72 	blx	27ed90 <_stack+0x1fed90>
  2bf2ac:	9b07      	ldr	r3, [sp, #28]
  2bf2ae:	9004      	str	r0, [sp, #16]
  2bf2b0:	4258      	negs	r0, r3
  2bf2b2:	f7bf ed6e 	blx	27ed90 <_stack+0x1fed90>
  2bf2b6:	992d      	ldr	r1, [sp, #180]
  2bf2b8:	9003      	str	r0, [sp, #12]
  2bf2ba:	9804      	ldr	r0, [sp, #16]
  2bf2bc:	f7bf ef66 	blx	27f18c <_stack+0x1ff18c>
  2bf2c0:	6929      	ldr	r1, [r5, #16]
  2bf2c2:	9005      	str	r0, [sp, #20]
  2bf2c4:	9803      	ldr	r0, [sp, #12]
  2bf2c6:	f7bf ef62 	blx	27f18c <_stack+0x1ff18c>
  2bf2ca:	1c01      	adds	r1, r0, #0
  2bf2cc:	9805      	ldr	r0, [sp, #20]
  2bf2ce:	f7bf ee86 	blx	27efdc <_stack+0x1fefdc>
  2bf2d2:	1c39      	adds	r1, r7, #0
  2bf2d4:	9005      	str	r0, [sp, #20]
  2bf2d6:	6a28      	ldr	r0, [r5, #32]
  2bf2d8:	f7bf ef58 	blx	27f18c <_stack+0x1ff18c>
  2bf2dc:	1c01      	adds	r1, r0, #0
  2bf2de:	9805      	ldr	r0, [sp, #20]
  2bf2e0:	f7bf ee7c 	blx	27efdc <_stack+0x1fefdc>
  2bf2e4:	6869      	ldr	r1, [r5, #4]
  2bf2e6:	9005      	str	r0, [sp, #20]
  2bf2e8:	9804      	ldr	r0, [sp, #16]
  2bf2ea:	f7bf ef50 	blx	27f18c <_stack+0x1ff18c>
  2bf2ee:	6969      	ldr	r1, [r5, #20]
  2bf2f0:	9006      	str	r0, [sp, #24]
  2bf2f2:	9803      	ldr	r0, [sp, #12]
  2bf2f4:	f7bf ef4a 	blx	27f18c <_stack+0x1ff18c>
  2bf2f8:	1c01      	adds	r1, r0, #0
  2bf2fa:	9806      	ldr	r0, [sp, #24]
  2bf2fc:	f7bf ee6e 	blx	27efdc <_stack+0x1fefdc>
  2bf300:	1c39      	adds	r1, r7, #0
  2bf302:	9006      	str	r0, [sp, #24]
  2bf304:	6a68      	ldr	r0, [r5, #36]
  2bf306:	f7bf ef42 	blx	27f18c <_stack+0x1ff18c>
  2bf30a:	1c01      	adds	r1, r0, #0
  2bf30c:	9806      	ldr	r0, [sp, #24]
  2bf30e:	f7bf ee66 	blx	27efdc <_stack+0x1fefdc>
  2bf312:	68a9      	ldr	r1, [r5, #8]
  2bf314:	9006      	str	r0, [sp, #24]
  2bf316:	9804      	ldr	r0, [sp, #16]
  2bf318:	f7bf ef38 	blx	27f18c <_stack+0x1ff18c>
  2bf31c:	69a9      	ldr	r1, [r5, #24]
  2bf31e:	9004      	str	r0, [sp, #16]
  2bf320:	9803      	ldr	r0, [sp, #12]
  2bf322:	f7bf ef34 	blx	27f18c <_stack+0x1ff18c>
  2bf326:	1c01      	adds	r1, r0, #0
  2bf328:	9804      	ldr	r0, [sp, #16]
  2bf32a:	f7bf ee58 	blx	27efdc <_stack+0x1fefdc>
  2bf32e:	1c39      	adds	r1, r7, #0
  2bf330:	9003      	str	r0, [sp, #12]
  2bf332:	6aa8      	ldr	r0, [r5, #40]
  2bf334:	f7bf ef2a 	blx	27f18c <_stack+0x1ff18c>
  2bf338:	1c01      	adds	r1, r0, #0
  2bf33a:	9803      	ldr	r0, [sp, #12]
  2bf33c:	f7bf ee4e 	blx	27efdc <_stack+0x1fefdc>
  2bf340:	4653      	mov	r3, sl
  2bf342:	464a      	mov	r2, r9
  2bf344:	54ab      	strb	r3, [r5, r2]
  2bf346:	9009      	str	r0, [sp, #36]
  2bf348:	9808      	ldr	r0, [sp, #32]
  2bf34a:	f7bf ed22 	blx	27ed90 <_stack+0x1fed90>
  2bf34e:	9004      	str	r0, [sp, #16]
  2bf350:	9807      	ldr	r0, [sp, #28]
  2bf352:	f7bf ed1e 	blx	27ed90 <_stack+0x1fed90>
  2bf356:	9905      	ldr	r1, [sp, #20]
  2bf358:	9003      	str	r0, [sp, #12]
  2bf35a:	9804      	ldr	r0, [sp, #16]
  2bf35c:	f7bf ee3e 	blx	27efdc <_stack+0x1fefdc>
  2bf360:	9906      	ldr	r1, [sp, #24]
  2bf362:	6328      	str	r0, [r5, #48]
  2bf364:	9803      	ldr	r0, [sp, #12]
  2bf366:	f7bf ee3a 	blx	27efdc <_stack+0x1fefdc>
  2bf36a:	1c39      	adds	r1, r7, #0
  2bf36c:	6368      	str	r0, [r5, #52]
  2bf36e:	9809      	ldr	r0, [sp, #36]
  2bf370:	f7bf ee34 	blx	27efdc <_stack+0x1fefdc>
  2bf374:	4b79      	ldr	r3, [pc, #484]	(2bf55c <_ZNK12TargetMarker4drawEv+0x34c>)
  2bf376:	63a8      	str	r0, [r5, #56]
  2bf378:	1c29      	adds	r1, r5, #0
  2bf37a:	58f3      	ldr	r3, [r6, r3]
  2bf37c:	2241      	movs	r2, #65
  2bf37e:	465e      	mov	r6, fp
  2bf380:	1c18      	adds	r0, r3, #0
  2bf382:	9304      	str	r3, [sp, #16]
  2bf384:	f7bf ec92 	blx	27ecac <_stack+0x1fecac>
  2bf388:	79f3      	ldrb	r3, [r6, #7]
  2bf38a:	79b5      	ldrb	r5, [r6, #6]
  2bf38c:	6962      	ldr	r2, [r4, #20]
  2bf38e:	021b      	lsls	r3, r3, #8
  2bf390:	432b      	orrs	r3, r5
  2bf392:	041b      	lsls	r3, r3, #16
  2bf394:	145b      	asrs	r3, r3, #17
  2bf396:	3202      	adds	r2, #2
  2bf398:	1ad2      	subs	r2, r2, r3
  2bf39a:	465b      	mov	r3, fp
  2bf39c:	7a5b      	ldrb	r3, [r3, #9]
  2bf39e:	7a36      	ldrb	r6, [r6, #8]
  2bf3a0:	69a5      	ldr	r5, [r4, #24]
  2bf3a2:	021b      	lsls	r3, r3, #8
  2bf3a4:	4333      	orrs	r3, r6
  2bf3a6:	041b      	lsls	r3, r3, #16
  2bf3a8:	3502      	adds	r5, #2
  2bf3aa:	145b      	asrs	r3, r3, #17
  2bf3ac:	6820      	ldr	r0, [r4, #0]
  2bf3ae:	68a1      	ldr	r1, [r4, #8]
  2bf3b0:	1aeb      	subs	r3, r5, r3
  2bf3b2:	4655      	mov	r5, sl
  2bf3b4:	9500      	str	r5, [sp, #0]
  2bf3b6:	f0a5 fa05 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2bf3ba:	6861      	ldr	r1, [r4, #4]
  2bf3bc:	6820      	ldr	r0, [r4, #0]
  2bf3be:	f0a4 f86b 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bf3c2:	1c03      	adds	r3, r0, #0
  2bf3c4:	7d59      	ldrb	r1, [r3, #21]
  2bf3c6:	7d1a      	ldrb	r2, [r3, #20]
  2bf3c8:	6820      	ldr	r0, [r4, #0]
  2bf3ca:	0209      	lsls	r1, r1, #8
  2bf3cc:	4311      	orrs	r1, r2
  2bf3ce:	0409      	lsls	r1, r1, #16
  2bf3d0:	1409      	asrs	r1, r1, #16
  2bf3d2:	f0a4 f869 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bf3d6:	1c03      	adds	r3, r0, #0
  2bf3d8:	7859      	ldrb	r1, [r3, #1]
  2bf3da:	781a      	ldrb	r2, [r3, #0]
  2bf3dc:	6820      	ldr	r0, [r4, #0]
  2bf3de:	0209      	lsls	r1, r1, #8
  2bf3e0:	4311      	orrs	r1, r2
  2bf3e2:	f0a4 f867 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bf3e6:	6962      	ldr	r2, [r4, #20]
  2bf3e8:	ad1c      	add	r5, sp, #112
  2bf3ea:	1c06      	adds	r6, r0, #0
  2bf3ec:	9208      	str	r2, [sp, #32]
  2bf3ee:	69a3      	ldr	r3, [r4, #24]
  2bf3f0:	1c28      	adds	r0, r5, #0
  2bf3f2:	2100      	movs	r1, #0
  2bf3f4:	2240      	movs	r2, #64
  2bf3f6:	9307      	str	r3, [sp, #28]
  2bf3f8:	f7bf eaae 	blx	27e958 <_stack+0x1fe958>
  2bf3fc:	4642      	mov	r2, r8
  2bf3fe:	616a      	str	r2, [r5, #20]
  2bf400:	62aa      	str	r2, [r5, #40]
  2bf402:	63ea      	str	r2, [r5, #60]
  2bf404:	921c      	str	r2, [sp, #112]
  2bf406:	464b      	mov	r3, r9
  2bf408:	2201      	movs	r2, #1
  2bf40a:	54ea      	strb	r2, [r5, r3]
  2bf40c:	68e3      	ldr	r3, [r4, #12]
  2bf40e:	a93e      	add	r1, sp, #248
  2bf410:	604f      	str	r7, [r1, #4]
  2bf412:	608b      	str	r3, [r1, #8]
  2bf414:	1c28      	adds	r0, r5, #0
  2bf416:	973e      	str	r7, [sp, #248]
  2bf418:	f7ff fe2e 	bl	2bf078 <_ZN6glitch4core8CMatrix4IfE18setRotationRadiansERKNS0_8vector3dIfEE>
  2bf41c:	9b08      	ldr	r3, [sp, #32]
  2bf41e:	4258      	negs	r0, r3
  2bf420:	f7bf ecb6 	blx	27ed90 <_stack+0x1fed90>
  2bf424:	9a07      	ldr	r2, [sp, #28]
  2bf426:	4683      	mov	fp, r0
  2bf428:	4250      	negs	r0, r2
  2bf42a:	f7bf ecb2 	blx	27ed90 <_stack+0x1fed90>
  2bf42e:	991c      	ldr	r1, [sp, #112]
  2bf430:	9003      	str	r0, [sp, #12]
  2bf432:	4658      	mov	r0, fp
  2bf434:	f7bf eeaa 	blx	27f18c <_stack+0x1ff18c>
  2bf438:	6929      	ldr	r1, [r5, #16]
  2bf43a:	9005      	str	r0, [sp, #20]
  2bf43c:	9803      	ldr	r0, [sp, #12]
  2bf43e:	f7bf eea6 	blx	27f18c <_stack+0x1ff18c>
  2bf442:	1c01      	adds	r1, r0, #0
  2bf444:	9805      	ldr	r0, [sp, #20]
  2bf446:	f7bf edca 	blx	27efdc <_stack+0x1fefdc>
  2bf44a:	1c39      	adds	r1, r7, #0
  2bf44c:	9005      	str	r0, [sp, #20]
  2bf44e:	6a28      	ldr	r0, [r5, #32]
  2bf450:	f7bf ee9c 	blx	27f18c <_stack+0x1ff18c>
  2bf454:	1c01      	adds	r1, r0, #0
  2bf456:	9805      	ldr	r0, [sp, #20]
  2bf458:	f7bf edc0 	blx	27efdc <_stack+0x1fefdc>
  2bf45c:	6869      	ldr	r1, [r5, #4]
  2bf45e:	9005      	str	r0, [sp, #20]
  2bf460:	4658      	mov	r0, fp
  2bf462:	f7bf ee94 	blx	27f18c <_stack+0x1ff18c>
  2bf466:	6969      	ldr	r1, [r5, #20]
  2bf468:	9006      	str	r0, [sp, #24]
  2bf46a:	9803      	ldr	r0, [sp, #12]
  2bf46c:	f7bf ee8e 	blx	27f18c <_stack+0x1ff18c>
  2bf470:	1c01      	adds	r1, r0, #0
  2bf472:	9806      	ldr	r0, [sp, #24]
  2bf474:	f7bf edb2 	blx	27efdc <_stack+0x1fefdc>
  2bf478:	1c39      	adds	r1, r7, #0
  2bf47a:	9006      	str	r0, [sp, #24]
  2bf47c:	6a68      	ldr	r0, [r5, #36]
  2bf47e:	f7bf ee86 	blx	27f18c <_stack+0x1ff18c>
  2bf482:	1c01      	adds	r1, r0, #0
  2bf484:	9806      	ldr	r0, [sp, #24]
  2bf486:	f7bf edaa 	blx	27efdc <_stack+0x1fefdc>
  2bf48a:	68a9      	ldr	r1, [r5, #8]
  2bf48c:	9006      	str	r0, [sp, #24]
  2bf48e:	4658      	mov	r0, fp
  2bf490:	f7bf ee7c 	blx	27f18c <_stack+0x1ff18c>
  2bf494:	69a9      	ldr	r1, [r5, #24]
  2bf496:	4683      	mov	fp, r0
  2bf498:	9803      	ldr	r0, [sp, #12]
  2bf49a:	f7bf ee78 	blx	27f18c <_stack+0x1ff18c>
  2bf49e:	1c01      	adds	r1, r0, #0
  2bf4a0:	4658      	mov	r0, fp
  2bf4a2:	f7bf ed9c 	blx	27efdc <_stack+0x1fefdc>
  2bf4a6:	1c39      	adds	r1, r7, #0
  2bf4a8:	4683      	mov	fp, r0
  2bf4aa:	6aa8      	ldr	r0, [r5, #40]
  2bf4ac:	f7bf ee6e 	blx	27f18c <_stack+0x1ff18c>
  2bf4b0:	1c01      	adds	r1, r0, #0
  2bf4b2:	4658      	mov	r0, fp
  2bf4b4:	f7bf ed92 	blx	27efdc <_stack+0x1fefdc>
  2bf4b8:	464b      	mov	r3, r9
  2bf4ba:	4652      	mov	r2, sl
  2bf4bc:	9009      	str	r0, [sp, #36]
  2bf4be:	54ea      	strb	r2, [r5, r3]
  2bf4c0:	9808      	ldr	r0, [sp, #32]
  2bf4c2:	f7bf ec66 	blx	27ed90 <_stack+0x1fed90>
  2bf4c6:	4683      	mov	fp, r0
  2bf4c8:	9807      	ldr	r0, [sp, #28]
  2bf4ca:	f7bf ec62 	blx	27ed90 <_stack+0x1fed90>
  2bf4ce:	9905      	ldr	r1, [sp, #20]
  2bf4d0:	9003      	str	r0, [sp, #12]
  2bf4d2:	4658      	mov	r0, fp
  2bf4d4:	f7bf ed82 	blx	27efdc <_stack+0x1fefdc>
  2bf4d8:	9906      	ldr	r1, [sp, #24]
  2bf4da:	6328      	str	r0, [r5, #48]
  2bf4dc:	9803      	ldr	r0, [sp, #12]
  2bf4de:	f7bf ed7e 	blx	27efdc <_stack+0x1fefdc>
  2bf4e2:	1c39      	adds	r1, r7, #0
  2bf4e4:	6368      	str	r0, [r5, #52]
  2bf4e6:	9809      	ldr	r0, [sp, #36]
  2bf4e8:	f7bf ed78 	blx	27efdc <_stack+0x1fefdc>
  2bf4ec:	1c29      	adds	r1, r5, #0
  2bf4ee:	63a8      	str	r0, [r5, #56]
  2bf4f0:	2241      	movs	r2, #65
  2bf4f2:	9804      	ldr	r0, [sp, #16]
  2bf4f4:	f7bf ebda 	blx	27ecac <_stack+0x1fecac>
  2bf4f8:	79f2      	ldrb	r2, [r6, #7]
  2bf4fa:	79b3      	ldrb	r3, [r6, #6]
  2bf4fc:	7a35      	ldrb	r5, [r6, #8]
  2bf4fe:	0212      	lsls	r2, r2, #8
  2bf500:	431a      	orrs	r2, r3
  2bf502:	6963      	ldr	r3, [r4, #20]
  2bf504:	0412      	lsls	r2, r2, #16
  2bf506:	1452      	asrs	r2, r2, #17
  2bf508:	1a9a      	subs	r2, r3, r2
  2bf50a:	7a73      	ldrb	r3, [r6, #9]
  2bf50c:	6820      	ldr	r0, [r4, #0]
  2bf50e:	6861      	ldr	r1, [r4, #4]
  2bf510:	021b      	lsls	r3, r3, #8
  2bf512:	69a4      	ldr	r4, [r4, #24]
  2bf514:	432b      	orrs	r3, r5
  2bf516:	041b      	lsls	r3, r3, #16
  2bf518:	145b      	asrs	r3, r3, #17
  2bf51a:	1ae3      	subs	r3, r4, r3
  2bf51c:	4654      	mov	r4, sl
  2bf51e:	9400      	str	r4, [sp, #0]
  2bf520:	ac0b      	add	r4, sp, #44
  2bf522:	f0a5 f94f 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2bf526:	2100      	movs	r1, #0
  2bf528:	2240      	movs	r2, #64
  2bf52a:	1c20      	adds	r0, r4, #0
  2bf52c:	f7bf ea14 	blx	27e958 <_stack+0x1fe958>
  2bf530:	4645      	mov	r5, r8
  2bf532:	2201      	movs	r2, #1
  2bf534:	464e      	mov	r6, r9
  2bf536:	55a2      	strb	r2, [r4, r6]
  2bf538:	6165      	str	r5, [r4, #20]
  2bf53a:	62a5      	str	r5, [r4, #40]
  2bf53c:	63e5      	str	r5, [r4, #60]
  2bf53e:	9804      	ldr	r0, [sp, #16]
  2bf540:	1c21      	adds	r1, r4, #0
  2bf542:	2241      	movs	r2, #65
  2bf544:	950b      	str	r5, [sp, #44]
  2bf546:	f7bf ebb2 	blx	27ecac <_stack+0x1fecac>
  2bf54a:	b045      	add	sp, #276
  2bf54c:	bc3c      	pop	{r2, r3, r4, r5}
  2bf54e:	4690      	mov	r8, r2
  2bf550:	4699      	mov	r9, r3
  2bf552:	46a2      	mov	sl, r4
  2bf554:	46ab      	mov	fp, r5
  2bf556:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bf558:	003b495c 	.word	0x003b495c
  2bf55c:	00001020 	.word	0x00001020
