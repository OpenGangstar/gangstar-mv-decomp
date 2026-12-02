/* _ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE
 * SceneNodeManager::findOrCreatePool(char const*, int, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47670
 * Address: 0x002b4259  Size: 0x240
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47670
 * Status: analysis listing
 */

002b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>:
  2b4258:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b425a:	465f      	mov	r7, fp
  2b425c:	4656      	mov	r6, sl
  2b425e:	464d      	mov	r5, r9
  2b4260:	4644      	mov	r4, r8
  2b4262:	b4f0      	push	{r4, r5, r6, r7}
  2b4264:	4c87      	ldr	r4, [pc, #540]	(2b4484 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x22c>)
  2b4266:	1c0f      	adds	r7, r1, #0
  2b4268:	4987      	ldr	r1, [pc, #540]	(2b4488 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x230>)
  2b426a:	46a0      	mov	r8, r4
  2b426c:	44f8      	add	r8, pc
  2b426e:	b099      	sub	sp, #100
  2b4270:	4693      	mov	fp, r2
  2b4272:	4642      	mov	r2, r8
  2b4274:	9304      	str	r3, [sp, #16]
  2b4276:	5853      	ldr	r3, [r2, r1]
  2b4278:	465c      	mov	r4, fp
  2b427a:	1c05      	adds	r5, r0, #0
  2b427c:	681b      	ldr	r3, [r3, #0]
  2b427e:	9102      	str	r1, [sp, #8]
  2b4280:	9317      	str	r3, [sp, #92]
  2b4282:	4b82      	ldr	r3, [pc, #520]	(2b448c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x234>)
  2b4284:	58d3      	ldr	r3, [r2, r3]
  2b4286:	781b      	ldrb	r3, [r3, #0]
  2b4288:	425a      	negs	r2, r3
  2b428a:	4153      	adcs	r3, r2
  2b428c:	425b      	negs	r3, r3
  2b428e:	401c      	ands	r4, r3
  2b4290:	f7ce f8ba 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b4294:	4b7e      	ldr	r3, [pc, #504]	(2b4490 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x238>)
  2b4296:	46a3      	mov	fp, r4
  2b4298:	58c3      	ldr	r3, [r0, r3]
  2b429a:	6b5c      	ldr	r4, [r3, #52]
  2b429c:	2c00      	cmp	r4, #0
  2b429e:	d002      	beq.n	2b42a6 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x4e>
  2b42a0:	6863      	ldr	r3, [r4, #4]
  2b42a2:	3301      	adds	r3, #1
  2b42a4:	6063      	str	r3, [r4, #4]
  2b42a6:	6823      	ldr	r3, [r4, #0]
  2b42a8:	ae0b      	add	r6, sp, #44
  2b42aa:	1c39      	adds	r1, r7, #0
  2b42ac:	6b5b      	ldr	r3, [r3, #52]
  2b42ae:	aa0a      	add	r2, sp, #40
  2b42b0:	1c30      	adds	r0, r6, #0
  2b42b2:	af11      	add	r7, sp, #68
  2b42b4:	469a      	mov	sl, r3
  2b42b6:	f7d4 fbff 	bl	288ab8 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1EPKcRKS6_>
  2b42ba:	1c32      	adds	r2, r6, #0
  2b42bc:	1c38      	adds	r0, r7, #0
  2b42be:	1c21      	adds	r1, r4, #0
  2b42c0:	47d0      	blx	sl
  2b42c2:	6972      	ldr	r2, [r6, #20]
  2b42c4:	ab0f      	add	r3, sp, #60
  2b42c6:	429a      	cmp	r2, r3
  2b42c8:	d004      	beq.n	2b42d4 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x7c>
  2b42ca:	980b      	ldr	r0, [sp, #44]
  2b42cc:	2800      	cmp	r0, #0
  2b42ce:	d001      	beq.n	2b42d4 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x7c>
  2b42d0:	f7cd f8c0 	bl	281454 <_Z10GlitchFreePv>
  2b42d4:	4669      	mov	r1, sp
  2b42d6:	3154      	adds	r1, #84
  2b42d8:	9101      	str	r1, [sp, #4]
  2b42da:	697b      	ldr	r3, [r7, #20]
  2b42dc:	9a01      	ldr	r2, [sp, #4]
  2b42de:	1c39      	adds	r1, r7, #0
  2b42e0:	4293      	cmp	r3, r2
  2b42e2:	d000      	beq.n	2b42e6 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x8e>
  2b42e4:	9911      	ldr	r1, [sp, #68]
  2b42e6:	1c28      	adds	r0, r5, #0
  2b42e8:	f7ff fa94 	bl	2b3814 <_ZNK16SceneNodeManager3crcEPKc>
  2b42ec:	4682      	mov	sl, r0
  2b42ee:	4651      	mov	r1, sl
  2b42f0:	1c28      	adds	r0, r5, #0
  2b42f2:	f7ff f871 	bl	2b33d8 <_ZNK16SceneNodeManager9getPoolIDEi>
  2b42f6:	1c03      	adds	r3, r0, #0
  2b42f8:	4681      	mov	r9, r0
  2b42fa:	3301      	adds	r3, #1
  2b42fc:	d026      	beq.n	2b434c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xf4>
  2b42fe:	69ab      	ldr	r3, [r5, #24]
  2b4300:	0082      	lsls	r2, r0, #2
  2b4302:	58d6      	ldr	r6, [r2, r3]
  2b4304:	6973      	ldr	r3, [r6, #20]
  2b4306:	459b      	cmp	fp, r3
  2b4308:	dc1b      	bgt.n	2b4342 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xea>
  2b430a:	697b      	ldr	r3, [r7, #20]
  2b430c:	9a01      	ldr	r2, [sp, #4]
  2b430e:	4293      	cmp	r3, r2
  2b4310:	d004      	beq.n	2b431c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xc4>
  2b4312:	9811      	ldr	r0, [sp, #68]
  2b4314:	2800      	cmp	r0, #0
  2b4316:	d001      	beq.n	2b431c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xc4>
  2b4318:	f7cd f89c 	bl	281454 <_Z10GlitchFreePv>
  2b431c:	1c20      	adds	r0, r4, #0
  2b431e:	f7cd fee5 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2b4322:	9902      	ldr	r1, [sp, #8]
  2b4324:	4644      	mov	r4, r8
  2b4326:	9a17      	ldr	r2, [sp, #92]
  2b4328:	5863      	ldr	r3, [r4, r1]
  2b432a:	4648      	mov	r0, r9
  2b432c:	681b      	ldr	r3, [r3, #0]
  2b432e:	429a      	cmp	r2, r3
  2b4330:	d000      	beq.n	2b4334 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xdc>
  2b4332:	e0a4      	b.n	2b447e <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x226>
  2b4334:	b019      	add	sp, #100
  2b4336:	bc3c      	pop	{r2, r3, r4, r5}
  2b4338:	4690      	mov	r8, r2
  2b433a:	4699      	mov	r9, r3
  2b433c:	46a2      	mov	sl, r4
  2b433e:	46ab      	mov	fp, r5
  2b4340:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b4342:	1c30      	adds	r0, r6, #0
  2b4344:	4659      	mov	r1, fp
  2b4346:	f7ff ff1b 	bl	2b4180 <_ZN4Pool6extendEi>
  2b434a:	e7de      	b.n	2b430a <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xb2>
  2b434c:	69ea      	ldr	r2, [r5, #28]
  2b434e:	69ab      	ldr	r3, [r5, #24]
  2b4350:	9901      	ldr	r1, [sp, #4]
  2b4352:	9703      	str	r7, [sp, #12]
  2b4354:	1ad3      	subs	r3, r2, r3
  2b4356:	109b      	asrs	r3, r3, #2
  2b4358:	4699      	mov	r9, r3
  2b435a:	697b      	ldr	r3, [r7, #20]
  2b435c:	428b      	cmp	r3, r1
  2b435e:	d001      	beq.n	2b4364 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x10c>
  2b4360:	9a11      	ldr	r2, [sp, #68]
  2b4362:	9203      	str	r2, [sp, #12]
  2b4364:	4b4b      	ldr	r3, [pc, #300]	(2b4494 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x23c>)
  2b4366:	2292      	movs	r2, #146
  2b4368:	0052      	lsls	r2, r2, #1
  2b436a:	4443      	add	r3, r8
  2b436c:	1c19      	adds	r1, r3, #0
  2b436e:	9305      	str	r3, [sp, #20]
  2b4370:	2024      	movs	r0, #36
  2b4372:	2301      	movs	r3, #1
  2b4374:	f7cd f8d4 	bl	281520 <_Z11CustomAllocjPKcii>
  2b4378:	2200      	movs	r2, #0
  2b437a:	6002      	str	r2, [r0, #0]
  2b437c:	9b04      	ldr	r3, [sp, #16]
  2b437e:	6082      	str	r2, [r0, #8]
  2b4380:	1c06      	adds	r6, r0, #0
  2b4382:	6043      	str	r3, [r0, #4]
  2b4384:	f7ce f840 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b4388:	4b41      	ldr	r3, [pc, #260]	(2b4490 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x238>)
  2b438a:	58c3      	ldr	r3, [r0, r3]
  2b438c:	6a18      	ldr	r0, [r3, #32]
  2b438e:	6803      	ldr	r3, [r0, #0]
  2b4390:	68db      	ldr	r3, [r3, #12]
  2b4392:	4798      	blx	r3
  2b4394:	2100      	movs	r1, #0
  2b4396:	6131      	str	r1, [r6, #16]
  2b4398:	6171      	str	r1, [r6, #20]
  2b439a:	61b1      	str	r1, [r6, #24]
  2b439c:	61f1      	str	r1, [r6, #28]
  2b439e:	6231      	str	r1, [r6, #32]
  2b43a0:	60f0      	str	r0, [r6, #12]
  2b43a2:	9803      	ldr	r0, [sp, #12]
  2b43a4:	f7ca e874 	blx	27e490 <_stack+0x1fe490>
  2b43a8:	9905      	ldr	r1, [sp, #20]
  2b43aa:	2285      	movs	r2, #133
  2b43ac:	2302      	movs	r3, #2
  2b43ae:	3001      	adds	r0, #1
  2b43b0:	f7cd f8b6 	bl	281520 <_Z11CustomAllocjPKcii>
  2b43b4:	6030      	str	r0, [r6, #0]
  2b43b6:	9903      	ldr	r1, [sp, #12]
  2b43b8:	f7ca eb22 	blx	27ea00 <_stack+0x1fea00>
  2b43bc:	9803      	ldr	r0, [sp, #12]
  2b43be:	f026 f887 	bl	2da4d0 <_Z18GetFactoryFromNamePKc>
  2b43c2:	2800      	cmp	r0, #0
  2b43c4:	d000      	beq.n	2b43c8 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x170>
  2b43c6:	6070      	str	r0, [r6, #4]
  2b43c8:	69ea      	ldr	r2, [r5, #28]
  2b43ca:	6a2b      	ldr	r3, [r5, #32]
  2b43cc:	9203      	str	r2, [sp, #12]
  2b43ce:	429a      	cmp	r2, r3
  2b43d0:	d02d      	beq.n	2b442e <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x1d6>
  2b43d2:	6016      	str	r6, [r2, #0]
  2b43d4:	69eb      	ldr	r3, [r5, #28]
  2b43d6:	3304      	adds	r3, #4
  2b43d8:	61eb      	str	r3, [r5, #28]
  2b43da:	686a      	ldr	r2, [r5, #4]
  2b43dc:	2a00      	cmp	r2, #0
  2b43de:	d024      	beq.n	2b442a <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x1d2>
  2b43e0:	1c29      	adds	r1, r5, #0
  2b43e2:	4650      	mov	r0, sl
  2b43e4:	e004      	b.n	2b43f0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x198>
  2b43e6:	6893      	ldr	r3, [r2, #8]
  2b43e8:	2b00      	cmp	r3, #0
  2b43ea:	d008      	beq.n	2b43fe <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x1a6>
  2b43ec:	1c11      	adds	r1, r2, #0
  2b43ee:	1c1a      	adds	r2, r3, #0
  2b43f0:	6913      	ldr	r3, [r2, #16]
  2b43f2:	4298      	cmp	r0, r3
  2b43f4:	ddf7      	ble.n	2b43e6 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x18e>
  2b43f6:	68d3      	ldr	r3, [r2, #12]
  2b43f8:	1c0a      	adds	r2, r1, #0
  2b43fa:	2b00      	cmp	r3, #0
  2b43fc:	d1f6      	bne.n	2b43ec <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x194>
  2b43fe:	4682      	mov	sl, r0
  2b4400:	42aa      	cmp	r2, r5
  2b4402:	d003      	beq.n	2b440c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x1b4>
  2b4404:	6911      	ldr	r1, [r2, #16]
  2b4406:	1c13      	adds	r3, r2, #0
  2b4408:	458a      	cmp	sl, r1
  2b440a:	da0b      	bge.n	2b4424 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x1cc>
  2b440c:	4651      	mov	r1, sl
  2b440e:	ab06      	add	r3, sp, #24
  2b4410:	9106      	str	r1, [sp, #24]
  2b4412:	2100      	movs	r1, #0
  2b4414:	6059      	str	r1, [r3, #4]
  2b4416:	9209      	str	r2, [sp, #36]
  2b4418:	a808      	add	r0, sp, #32
  2b441a:	1c29      	adds	r1, r5, #0
  2b441c:	aa09      	add	r2, sp, #36
  2b441e:	f7ff fb6d 	bl	2b3afc <_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiiENS_10_Select1stIS5_EENS_11_MapTraitsTIS5_EESaIS5_EE13insert_uniqueENS_17_Rb_tree_iteratorIS5_S9_EERKS5_>
  2b4422:	9b08      	ldr	r3, [sp, #32]
  2b4424:	464a      	mov	r2, r9
  2b4426:	615a      	str	r2, [r3, #20]
  2b4428:	e76c      	b.n	2b4304 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xac>
  2b442a:	1c2a      	adds	r2, r5, #0
  2b442c:	e7e8      	b.n	2b4400 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x1a8>
  2b442e:	69ab      	ldr	r3, [r5, #24]
  2b4430:	9903      	ldr	r1, [sp, #12]
  2b4432:	2201      	movs	r2, #1
  2b4434:	1acb      	subs	r3, r1, r3
  2b4436:	109b      	asrs	r3, r3, #2
  2b4438:	2b00      	cmp	r3, #0
  2b443a:	d000      	beq.n	2b443e <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x1e6>
  2b443c:	1c1a      	adds	r2, r3, #0
  2b443e:	18d3      	adds	r3, r2, r3
  2b4440:	009b      	lsls	r3, r3, #2
  2b4442:	1c18      	adds	r0, r3, #0
  2b4444:	9305      	str	r3, [sp, #20]
  2b4446:	f7cd f92f 	bl	2816a8 <_Z11CustomAllocj>
  2b444a:	9a03      	ldr	r2, [sp, #12]
  2b444c:	69a9      	ldr	r1, [r5, #24]
  2b444e:	9004      	str	r0, [sp, #16]
  2b4450:	1a52      	subs	r2, r2, r1
  2b4452:	9203      	str	r2, [sp, #12]
  2b4454:	2a00      	cmp	r2, #0
  2b4456:	d003      	beq.n	2b4460 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x208>
  2b4458:	f7ca e86e 	blx	27e538 <_stack+0x1fe538>
  2b445c:	9b03      	ldr	r3, [sp, #12]
  2b445e:	18c0      	adds	r0, r0, r3
  2b4460:	1c01      	adds	r1, r0, #0
  2b4462:	c140      	stmia	r1!, {r6}
  2b4464:	9103      	str	r1, [sp, #12]
  2b4466:	69a8      	ldr	r0, [r5, #24]
  2b4468:	2100      	movs	r1, #0
  2b446a:	f7cc ffa5 	bl	2813b8 <_Z10CustomFreePvi>
  2b446e:	9a04      	ldr	r2, [sp, #16]
  2b4470:	9b03      	ldr	r3, [sp, #12]
  2b4472:	9905      	ldr	r1, [sp, #20]
  2b4474:	61aa      	str	r2, [r5, #24]
  2b4476:	61eb      	str	r3, [r5, #28]
  2b4478:	1853      	adds	r3, r2, r1
  2b447a:	622b      	str	r3, [r5, #32]
  2b447c:	e7ad      	b.n	2b43da <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x182>
  2b447e:	f7ca e9e8 	blx	27e850 <_stack+0x1fe850>
  2b4482:	46c0      	nop			(mov r8, r8)
  2b4484:	003bf918 	.word	0x003bf918
  2b4488:	00002ec8 	.word	0x00002ec8
  2b448c:	0000178c 	.word	0x0000178c
  2b4490:	000179bc 	.word	0x000179bc
  2b4494:	fff45a00 	.word	0xfff45a00
