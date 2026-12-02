/* _ZN14ScriptCommands12ObjectMoveTo5setupEv
 * ScriptCommands::ObjectMoveTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51540
 * Address: 0x002fa221  Size: 0x254
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51540
 * Status: analysis listing
 */

002fa220 <_ZN14ScriptCommands12ObjectMoveTo5setupEv>:
  2fa220:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fa222:	4657      	mov	r7, sl
  2fa224:	464e      	mov	r6, r9
  2fa226:	4645      	mov	r5, r8
  2fa228:	b4e0      	push	{r5, r6, r7}
  2fa22a:	1c06      	adds	r6, r0, #0
  2fa22c:	69f1      	ldr	r1, [r6, #28]
  2fa22e:	b092      	sub	sp, #72
  2fa230:	6840      	ldr	r0, [r0, #4]
  2fa232:	f7ed fe21 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fa236:	6873      	ldr	r3, [r6, #4]
  2fa238:	1c04      	adds	r4, r0, #0
  2fa23a:	4d89      	ldr	r5, [pc, #548]	(2fa460 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x240>)
  2fa23c:	6158      	str	r0, [r3, #20]
  2fa23e:	6870      	ldr	r0, [r6, #4]
  2fa240:	6971      	ldr	r1, [r6, #20]
  2fa242:	f7ed fe19 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fa246:	1c06      	adds	r6, r0, #0
  2fa248:	1c20      	adds	r0, r4, #0
  2fa24a:	447d      	add	r5, pc
  2fa24c:	f7a3 faf8 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2fa250:	2800      	cmp	r0, #0
  2fa252:	d000      	beq.n	2fa256 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x36>
  2fa254:	e08c      	b.n	2fa370 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x150>
  2fa256:	4b83      	ldr	r3, [pc, #524]	(2fa464 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x244>)
  2fa258:	58ea      	ldr	r2, [r5, r3]
  2fa25a:	2324      	movs	r3, #36
  2fa25c:	5ce3      	ldrb	r3, [r4, r3]
  2fa25e:	56d3      	ldrsb	r3, [r2, r3]
  2fa260:	2b08      	cmp	r3, #8
  2fa262:	d100      	bne.n	2fa266 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x46>
  2fa264:	e0c9      	b.n	2fa3fa <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x1da>
  2fa266:	6823      	ldr	r3, [r4, #0]
  2fa268:	af0f      	add	r7, sp, #60
  2fa26a:	1c38      	adds	r0, r7, #0
  2fa26c:	6ddb      	ldr	r3, [r3, #92]
  2fa26e:	1c21      	adds	r1, r4, #0
  2fa270:	4798      	blx	r3
  2fa272:	6833      	ldr	r3, [r6, #0]
  2fa274:	a90c      	add	r1, sp, #48
  2fa276:	4688      	mov	r8, r1
  2fa278:	1c08      	adds	r0, r1, #0
  2fa27a:	6ddb      	ldr	r3, [r3, #92]
  2fa27c:	1c31      	adds	r1, r6, #0
  2fa27e:	4798      	blx	r3
  2fa280:	4643      	mov	r3, r8
  2fa282:	2200      	movs	r2, #0
  2fa284:	609a      	str	r2, [r3, #8]
  2fa286:	60ba      	str	r2, [r7, #8]
  2fa288:	990c      	ldr	r1, [sp, #48]
  2fa28a:	980f      	ldr	r0, [sp, #60]
  2fa28c:	4692      	mov	sl, r2
  2fa28e:	f784 eb0a 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa292:	4642      	mov	r2, r8
  2fa294:	6851      	ldr	r1, [r2, #4]
  2fa296:	4681      	mov	r9, r0
  2fa298:	6878      	ldr	r0, [r7, #4]
  2fa29a:	f784 eb04 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa29e:	4649      	mov	r1, r9
  2fa2a0:	1c07      	adds	r7, r0, #0
  2fa2a2:	4648      	mov	r0, r9
  2fa2a4:	f784 ef72 	blx	27f18c <_stack+0x1ff18c>
  2fa2a8:	1c39      	adds	r1, r7, #0
  2fa2aa:	4680      	mov	r8, r0
  2fa2ac:	1c38      	adds	r0, r7, #0
  2fa2ae:	f784 ef6e 	blx	27f18c <_stack+0x1ff18c>
  2fa2b2:	1c01      	adds	r1, r0, #0
  2fa2b4:	4640      	mov	r0, r8
  2fa2b6:	f784 ee92 	blx	27efdc <_stack+0x1fefdc>
  2fa2ba:	4651      	mov	r1, sl
  2fa2bc:	f784 ee8e 	blx	27efdc <_stack+0x1fefdc>
  2fa2c0:	f784 ed0c 	blx	27ecdc <_stack+0x1fecdc>
  2fa2c4:	f784 ea34 	blx	27e730 <_stack+0x1fe730>
  2fa2c8:	9000      	str	r0, [sp, #0]
  2fa2ca:	9101      	str	r1, [sp, #4]
  2fa2cc:	1c20      	adds	r0, r4, #0
  2fa2ce:	f7a3 fab7 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2fa2d2:	2800      	cmp	r0, #0
  2fa2d4:	d11a      	bne.n	2fa30c <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xec>
  2fa2d6:	1c20      	adds	r0, r4, #0
  2fa2d8:	f7a3 fab2 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2fa2dc:	2800      	cmp	r0, #0
  2fa2de:	d000      	beq.n	2fa2e2 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xc2>
  2fa2e0:	e0a4      	b.n	2fa42c <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x20c>
  2fa2e2:	6823      	ldr	r3, [r4, #0]
  2fa2e4:	1c20      	adds	r0, r4, #0
  2fa2e6:	1c31      	adds	r1, r6, #0
  2fa2e8:	6f9b      	ldr	r3, [r3, #120]
  2fa2ea:	4798      	blx	r3
  2fa2ec:	6823      	ldr	r3, [r4, #0]
  2fa2ee:	1c20      	adds	r0, r4, #0
  2fa2f0:	2100      	movs	r1, #0
  2fa2f2:	69db      	ldr	r3, [r3, #28]
  2fa2f4:	4798      	blx	r3
  2fa2f6:	1c20      	adds	r0, r4, #0
  2fa2f8:	f012 f8aa 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2fa2fc:	2800      	cmp	r0, #0
  2fa2fe:	d15c      	bne.n	2fa3ba <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x19a>
  2fa300:	b012      	add	sp, #72
  2fa302:	bc1c      	pop	{r2, r3, r4}
  2fa304:	4690      	mov	r8, r2
  2fa306:	4699      	mov	r9, r3
  2fa308:	46a2      	mov	sl, r4
  2fa30a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fa30c:	9800      	ldr	r0, [sp, #0]
  2fa30e:	9901      	ldr	r1, [sp, #4]
  2fa310:	f784 ec48 	blx	27eba4 <_stack+0x1feba4>
  2fa314:	4954      	ldr	r1, [pc, #336]	(2fa468 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x248>)
  2fa316:	f784 ed5a 	blx	27edcc <_stack+0x1fedcc>
  2fa31a:	2800      	cmp	r0, #0
  2fa31c:	d0db      	beq.n	2fa2d6 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xb6>
  2fa31e:	1c20      	adds	r0, r4, #0
  2fa320:	f794 fa16 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fa324:	2800      	cmp	r0, #0
  2fa326:	d1d6      	bne.n	2fa2d6 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xb6>
  2fa328:	6822      	ldr	r2, [r4, #0]
  2fa32a:	2388      	movs	r3, #136
  2fa32c:	1c20      	adds	r0, r4, #0
  2fa32e:	58d3      	ldr	r3, [r2, r3]
  2fa330:	4798      	blx	r3
  2fa332:	2800      	cmp	r0, #0
  2fa334:	d1cf      	bne.n	2fa2d6 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xb6>
  2fa336:	6833      	ldr	r3, [r6, #0]
  2fa338:	af09      	add	r7, sp, #36
  2fa33a:	1c38      	adds	r0, r7, #0
  2fa33c:	1c31      	adds	r1, r6, #0
  2fa33e:	6e9b      	ldr	r3, [r3, #104]
  2fa340:	4798      	blx	r3
  2fa342:	687a      	ldr	r2, [r7, #4]
  2fa344:	68bb      	ldr	r3, [r7, #8]
  2fa346:	9809      	ldr	r0, [sp, #36]
  2fa348:	2180      	movs	r1, #128
  2fa34a:	2680      	movs	r6, #128
  2fa34c:	0609      	lsls	r1, r1, #24
  2fa34e:	0636      	lsls	r6, r6, #24
  2fa350:	1852      	adds	r2, r2, r1
  2fa352:	185b      	adds	r3, r3, r1
  2fa354:	1980      	adds	r0, r0, r6
  2fa356:	a906      	add	r1, sp, #24
  2fa358:	9006      	str	r0, [sp, #24]
  2fa35a:	604a      	str	r2, [r1, #4]
  2fa35c:	608b      	str	r3, [r1, #8]
  2fa35e:	1c20      	adds	r0, r4, #0
  2fa360:	f012 f8fc 	bl	30c55c <_ZN9Character16setTurnDirectionEN6glitch4core8vector3dIfEE>
  2fa364:	2182      	movs	r1, #130
  2fa366:	1c20      	adds	r0, r4, #0
  2fa368:	05c9      	lsls	r1, r1, #23
  2fa36a:	f012 f907 	bl	30c57c <_ZN9Character9startTurnEf>
  2fa36e:	e7bd      	b.n	2fa2ec <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xcc>
  2fa370:	1c30      	adds	r0, r6, #0
  2fa372:	f7a3 f9ff 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2fa376:	2800      	cmp	r0, #0
  2fa378:	d14a      	bne.n	2fa410 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x1f0>
  2fa37a:	1c20      	adds	r0, r4, #0
  2fa37c:	f01a ff52 	bl	315224 <_ZN9Character15reparentToWorldEv>
  2fa380:	6822      	ldr	r2, [r4, #0]
  2fa382:	238e      	movs	r3, #142
  2fa384:	005b      	lsls	r3, r3, #1
  2fa386:	58d3      	ldr	r3, [r2, r3]
  2fa388:	1c20      	adds	r0, r4, #0
  2fa38a:	4798      	blx	r3
  2fa38c:	69a0      	ldr	r0, [r4, #24]
  2fa38e:	f7a9 f921 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  2fa392:	6822      	ldr	r2, [r4, #0]
  2fa394:	2386      	movs	r3, #134
  2fa396:	005b      	lsls	r3, r3, #1
  2fa398:	58d3      	ldr	r3, [r2, r3]
  2fa39a:	1c20      	adds	r0, r4, #0
  2fa39c:	4798      	blx	r3
  2fa39e:	2800      	cmp	r0, #0
  2fa3a0:	d006      	beq.n	2fa3b0 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x190>
  2fa3a2:	6822      	ldr	r2, [r4, #0]
  2fa3a4:	23a6      	movs	r3, #166
  2fa3a6:	005b      	lsls	r3, r3, #1
  2fa3a8:	58d3      	ldr	r3, [r2, r3]
  2fa3aa:	1c20      	adds	r0, r4, #0
  2fa3ac:	2101      	movs	r1, #1
  2fa3ae:	4798      	blx	r3
  2fa3b0:	238c      	movs	r3, #140
  2fa3b2:	00db      	lsls	r3, r3, #3
  2fa3b4:	2200      	movs	r2, #0
  2fa3b6:	50e2      	str	r2, [r4, r3]
  2fa3b8:	e74d      	b.n	2fa256 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x36>
  2fa3ba:	6822      	ldr	r2, [r4, #0]
  2fa3bc:	239e      	movs	r3, #158
  2fa3be:	005b      	lsls	r3, r3, #1
  2fa3c0:	58d3      	ldr	r3, [r2, r3]
  2fa3c2:	1c20      	adds	r0, r4, #0
  2fa3c4:	4798      	blx	r3
  2fa3c6:	f7cb f8ad 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2fa3ca:	2804      	cmp	r0, #4
  2fa3cc:	d198      	bne.n	2fa300 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xe0>
  2fa3ce:	6822      	ldr	r2, [r4, #0]
  2fa3d0:	23f8      	movs	r3, #248
  2fa3d2:	1c20      	adds	r0, r4, #0
  2fa3d4:	58d3      	ldr	r3, [r2, r3]
  2fa3d6:	2101      	movs	r1, #1
  2fa3d8:	4798      	blx	r3
  2fa3da:	4b24      	ldr	r3, [pc, #144]	(2fa46c <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x24c>)
  2fa3dc:	58eb      	ldr	r3, [r5, r3]
  2fa3de:	681c      	ldr	r4, [r3, #0]
  2fa3e0:	4b23      	ldr	r3, [pc, #140]	(2fa470 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x250>)
  2fa3e2:	58eb      	ldr	r3, [r5, r3]
  2fa3e4:	6818      	ldr	r0, [r3, #0]
  2fa3e6:	2390      	movs	r3, #144
  2fa3e8:	6802      	ldr	r2, [r0, #0]
  2fa3ea:	58d3      	ldr	r3, [r2, r3]
  2fa3ec:	4798      	blx	r3
  2fa3ee:	2104      	movs	r1, #4
  2fa3f0:	1c02      	adds	r2, r0, #0
  2fa3f2:	1c20      	adds	r0, r4, #0
  2fa3f4:	f7cd fe1a 	bl	2c802c <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>
  2fa3f8:	e782      	b.n	2fa300 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xe0>
  2fa3fa:	1c30      	adds	r0, r6, #0
  2fa3fc:	f7a3 f9ba 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2fa400:	2800      	cmp	r0, #0
  2fa402:	d100      	bne.n	2fa406 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x1e6>
  2fa404:	e72f      	b.n	2fa266 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x46>
  2fa406:	1c20      	adds	r0, r4, #0
  2fa408:	1c31      	adds	r1, r6, #0
  2fa40a:	f01b fd87 	bl	315f1c <_ZN9Character13moveToVehicleEP7Vehicle>
  2fa40e:	e76d      	b.n	2fa2ec <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xcc>
  2fa410:	6822      	ldr	r2, [r4, #0]
  2fa412:	2386      	movs	r3, #134
  2fa414:	005b      	lsls	r3, r3, #1
  2fa416:	58d3      	ldr	r3, [r2, r3]
  2fa418:	1c20      	adds	r0, r4, #0
  2fa41a:	4798      	blx	r3
  2fa41c:	4286      	cmp	r6, r0
  2fa41e:	d1ac      	bne.n	2fa37a <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x15a>
  2fa420:	6823      	ldr	r3, [r4, #0]
  2fa422:	1c20      	adds	r0, r4, #0
  2fa424:	2100      	movs	r1, #0
  2fa426:	69db      	ldr	r3, [r3, #28]
  2fa428:	4798      	blx	r3
  2fa42a:	e769      	b.n	2fa300 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xe0>
  2fa42c:	1c20      	adds	r0, r4, #0
  2fa42e:	f012 f81f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2fa432:	2800      	cmp	r0, #0
  2fa434:	d100      	bne.n	2fa438 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x218>
  2fa436:	e754      	b.n	2fa2e2 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xc2>
  2fa438:	23e1      	movs	r3, #225
  2fa43a:	1f22      	subs	r2, r4, #4
  2fa43c:	00db      	lsls	r3, r3, #3
  2fa43e:	58d3      	ldr	r3, [r2, r3]
  2fa440:	2b00      	cmp	r3, #0
  2fa442:	d100      	bne.n	2fa446 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0x226>
  2fa444:	e74d      	b.n	2fa2e2 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xc2>
  2fa446:	6833      	ldr	r3, [r6, #0]
  2fa448:	af03      	add	r7, sp, #12
  2fa44a:	1c38      	adds	r0, r7, #0
  2fa44c:	1c31      	adds	r1, r6, #0
  2fa44e:	6ddb      	ldr	r3, [r3, #92]
  2fa450:	4798      	blx	r3
  2fa452:	1c20      	adds	r0, r4, #0
  2fa454:	1c39      	adds	r1, r7, #0
  2fa456:	2200      	movs	r2, #0
  2fa458:	f016 f994 	bl	310784 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb>
  2fa45c:	e741      	b.n	2fa2e2 <_ZN14ScriptCommands12ObjectMoveTo5setupEv+0xc2>
  2fa45e:	46c0      	nop			(mov r8, r8)
  2fa460:	0037993a 	.word	0x0037993a
  2fa464:	000005a4 	.word	0x000005a4
  2fa468:	41a00000 	.word	0x41a00000
  2fa46c:	00001224 	.word	0x00001224
  2fa470:	00002844 	.word	0x00002844
