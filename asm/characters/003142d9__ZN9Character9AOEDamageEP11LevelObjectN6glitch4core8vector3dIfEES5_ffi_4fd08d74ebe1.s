/* _ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi
 * Character::AOEDamage(LevelObject*, glitch::core::vector3d<float>, glitch::core::vector3d<float>, float, float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46105
 * Address: 0x003142d9  Size: 0x2ec
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46105
 * Status: analysis listing
 */

003142d8 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi>:
  3142d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3142da:	465f      	mov	r7, fp
  3142dc:	4656      	mov	r6, sl
  3142de:	464d      	mov	r5, r9
  3142e0:	4644      	mov	r4, r8
  3142e2:	b4f0      	push	{r4, r5, r6, r7}
  3142e4:	4db0      	ldr	r5, [pc, #704]	(3145a8 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2d0>)
  3142e6:	4cb1      	ldr	r4, [pc, #708]	(3145ac <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2d4>)
  3142e8:	469b      	mov	fp, r3
  3142ea:	4bb1      	ldr	r3, [pc, #708]	(3145b0 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2d8>)
  3142ec:	447d      	add	r5, pc
  3142ee:	44a5      	add	sp, r4
  3142f0:	58eb      	ldr	r3, [r5, r3]
  3142f2:	1c14      	adds	r4, r2, #0
  3142f4:	22c8      	movs	r2, #200
  3142f6:	ad06      	add	r5, sp, #24
  3142f8:	0052      	lsls	r2, r2, #1
  3142fa:	9005      	str	r0, [sp, #20]
  3142fc:	1c0f      	adds	r7, r1, #0
  3142fe:	1c28      	adds	r0, r5, #0
  314300:	2100      	movs	r1, #0
  314302:	681e      	ldr	r6, [r3, #0]
  314304:	f76a eb28 	blx	27e958 <_stack+0x1fe958>
  314308:	4669      	mov	r1, sp
  31430a:	31a9      	adds	r1, #169
  31430c:	31ff      	adds	r1, #255
  31430e:	9103      	str	r1, [sp, #12]
  314310:	6820      	ldr	r0, [r4, #0]
  314312:	998a      	ldr	r1, [sp, #552]
  314314:	f76a eac6 	blx	27e8a4 <_stack+0x1fe8a4>
  314318:	49a6      	ldr	r1, [pc, #664]	(3145b4 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2dc>)
  31431a:	f76a eecc 	blx	27f0b4 <_stack+0x1ff0b4>
  31431e:	906a      	str	r0, [sp, #424]
  314320:	998a      	ldr	r1, [sp, #552]
  314322:	6860      	ldr	r0, [r4, #4]
  314324:	f76a eabe 	blx	27e8a4 <_stack+0x1fe8a4>
  314328:	49a2      	ldr	r1, [pc, #648]	(3145b4 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2dc>)
  31432a:	f76a eec4 	blx	27f0b4 <_stack+0x1ff0b4>
  31432e:	9a03      	ldr	r2, [sp, #12]
  314330:	6050      	str	r0, [r2, #4]
  314332:	6821      	ldr	r1, [r4, #0]
  314334:	988a      	ldr	r0, [sp, #552]
  314336:	f76a ee52 	blx	27efdc <_stack+0x1fefdc>
  31433a:	499e      	ldr	r1, [pc, #632]	(3145b4 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2dc>)
  31433c:	f76a eeba 	blx	27f0b4 <_stack+0x1ff0b4>
  314340:	9b03      	ldr	r3, [sp, #12]
  314342:	6098      	str	r0, [r3, #8]
  314344:	6861      	ldr	r1, [r4, #4]
  314346:	988a      	ldr	r0, [sp, #552]
  314348:	f76a ee48 	blx	27efdc <_stack+0x1fefdc>
  31434c:	4999      	ldr	r1, [pc, #612]	(3145b4 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2dc>)
  31434e:	f76a eeb2 	blx	27f0b4 <_stack+0x1ff0b4>
  314352:	9903      	ldr	r1, [sp, #12]
  314354:	1c2a      	adds	r2, r5, #0
  314356:	2364      	movs	r3, #100
  314358:	60c8      	str	r0, [r1, #12]
  31435a:	1c30      	adds	r0, r6, #0
  31435c:	f258 f998 	bl	56c690 <_ZN7b2World5QueryERK6b2AABBPP7b2Shapei>
  314360:	22fa      	movs	r2, #250
  314362:	23f4      	movs	r3, #244
  314364:	21ee      	movs	r1, #238
  314366:	0052      	lsls	r2, r2, #1
  314368:	005b      	lsls	r3, r3, #1
  31436a:	0049      	lsls	r1, r1, #1
  31436c:	446a      	add	r2, sp
  31436e:	446b      	add	r3, sp
  314370:	4469      	add	r1, sp
  314372:	4690      	mov	r8, r2
  314374:	469a      	mov	sl, r3
  314376:	4689      	mov	r9, r1
  314378:	682b      	ldr	r3, [r5, #0]
  31437a:	2b00      	cmp	r3, #0
  31437c:	d06b      	beq.n	314456 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x17e>
  31437e:	68db      	ldr	r3, [r3, #12]
  314380:	2290      	movs	r2, #144
  314382:	589e      	ldr	r6, [r3, r2]
  314384:	2e00      	cmp	r6, #0
  314386:	d062      	beq.n	31444e <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x176>
  314388:	6834      	ldr	r4, [r6, #0]
  31438a:	2c00      	cmp	r4, #0
  31438c:	d05f      	beq.n	31444e <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x176>
  31438e:	42bc      	cmp	r4, r7
  314390:	d05d      	beq.n	31444e <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x176>
  314392:	2f00      	cmp	r7, #0
  314394:	d005      	beq.n	3143a2 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xca>
  314396:	1c38      	adds	r0, r7, #0
  314398:	f789 fa52 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31439c:	2800      	cmp	r0, #0
  31439e:	d163      	bne.n	314468 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x190>
  3143a0:	6834      	ldr	r4, [r6, #0]
  3143a2:	6823      	ldr	r3, [r4, #0]
  3143a4:	4640      	mov	r0, r8
  3143a6:	1c21      	adds	r1, r4, #0
  3143a8:	6ddb      	ldr	r3, [r3, #92]
  3143aa:	4798      	blx	r3
  3143ac:	683b      	ldr	r3, [r7, #0]
  3143ae:	4650      	mov	r0, sl
  3143b0:	1c39      	adds	r1, r7, #0
  3143b2:	6ddb      	ldr	r3, [r3, #92]
  3143b4:	4798      	blx	r3
  3143b6:	4652      	mov	r2, sl
  3143b8:	4641      	mov	r1, r8
  3143ba:	6848      	ldr	r0, [r1, #4]
  3143bc:	6851      	ldr	r1, [r2, #4]
  3143be:	f76a ea72 	blx	27e8a4 <_stack+0x1fe8a4>
  3143c2:	4643      	mov	r3, r8
  3143c4:	4652      	mov	r2, sl
  3143c6:	6891      	ldr	r1, [r2, #8]
  3143c8:	1c06      	adds	r6, r0, #0
  3143ca:	6898      	ldr	r0, [r3, #8]
  3143cc:	f76a ea6a 	blx	27e8a4 <_stack+0x1fe8a4>
  3143d0:	4652      	mov	r2, sl
  3143d2:	464b      	mov	r3, r9
  3143d4:	4641      	mov	r1, r8
  3143d6:	6098      	str	r0, [r3, #8]
  3143d8:	6808      	ldr	r0, [r1, #0]
  3143da:	6811      	ldr	r1, [r2, #0]
  3143dc:	f76a ea62 	blx	27e8a4 <_stack+0x1fe8a4>
  3143e0:	464b      	mov	r3, r9
  3143e2:	6018      	str	r0, [r3, #0]
  3143e4:	605e      	str	r6, [r3, #4]
  3143e6:	4648      	mov	r0, r9
  3143e8:	f77b fd46 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3143ec:	1c06      	adds	r6, r0, #0
  3143ee:	988b      	ldr	r0, [sp, #556]
  3143f0:	f76a ec74 	blx	27ecdc <_stack+0x1fecdc>
  3143f4:	4b69      	ldr	r3, [pc, #420]	(31459c <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2c4>)
  3143f6:	4a68      	ldr	r2, [pc, #416]	(314598 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2c0>)
  3143f8:	f76a ed5a 	blx	27eeb0 <_stack+0x1feeb0>
  3143fc:	4a68      	ldr	r2, [pc, #416]	(3145a0 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2c8>)
  3143fe:	4b69      	ldr	r3, [pc, #420]	(3145a4 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2cc>)
  314400:	f76a ea32 	blx	27e868 <_stack+0x1fe868>
  314404:	f76a e964 	blx	27e6d0 <_stack+0x1fe6d0>
  314408:	9000      	str	r0, [sp, #0]
  31440a:	9101      	str	r1, [sp, #4]
  31440c:	465a      	mov	r2, fp
  31440e:	6811      	ldr	r1, [r2, #0]
  314410:	6830      	ldr	r0, [r6, #0]
  314412:	f76a eebc 	blx	27f18c <_stack+0x1ff18c>
  314416:	465b      	mov	r3, fp
  314418:	9002      	str	r0, [sp, #8]
  31441a:	6859      	ldr	r1, [r3, #4]
  31441c:	6870      	ldr	r0, [r6, #4]
  31441e:	f76a eeb6 	blx	27f18c <_stack+0x1ff18c>
  314422:	1c01      	adds	r1, r0, #0
  314424:	9802      	ldr	r0, [sp, #8]
  314426:	f76a edda 	blx	27efdc <_stack+0x1fefdc>
  31442a:	465a      	mov	r2, fp
  31442c:	9002      	str	r0, [sp, #8]
  31442e:	6891      	ldr	r1, [r2, #8]
  314430:	68b0      	ldr	r0, [r6, #8]
  314432:	f76a eeac 	blx	27f18c <_stack+0x1ff18c>
  314436:	1c01      	adds	r1, r0, #0
  314438:	9802      	ldr	r0, [sp, #8]
  31443a:	f76a edd0 	blx	27efdc <_stack+0x1fefdc>
  31443e:	f76a ec4e 	blx	27ecdc <_stack+0x1fecdc>
  314442:	9a00      	ldr	r2, [sp, #0]
  314444:	9b01      	ldr	r3, [sp, #4]
  314446:	f76a e82a 	blx	27e49c <_stack+0x1fe49c>
  31444a:	2800      	cmp	r0, #0
  31444c:	d11d      	bne.n	31448a <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x1b2>
  31444e:	9b03      	ldr	r3, [sp, #12]
  314450:	3504      	adds	r5, #4
  314452:	42ab      	cmp	r3, r5
  314454:	d190      	bne.n	314378 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xa0>
  314456:	2381      	movs	r3, #129
  314458:	009b      	lsls	r3, r3, #2
  31445a:	449d      	add	sp, r3
  31445c:	bc3c      	pop	{r2, r3, r4, r5}
  31445e:	4690      	mov	r8, r2
  314460:	4699      	mov	r9, r3
  314462:	46a2      	mov	sl, r4
  314464:	46ab      	mov	fp, r5
  314466:	bdf0      	pop	{r4, r5, r6, r7, pc}
  314468:	6830      	ldr	r0, [r6, #0]
  31446a:	f789 f9e9 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31446e:	2800      	cmp	r0, #0
  314470:	d096      	beq.n	3143a0 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xc8>
  314472:	f7af f943 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  314476:	6832      	ldr	r2, [r6, #0]
  314478:	23b3      	movs	r3, #179
  31447a:	00db      	lsls	r3, r3, #3
  31447c:	58d1      	ldr	r1, [r2, r3]
  31447e:	58fa      	ldr	r2, [r7, r3]
  314480:	f00d fc82 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  314484:	2800      	cmp	r0, #0
  314486:	d1e2      	bne.n	31444e <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x176>
  314488:	e78a      	b.n	3143a0 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0xc8>
  31448a:	466b      	mov	r3, sp
  31448c:	33d1      	adds	r3, #209
  31448e:	33ff      	adds	r3, #255
  314490:	9300      	str	r3, [sp, #0]
  314492:	6823      	ldr	r3, [r4, #0]
  314494:	9800      	ldr	r0, [sp, #0]
  314496:	1c21      	adds	r1, r4, #0
  314498:	6ddb      	ldr	r3, [r3, #92]
  31449a:	4798      	blx	r3
  31449c:	683b      	ldr	r3, [r7, #0]
  31449e:	ae71      	add	r6, sp, #452
  3144a0:	1c30      	adds	r0, r6, #0
  3144a2:	6ddb      	ldr	r3, [r3, #92]
  3144a4:	1c39      	adds	r1, r7, #0
  3144a6:	4798      	blx	r3
  3144a8:	9971      	ldr	r1, [sp, #452]
  3144aa:	9874      	ldr	r0, [sp, #464]
  3144ac:	f76a e9fa 	blx	27e8a4 <_stack+0x1fe8a4>
  3144b0:	9900      	ldr	r1, [sp, #0]
  3144b2:	9002      	str	r0, [sp, #8]
  3144b4:	6848      	ldr	r0, [r1, #4]
  3144b6:	6871      	ldr	r1, [r6, #4]
  3144b8:	f76a e9f4 	blx	27e8a4 <_stack+0x1fe8a4>
  3144bc:	9a00      	ldr	r2, [sp, #0]
  3144be:	9004      	str	r0, [sp, #16]
  3144c0:	68b1      	ldr	r1, [r6, #8]
  3144c2:	6890      	ldr	r0, [r2, #8]
  3144c4:	f76a e9ee 	blx	27e8a4 <_stack+0x1fe8a4>
  3144c8:	1c06      	adds	r6, r0, #0
  3144ca:	9802      	ldr	r0, [sp, #8]
  3144cc:	1c01      	adds	r1, r0, #0
  3144ce:	f76a ee5e 	blx	27f18c <_stack+0x1ff18c>
  3144d2:	9000      	str	r0, [sp, #0]
  3144d4:	9804      	ldr	r0, [sp, #16]
  3144d6:	1c01      	adds	r1, r0, #0
  3144d8:	f76a ee58 	blx	27f18c <_stack+0x1ff18c>
  3144dc:	1c01      	adds	r1, r0, #0
  3144de:	9800      	ldr	r0, [sp, #0]
  3144e0:	f76a ed7c 	blx	27efdc <_stack+0x1fefdc>
  3144e4:	1c31      	adds	r1, r6, #0
  3144e6:	9000      	str	r0, [sp, #0]
  3144e8:	1c30      	adds	r0, r6, #0
  3144ea:	f76a ee50 	blx	27f18c <_stack+0x1ff18c>
  3144ee:	1c01      	adds	r1, r0, #0
  3144f0:	9800      	ldr	r0, [sp, #0]
  3144f2:	f76a ed74 	blx	27efdc <_stack+0x1fefdc>
  3144f6:	f76a ebf2 	blx	27ecdc <_stack+0x1fecdc>
  3144fa:	f76a e91a 	blx	27e730 <_stack+0x1fe730>
  3144fe:	f76a eb52 	blx	27eba4 <_stack+0x1feba4>
  314502:	1c01      	adds	r1, r0, #0
  314504:	988a      	ldr	r0, [sp, #552]
  314506:	f76a e9ce 	blx	27e8a4 <_stack+0x1fe8a4>
  31450a:	998a      	ldr	r1, [sp, #552]
  31450c:	f76a edd2 	blx	27f0b4 <_stack+0x1ff0b4>
  314510:	2100      	movs	r1, #0
  314512:	1c06      	adds	r6, r0, #0
  314514:	f76a eb64 	blx	27ebe0 <_stack+0x1febe0>
  314518:	2800      	cmp	r0, #0
  31451a:	d122      	bne.n	314562 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x28a>
  31451c:	21fe      	movs	r1, #254
  31451e:	1c30      	adds	r0, r6, #0
  314520:	0589      	lsls	r1, r1, #22
  314522:	f76a eb5e 	blx	27ebe0 <_stack+0x1febe0>
  314526:	2800      	cmp	r0, #0
  314528:	d101      	bne.n	31452e <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x256>
  31452a:	26fe      	movs	r6, #254
  31452c:	05b6      	lsls	r6, r6, #22
  31452e:	1c20      	adds	r0, r4, #0
  314530:	f789 f986 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  314534:	2800      	cmp	r0, #0
  314536:	d003      	beq.n	314540 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x268>
  314538:	4b1f      	ldr	r3, [pc, #124]	(3145b8 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2e0>)
  31453a:	58e3      	ldr	r3, [r4, r3]
  31453c:	2b00      	cmp	r3, #0
  31453e:	d012      	beq.n	314566 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x28e>
  314540:	988c      	ldr	r0, [sp, #560]
  314542:	f76a ec26 	blx	27ed90 <_stack+0x1fed90>
  314546:	1c31      	adds	r1, r6, #0
  314548:	f76a ee20 	blx	27f18c <_stack+0x1ff18c>
  31454c:	f76a ea22 	blx	27e994 <_stack+0x1fe994>
  314550:	6822      	ldr	r2, [r4, #0]
  314552:	23b8      	movs	r3, #184
  314554:	1c01      	adds	r1, r0, #0
  314556:	58d6      	ldr	r6, [r2, r3]
  314558:	1c20      	adds	r0, r4, #0
  31455a:	2201      	movs	r2, #1
  31455c:	1c3b      	adds	r3, r7, #0
  31455e:	47b0      	blx	r6
  314560:	e775      	b.n	31444e <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x176>
  314562:	2600      	movs	r6, #0
  314564:	e7e3      	b.n	31452e <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x256>
  314566:	4b15      	ldr	r3, [pc, #84]	(3145bc <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2e4>)
  314568:	2201      	movs	r2, #1
  31456a:	54e2      	strb	r2, [r4, r3]
  31456c:	9905      	ldr	r1, [sp, #20]
  31456e:	2387      	movs	r3, #135
  314570:	00db      	lsls	r3, r3, #3
  314572:	58ca      	ldr	r2, [r1, r3]
  314574:	4b12      	ldr	r3, [pc, #72]	(3145c0 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x2e8>)
  314576:	50e2      	str	r2, [r4, r3]
  314578:	466a      	mov	r2, sp
  31457a:	32b9      	adds	r2, #185
  31457c:	32ff      	adds	r2, #255
  31457e:	9200      	str	r2, [sp, #0]
  314580:	680b      	ldr	r3, [r1, #0]
  314582:	1c10      	adds	r0, r2, #0
  314584:	9905      	ldr	r1, [sp, #20]
  314586:	6ddb      	ldr	r3, [r3, #92]
  314588:	4798      	blx	r3
  31458a:	1c20      	adds	r0, r4, #0
  31458c:	9900      	ldr	r1, [sp, #0]
  31458e:	2200      	movs	r2, #0
  314590:	f7f8 ff00 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  314594:	e7d4      	b.n	314540 <_ZN9Character9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi+0x268>
  314596:	46c0      	nop			(mov r8, r8)
  314598:	53c8d4f1 	.word	0x53c8d4f1
  31459c:	400921fb 	.word	0x400921fb
  3145a0:	00000000 	.word	0x00000000
  3145a4:	40668000 	.word	0x40668000
  3145a8:	0035f898 	.word	0x0035f898
  3145ac:	fffffdfc 	.word	0xfffffdfc
  3145b0:	000012ac 	.word	0x000012ac
  3145b4:	42c80000 	.word	0x42c80000
  3145b8:	000005ac 	.word	0x000005ac
  3145bc:	00000451 	.word	0x00000451
  3145c0:	0000043c 	.word	0x0000043c
