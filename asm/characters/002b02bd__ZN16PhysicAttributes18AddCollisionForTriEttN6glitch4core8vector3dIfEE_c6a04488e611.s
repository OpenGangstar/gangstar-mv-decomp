/* _ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt
 * PhysicAttributes::AddCollisionForTri(unsigned short, unsigned short, glitch::core::vector3d<float>, unsigned short, unsigned short, unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71887
 * Address: 0x002b02bd  Size: 0x3fc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71887
 * Status: analysis listing
 */

002b02bc <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt>:
  2b02bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b02be:	465f      	mov	r7, fp
  2b02c0:	4656      	mov	r6, sl
  2b02c2:	464d      	mov	r5, r9
  2b02c4:	4644      	mov	r4, r8
  2b02c6:	b4f0      	push	{r4, r5, r6, r7}
  2b02c8:	b0a7      	sub	sp, #156
  2b02ca:	4698      	mov	r8, r3
  2b02cc:	ab30      	add	r3, sp, #192
  2b02ce:	881b      	ldrh	r3, [r3, #0]
  2b02d0:	9012      	str	r0, [sp, #72]
  2b02d2:	4de3      	ldr	r5, [pc, #908]	(2b0660 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3a4>)
  2b02d4:	4699      	mov	r9, r3
  2b02d6:	ab31      	add	r3, sp, #196
  2b02d8:	881f      	ldrh	r7, [r3, #0]
  2b02da:	ab32      	add	r3, sp, #200
  2b02dc:	881b      	ldrh	r3, [r3, #0]
  2b02de:	447d      	add	r5, pc
  2b02e0:	9308      	str	r3, [sp, #32]
  2b02e2:	4be0      	ldr	r3, [pc, #896]	(2b0664 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3a8>)
  2b02e4:	429a      	cmp	r2, r3
  2b02e6:	d100      	bne.n	2b02ea <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x2e>
  2b02e8:	e10c      	b.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
  2b02ea:	4bdf      	ldr	r3, [pc, #892]	(2b0668 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3ac>)
  2b02ec:	58eb      	ldr	r3, [r5, r3]
  2b02ee:	681b      	ldr	r3, [r3, #0]
  2b02f0:	4299      	cmp	r1, r3
  2b02f2:	d100      	bne.n	2b02f6 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3a>
  2b02f4:	e106      	b.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
  2b02f6:	4bdd      	ldr	r3, [pc, #884]	(2b066c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3b0>)
  2b02f8:	0089      	lsls	r1, r1, #2
  2b02fa:	0050      	lsls	r0, r2, #1
  2b02fc:	58eb      	ldr	r3, [r5, r3]
  2b02fe:	681c      	ldr	r4, [r3, #0]
  2b0300:	590b      	ldr	r3, [r1, r4]
  2b0302:	1864      	adds	r4, r4, r1
  2b0304:	5ac6      	ldrh	r6, [r0, r3]
  2b0306:	9609      	str	r6, [sp, #36]
  2b0308:	1c56      	adds	r6, r2, #1
  2b030a:	0076      	lsls	r6, r6, #1
  2b030c:	9607      	str	r6, [sp, #28]
  2b030e:	5af6      	ldrh	r6, [r6, r3]
  2b0310:	3202      	adds	r2, #2
  2b0312:	0052      	lsls	r2, r2, #1
  2b0314:	920a      	str	r2, [sp, #40]
  2b0316:	9611      	str	r6, [sp, #68]
  2b0318:	5ad3      	ldrh	r3, [r2, r3]
  2b031a:	9313      	str	r3, [sp, #76]
  2b031c:	4bd4      	ldr	r3, [pc, #848]	(2b0670 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3b4>)
  2b031e:	58eb      	ldr	r3, [r5, r3]
  2b0320:	681d      	ldr	r5, [r3, #0]
  2b0322:	6823      	ldr	r3, [r4, #0]
  2b0324:	5ac3      	ldrh	r3, [r0, r3]
  2b0326:	005e      	lsls	r6, r3, #1
  2b0328:	18f6      	adds	r6, r6, r3
  2b032a:	0076      	lsls	r6, r6, #1
  2b032c:	19ae      	adds	r6, r5, r6
  2b032e:	2200      	movs	r2, #0
  2b0330:	5eb0      	ldrsh	r0, [r6, r2]
  2b0332:	0080      	lsls	r0, r0, #2
  2b0334:	f7ce ed2c 	blx	27ed90 <_stack+0x1fed90>
  2b0338:	4683      	mov	fp, r0
  2b033a:	2302      	movs	r3, #2
  2b033c:	5ef0      	ldrsh	r0, [r6, r3]
  2b033e:	0080      	lsls	r0, r0, #2
  2b0340:	f7ce ed26 	blx	27ed90 <_stack+0x1fed90>
  2b0344:	900b      	str	r0, [sp, #44]
  2b0346:	2204      	movs	r2, #4
  2b0348:	5eb0      	ldrsh	r0, [r6, r2]
  2b034a:	f7ce ed22 	blx	27ed90 <_stack+0x1fed90>
  2b034e:	4682      	mov	sl, r0
  2b0350:	980b      	ldr	r0, [sp, #44]
  2b0352:	466b      	mov	r3, sp
  2b0354:	4652      	mov	r2, sl
  2b0356:	338c      	adds	r3, #140
  2b0358:	465e      	mov	r6, fp
  2b035a:	609a      	str	r2, [r3, #8]
  2b035c:	9623      	str	r6, [sp, #140]
  2b035e:	930d      	str	r3, [sp, #52]
  2b0360:	6058      	str	r0, [r3, #4]
  2b0362:	6823      	ldr	r3, [r4, #0]
  2b0364:	9e07      	ldr	r6, [sp, #28]
  2b0366:	5af3      	ldrh	r3, [r6, r3]
  2b0368:	005e      	lsls	r6, r3, #1
  2b036a:	18f6      	adds	r6, r6, r3
  2b036c:	0076      	lsls	r6, r6, #1
  2b036e:	19ae      	adds	r6, r5, r6
  2b0370:	2200      	movs	r2, #0
  2b0372:	5eb0      	ldrsh	r0, [r6, r2]
  2b0374:	0080      	lsls	r0, r0, #2
  2b0376:	f7ce ed0c 	blx	27ed90 <_stack+0x1fed90>
  2b037a:	9010      	str	r0, [sp, #64]
  2b037c:	2302      	movs	r3, #2
  2b037e:	5ef0      	ldrsh	r0, [r6, r3]
  2b0380:	0080      	lsls	r0, r0, #2
  2b0382:	f7ce ed06 	blx	27ed90 <_stack+0x1fed90>
  2b0386:	900f      	str	r0, [sp, #60]
  2b0388:	2204      	movs	r2, #4
  2b038a:	5eb0      	ldrsh	r0, [r6, r2]
  2b038c:	f7ce ed00 	blx	27ed90 <_stack+0x1fed90>
  2b0390:	900e      	str	r0, [sp, #56]
  2b0392:	9a0e      	ldr	r2, [sp, #56]
  2b0394:	9e10      	ldr	r6, [sp, #64]
  2b0396:	980f      	ldr	r0, [sp, #60]
  2b0398:	466b      	mov	r3, sp
  2b039a:	3380      	adds	r3, #128
  2b039c:	6058      	str	r0, [r3, #4]
  2b039e:	930c      	str	r3, [sp, #48]
  2b03a0:	9620      	str	r6, [sp, #128]
  2b03a2:	609a      	str	r2, [r3, #8]
  2b03a4:	6823      	ldr	r3, [r4, #0]
  2b03a6:	9e0a      	ldr	r6, [sp, #40]
  2b03a8:	5af3      	ldrh	r3, [r6, r3]
  2b03aa:	005c      	lsls	r4, r3, #1
  2b03ac:	18e4      	adds	r4, r4, r3
  2b03ae:	0064      	lsls	r4, r4, #1
  2b03b0:	192c      	adds	r4, r5, r4
  2b03b2:	2200      	movs	r2, #0
  2b03b4:	5ea0      	ldrsh	r0, [r4, r2]
  2b03b6:	0080      	lsls	r0, r0, #2
  2b03b8:	f7ce ecea 	blx	27ed90 <_stack+0x1fed90>
  2b03bc:	1c06      	adds	r6, r0, #0
  2b03be:	2302      	movs	r3, #2
  2b03c0:	5ee0      	ldrsh	r0, [r4, r3]
  2b03c2:	0080      	lsls	r0, r0, #2
  2b03c4:	f7ce ece4 	blx	27ed90 <_stack+0x1fed90>
  2b03c8:	1c05      	adds	r5, r0, #0
  2b03ca:	2204      	movs	r2, #4
  2b03cc:	5ea0      	ldrsh	r0, [r4, r2]
  2b03ce:	f7ce ece0 	blx	27ed90 <_stack+0x1fed90>
  2b03d2:	466b      	mov	r3, sp
  2b03d4:	3374      	adds	r3, #116
  2b03d6:	1c04      	adds	r4, r0, #0
  2b03d8:	6098      	str	r0, [r3, #8]
  2b03da:	9809      	ldr	r0, [sp, #36]
  2b03dc:	9307      	str	r3, [sp, #28]
  2b03de:	961d      	str	r6, [sp, #116]
  2b03e0:	605d      	str	r5, [r3, #4]
  2b03e2:	42b8      	cmp	r0, r7
  2b03e4:	d100      	bne.n	2b03e8 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x12c>
  2b03e6:	e094      	b.n	2b0512 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x256>
  2b03e8:	4548      	cmp	r0, r9
  2b03ea:	d100      	bne.n	2b03ee <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x132>
  2b03ec:	e091      	b.n	2b0512 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x256>
  2b03ee:	9a08      	ldr	r2, [sp, #32]
  2b03f0:	4290      	cmp	r0, r2
  2b03f2:	d100      	bne.n	2b03f6 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x13a>
  2b03f4:	e08d      	b.n	2b0512 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x256>
  2b03f6:	4659      	mov	r1, fp
  2b03f8:	9810      	ldr	r0, [sp, #64]
  2b03fa:	f7ce ea54 	blx	27e8a4 <_stack+0x1fe8a4>
  2b03fe:	990b      	ldr	r1, [sp, #44]
  2b0400:	9008      	str	r0, [sp, #32]
  2b0402:	980f      	ldr	r0, [sp, #60]
  2b0404:	f7ce ea4e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0408:	4651      	mov	r1, sl
  2b040a:	4681      	mov	r9, r0
  2b040c:	980e      	ldr	r0, [sp, #56]
  2b040e:	f7ce ea4a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0412:	4659      	mov	r1, fp
  2b0414:	4680      	mov	r8, r0
  2b0416:	1c30      	adds	r0, r6, #0
  2b0418:	f7ce ea44 	blx	27e8a4 <_stack+0x1fe8a4>
  2b041c:	990b      	ldr	r1, [sp, #44]
  2b041e:	1c07      	adds	r7, r0, #0
  2b0420:	1c28      	adds	r0, r5, #0
  2b0422:	f7ce ea40 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0426:	4651      	mov	r1, sl
  2b0428:	1c05      	adds	r5, r0, #0
  2b042a:	1c20      	adds	r0, r4, #0
  2b042c:	f7ce ea3a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0430:	2680      	movs	r6, #128
  2b0432:	0636      	lsls	r6, r6, #24
  2b0434:	1c04      	adds	r4, r0, #0
  2b0436:	19a9      	adds	r1, r5, r6
  2b0438:	4640      	mov	r0, r8
  2b043a:	f7ce eea8 	blx	27f18c <_stack+0x1ff18c>
  2b043e:	1c21      	adds	r1, r4, #0
  2b0440:	1c06      	adds	r6, r0, #0
  2b0442:	4648      	mov	r0, r9
  2b0444:	f7ce eea2 	blx	27f18c <_stack+0x1ff18c>
  2b0448:	1c01      	adds	r1, r0, #0
  2b044a:	1c30      	adds	r0, r6, #0
  2b044c:	f7ce edc6 	blx	27efdc <_stack+0x1fefdc>
  2b0450:	1c06      	adds	r6, r0, #0
  2b0452:	2080      	movs	r0, #128
  2b0454:	0600      	lsls	r0, r0, #24
  2b0456:	1821      	adds	r1, r4, r0
  2b0458:	9808      	ldr	r0, [sp, #32]
  2b045a:	f7ce ee98 	blx	27f18c <_stack+0x1ff18c>
  2b045e:	1c39      	adds	r1, r7, #0
  2b0460:	1c04      	adds	r4, r0, #0
  2b0462:	4640      	mov	r0, r8
  2b0464:	f7ce ee92 	blx	27f18c <_stack+0x1ff18c>
  2b0468:	1c01      	adds	r1, r0, #0
  2b046a:	1c20      	adds	r0, r4, #0
  2b046c:	f7ce edb6 	blx	27efdc <_stack+0x1fefdc>
  2b0470:	2280      	movs	r2, #128
  2b0472:	0612      	lsls	r2, r2, #24
  2b0474:	18b9      	adds	r1, r7, r2
  2b0476:	1c04      	adds	r4, r0, #0
  2b0478:	4648      	mov	r0, r9
  2b047a:	f7ce ee88 	blx	27f18c <_stack+0x1ff18c>
  2b047e:	1c29      	adds	r1, r5, #0
  2b0480:	1c07      	adds	r7, r0, #0
  2b0482:	9808      	ldr	r0, [sp, #32]
  2b0484:	f7ce ee82 	blx	27f18c <_stack+0x1ff18c>
  2b0488:	1c01      	adds	r1, r0, #0
  2b048a:	1c38      	adds	r0, r7, #0
  2b048c:	f7ce eda6 	blx	27efdc <_stack+0x1fefdc>
  2b0490:	1c31      	adds	r1, r6, #0
  2b0492:	1c05      	adds	r5, r0, #0
  2b0494:	1c30      	adds	r0, r6, #0
  2b0496:	f7ce ee7a 	blx	27f18c <_stack+0x1ff18c>
  2b049a:	1c21      	adds	r1, r4, #0
  2b049c:	1c07      	adds	r7, r0, #0
  2b049e:	1c20      	adds	r0, r4, #0
  2b04a0:	f7ce ee74 	blx	27f18c <_stack+0x1ff18c>
  2b04a4:	1c01      	adds	r1, r0, #0
  2b04a6:	1c38      	adds	r0, r7, #0
  2b04a8:	f7ce ed98 	blx	27efdc <_stack+0x1fefdc>
  2b04ac:	1c29      	adds	r1, r5, #0
  2b04ae:	1c07      	adds	r7, r0, #0
  2b04b0:	1c28      	adds	r0, r5, #0
  2b04b2:	f7ce ee6c 	blx	27f18c <_stack+0x1ff18c>
  2b04b6:	1c01      	adds	r1, r0, #0
  2b04b8:	1c38      	adds	r0, r7, #0
  2b04ba:	f7ce ed90 	blx	27efdc <_stack+0x1fefdc>
  2b04be:	21fc      	movs	r1, #252
  2b04c0:	0589      	lsls	r1, r1, #22
  2b04c2:	f7ce ee64 	blx	27f18c <_stack+0x1ff18c>
  2b04c6:	496b      	ldr	r1, [pc, #428]	(2b0674 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3b8>)
  2b04c8:	f7ce e9b6 	blx	27e838 <_stack+0x1fe838>
  2b04cc:	2800      	cmp	r0, #0
  2b04ce:	d019      	beq.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
  2b04d0:	af17      	add	r7, sp, #92
  2b04d2:	2300      	movs	r3, #0
  2b04d4:	607c      	str	r4, [r7, #4]
  2b04d6:	ac1a      	add	r4, sp, #104
  2b04d8:	60bd      	str	r5, [r7, #8]
  2b04da:	6063      	str	r3, [r4, #4]
  2b04dc:	60a3      	str	r3, [r4, #8]
  2b04de:	1c38      	adds	r0, r7, #0
  2b04e0:	9617      	str	r6, [sp, #92]
  2b04e2:	931a      	str	r3, [sp, #104]
  2b04e4:	f7df fcc8 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2b04e8:	68bd      	ldr	r5, [r7, #8]
  2b04ea:	4963      	ldr	r1, [pc, #396]	(2b0678 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3bc>)
  2b04ec:	1c28      	adds	r0, r5, #0
  2b04ee:	f7ce ec6e 	blx	27edcc <_stack+0x1fedcc>
  2b04f2:	2800      	cmp	r0, #0
  2b04f4:	d106      	bne.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
  2b04f6:	1c28      	adds	r0, r5, #0
  2b04f8:	4960      	ldr	r1, [pc, #384]	(2b067c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3c0>)
  2b04fa:	f7ce ea40 	blx	27e97c <_stack+0x1fe97c>
  2b04fe:	2800      	cmp	r0, #0
  2b0500:	d000      	beq.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
  2b0502:	e0c8      	b.n	2b0696 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3da>
  2b0504:	b027      	add	sp, #156
  2b0506:	bc3c      	pop	{r2, r3, r4, r5}
  2b0508:	4690      	mov	r8, r2
  2b050a:	4699      	mov	r9, r3
  2b050c:	46a2      	mov	sl, r4
  2b050e:	46ab      	mov	fp, r5
  2b0510:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b0512:	9811      	ldr	r0, [sp, #68]
  2b0514:	464a      	mov	r2, r9
  2b0516:	1bc3      	subs	r3, r0, r7
  2b0518:	4259      	negs	r1, r3
  2b051a:	4159      	adcs	r1, r3
  2b051c:	1a83      	subs	r3, r0, r2
  2b051e:	425a      	negs	r2, r3
  2b0520:	4153      	adcs	r3, r2
  2b0522:	1c08      	adds	r0, r1, #0
  2b0524:	4318      	orrs	r0, r3
  2b0526:	9015      	str	r0, [sp, #84]
  2b0528:	d100      	bne.n	2b052c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x270>
  2b052a:	e0a9      	b.n	2b0680 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3c4>
  2b052c:	4640      	mov	r0, r8
  2b052e:	6800      	ldr	r0, [r0, #0]
  2b0530:	4642      	mov	r2, r8
  2b0532:	4643      	mov	r3, r8
  2b0534:	9009      	str	r0, [sp, #36]
  2b0536:	6852      	ldr	r2, [r2, #4]
  2b0538:	4659      	mov	r1, fp
  2b053a:	1c30      	adds	r0, r6, #0
  2b053c:	920a      	str	r2, [sp, #40]
  2b053e:	689b      	ldr	r3, [r3, #8]
  2b0540:	9314      	str	r3, [sp, #80]
  2b0542:	f7ce e9b0 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0546:	9909      	ldr	r1, [sp, #36]
  2b0548:	f7ce ee20 	blx	27f18c <_stack+0x1ff18c>
  2b054c:	990b      	ldr	r1, [sp, #44]
  2b054e:	4680      	mov	r8, r0
  2b0550:	1c28      	adds	r0, r5, #0
  2b0552:	f7ce e9a8 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0556:	990a      	ldr	r1, [sp, #40]
  2b0558:	f7ce ee18 	blx	27f18c <_stack+0x1ff18c>
  2b055c:	1c01      	adds	r1, r0, #0
  2b055e:	4640      	mov	r0, r8
  2b0560:	f7ce ed3c 	blx	27efdc <_stack+0x1fefdc>
  2b0564:	4651      	mov	r1, sl
  2b0566:	4680      	mov	r8, r0
  2b0568:	1c20      	adds	r0, r4, #0
  2b056a:	f7ce e99c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b056e:	9914      	ldr	r1, [sp, #80]
  2b0570:	f7ce ee0c 	blx	27f18c <_stack+0x1ff18c>
  2b0574:	1c01      	adds	r1, r0, #0
  2b0576:	4640      	mov	r0, r8
  2b0578:	f7ce ed30 	blx	27efdc <_stack+0x1fefdc>
  2b057c:	2100      	movs	r1, #0
  2b057e:	f7ce e9fe 	blx	27e97c <_stack+0x1fe97c>
  2b0582:	2800      	cmp	r0, #0
  2b0584:	d1be      	bne.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
  2b0586:	9813      	ldr	r0, [sp, #76]
  2b0588:	464a      	mov	r2, r9
  2b058a:	1bc7      	subs	r7, r0, r7
  2b058c:	1a83      	subs	r3, r0, r2
  2b058e:	4279      	negs	r1, r7
  2b0590:	4179      	adcs	r1, r7
  2b0592:	425a      	negs	r2, r3
  2b0594:	4153      	adcs	r3, r2
  2b0596:	4319      	orrs	r1, r3
  2b0598:	4689      	mov	r9, r1
  2b059a:	d077      	beq.n	2b068c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3d0>
  2b059c:	1c31      	adds	r1, r6, #0
  2b059e:	9810      	ldr	r0, [sp, #64]
  2b05a0:	f7ce e980 	blx	27e8a4 <_stack+0x1fe8a4>
  2b05a4:	1c01      	adds	r1, r0, #0
  2b05a6:	9809      	ldr	r0, [sp, #36]
  2b05a8:	f7ce edf0 	blx	27f18c <_stack+0x1ff18c>
  2b05ac:	1c29      	adds	r1, r5, #0
  2b05ae:	1c07      	adds	r7, r0, #0
  2b05b0:	980f      	ldr	r0, [sp, #60]
  2b05b2:	f7ce e978 	blx	27e8a4 <_stack+0x1fe8a4>
  2b05b6:	1c01      	adds	r1, r0, #0
  2b05b8:	980a      	ldr	r0, [sp, #40]
  2b05ba:	f7ce ede8 	blx	27f18c <_stack+0x1ff18c>
  2b05be:	1c01      	adds	r1, r0, #0
  2b05c0:	1c38      	adds	r0, r7, #0
  2b05c2:	f7ce ed0c 	blx	27efdc <_stack+0x1fefdc>
  2b05c6:	1c21      	adds	r1, r4, #0
  2b05c8:	1c07      	adds	r7, r0, #0
  2b05ca:	980e      	ldr	r0, [sp, #56]
  2b05cc:	f7ce e96a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b05d0:	1c01      	adds	r1, r0, #0
  2b05d2:	9814      	ldr	r0, [sp, #80]
  2b05d4:	f7ce edda 	blx	27f18c <_stack+0x1ff18c>
  2b05d8:	1c01      	adds	r1, r0, #0
  2b05da:	1c38      	adds	r0, r7, #0
  2b05dc:	f7ce ecfe 	blx	27efdc <_stack+0x1fefdc>
  2b05e0:	2100      	movs	r1, #0
  2b05e2:	f7ce e9cc 	blx	27e97c <_stack+0x1fe97c>
  2b05e6:	2800      	cmp	r0, #0
  2b05e8:	d000      	beq.n	2b05ec <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x330>
  2b05ea:	e78b      	b.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
  2b05ec:	9815      	ldr	r0, [sp, #84]
  2b05ee:	2800      	cmp	r0, #0
  2b05f0:	d104      	bne.n	2b05fc <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x340>
  2b05f2:	9a11      	ldr	r2, [sp, #68]
  2b05f4:	9b08      	ldr	r3, [sp, #32]
  2b05f6:	429a      	cmp	r2, r3
  2b05f8:	d000      	beq.n	2b05fc <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x340>
  2b05fa:	e6fc      	b.n	2b03f6 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x13a>
  2b05fc:	4648      	mov	r0, r9
  2b05fe:	2800      	cmp	r0, #0
  2b0600:	d104      	bne.n	2b060c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x350>
  2b0602:	9a13      	ldr	r2, [sp, #76]
  2b0604:	9b08      	ldr	r3, [sp, #32]
  2b0606:	429a      	cmp	r2, r3
  2b0608:	d000      	beq.n	2b060c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x350>
  2b060a:	e6f4      	b.n	2b03f6 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x13a>
  2b060c:	9910      	ldr	r1, [sp, #64]
  2b060e:	4658      	mov	r0, fp
  2b0610:	f7ce e948 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0614:	1c01      	adds	r1, r0, #0
  2b0616:	9809      	ldr	r0, [sp, #36]
  2b0618:	f7ce edb8 	blx	27f18c <_stack+0x1ff18c>
  2b061c:	990f      	ldr	r1, [sp, #60]
  2b061e:	1c07      	adds	r7, r0, #0
  2b0620:	980b      	ldr	r0, [sp, #44]
  2b0622:	f7ce e940 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0626:	1c01      	adds	r1, r0, #0
  2b0628:	980a      	ldr	r0, [sp, #40]
  2b062a:	f7ce edb0 	blx	27f18c <_stack+0x1ff18c>
  2b062e:	1c01      	adds	r1, r0, #0
  2b0630:	1c38      	adds	r0, r7, #0
  2b0632:	f7ce ecd4 	blx	27efdc <_stack+0x1fefdc>
  2b0636:	990e      	ldr	r1, [sp, #56]
  2b0638:	1c07      	adds	r7, r0, #0
  2b063a:	4650      	mov	r0, sl
  2b063c:	f7ce e932 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0640:	1c01      	adds	r1, r0, #0
  2b0642:	9814      	ldr	r0, [sp, #80]
  2b0644:	f7ce eda2 	blx	27f18c <_stack+0x1ff18c>
  2b0648:	1c01      	adds	r1, r0, #0
  2b064a:	1c38      	adds	r0, r7, #0
  2b064c:	f7ce ecc6 	blx	27efdc <_stack+0x1fefdc>
  2b0650:	2100      	movs	r1, #0
  2b0652:	f7ce e994 	blx	27e97c <_stack+0x1fe97c>
  2b0656:	2800      	cmp	r0, #0
  2b0658:	d100      	bne.n	2b065c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3a0>
  2b065a:	e6cc      	b.n	2b03f6 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x13a>
  2b065c:	e752      	b.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
  2b065e:	46c0      	nop			(mov r8, r8)
  2b0660:	003c38a6 	.word	0x003c38a6
  2b0664:	00005ffd 	.word	0x00005ffd
  2b0668:	000034bc 	.word	0x000034bc
  2b066c:	000024c4 	.word	0x000024c4
  2b0670:	0000250c 	.word	0x0000250c
  2b0674:	4cbebc20 	.word	0x4cbebc20
  2b0678:	be31d0d7 	.word	0xbe31d0d7
  2b067c:	3e31d0d7 	.word	0x3e31d0d7
  2b0680:	9a11      	ldr	r2, [sp, #68]
  2b0682:	9b08      	ldr	r3, [sp, #32]
  2b0684:	429a      	cmp	r2, r3
  2b0686:	d000      	beq.n	2b068a <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3ce>
  2b0688:	e6b5      	b.n	2b03f6 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x13a>
  2b068a:	e74f      	b.n	2b052c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x270>
  2b068c:	9b08      	ldr	r3, [sp, #32]
  2b068e:	4298      	cmp	r0, r3
  2b0690:	d000      	beq.n	2b0694 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x3d8>
  2b0692:	e6b0      	b.n	2b03f6 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x13a>
  2b0694:	e782      	b.n	2b059c <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x2e0>
  2b0696:	9a12      	ldr	r2, [sp, #72]
  2b0698:	2301      	movs	r3, #1
  2b069a:	425b      	negs	r3, r3
  2b069c:	9300      	str	r3, [sp, #0]
  2b069e:	3220      	adds	r2, #32
  2b06a0:	9303      	str	r3, [sp, #12]
  2b06a2:	2300      	movs	r3, #0
  2b06a4:	9201      	str	r2, [sp, #4]
  2b06a6:	9304      	str	r3, [sp, #16]
  2b06a8:	980d      	ldr	r0, [sp, #52]
  2b06aa:	990c      	ldr	r1, [sp, #48]
  2b06ac:	9a07      	ldr	r2, [sp, #28]
  2b06ae:	2301      	movs	r3, #1
  2b06b0:	9402      	str	r4, [sp, #8]
  2b06b2:	f020 f94b 	bl	2d094c <_ZN25CCustomBatchGridSceneNode16CreateCollisionsERKN6glitch4core8vector3dIfEES5_S5_bPvPSt6vectorIP6b2Body13GameAllocatorIS9_EES5_ib>
  2b06b6:	e725      	b.n	2b0504 <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt+0x248>
