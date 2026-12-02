/* _ZN17GameObjectManager13LoadMetatypesEv
 * GameObjectManager::LoadMetatypes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49008
 * Address: 0x0029e3a9  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49008
 * Status: analysis listing
 */

0029e3a8 <_ZN17GameObjectManager13LoadMetatypesEv>:
  29e3a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  29e3aa:	465f      	mov	r7, fp
  29e3ac:	4656      	mov	r6, sl
  29e3ae:	464d      	mov	r5, r9
  29e3b0:	4644      	mov	r4, r8
  29e3b2:	b4f0      	push	{r4, r5, r6, r7}
  29e3b4:	4941      	ldr	r1, [pc, #260]	(29e4bc <_ZN17GameObjectManager13LoadMetatypesEv+0x114>)
  29e3b6:	4a42      	ldr	r2, [pc, #264]	(29e4c0 <_ZN17GameObjectManager13LoadMetatypesEv+0x118>)
  29e3b8:	4c42      	ldr	r4, [pc, #264]	(29e4c4 <_ZN17GameObjectManager13LoadMetatypesEv+0x11c>)
  29e3ba:	4479      	add	r1, pc
  29e3bc:	588b      	ldr	r3, [r1, r2]
  29e3be:	44a5      	add	sp, r4
  29e3c0:	9101      	str	r1, [sp, #4]
  29e3c2:	4941      	ldr	r1, [pc, #260]	(29e4c8 <_ZN17GameObjectManager13LoadMetatypesEv+0x120>)
  29e3c4:	681b      	ldr	r3, [r3, #0]
  29e3c6:	9203      	str	r2, [sp, #12]
  29e3c8:	4469      	add	r1, sp
  29e3ca:	600b      	str	r3, [r1, #0]
  29e3cc:	9b01      	ldr	r3, [sp, #4]
  29e3ce:	493f      	ldr	r1, [pc, #252]	(29e4cc <_ZN17GameObjectManager13LoadMetatypesEv+0x124>)
  29e3d0:	466a      	mov	r2, sp
  29e3d2:	3224      	adds	r2, #36
  29e3d4:	1c04      	adds	r4, r0, #0
  29e3d6:	1859      	adds	r1, r3, r1
  29e3d8:	9202      	str	r2, [sp, #8]
  29e3da:	1c10      	adds	r0, r2, #0
  29e3dc:	2201      	movs	r2, #1
  29e3de:	f0cb fd89 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  29e3e2:	a905      	add	r1, sp, #20
  29e3e4:	2200      	movs	r2, #0
  29e3e6:	4689      	mov	r9, r1
  29e3e8:	1c08      	adds	r0, r1, #0
  29e3ea:	9902      	ldr	r1, [sp, #8]
  29e3ec:	f0cb faae 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  29e3f0:	4648      	mov	r0, r9
  29e3f2:	f0cb f937 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e3f6:	4b36      	ldr	r3, [pc, #216]	(29e4d0 <_ZN17GameObjectManager13LoadMetatypesEv+0x128>)
  29e3f8:	9a01      	ldr	r2, [sp, #4]
  29e3fa:	2581      	movs	r5, #129
  29e3fc:	00ed      	lsls	r5, r5, #3
  29e3fe:	18d2      	adds	r2, r2, r3
  29e400:	1c11      	adds	r1, r2, #0
  29e402:	5160      	str	r0, [r4, r5]
  29e404:	4693      	mov	fp, r2
  29e406:	2302      	movs	r3, #2
  29e408:	4a32      	ldr	r2, [pc, #200]	(29e4d4 <_ZN17GameObjectManager13LoadMetatypesEv+0x12c>)
  29e40a:	0080      	lsls	r0, r0, #2
  29e40c:	f7e3 f888 	bl	281520 <_Z11CustomAllocjPKcii>
  29e410:	4e31      	ldr	r6, [pc, #196]	(29e4d8 <_ZN17GameObjectManager13LoadMetatypesEv+0x130>)
  29e412:	22d2      	movs	r2, #210
  29e414:	0052      	lsls	r2, r2, #1
  29e416:	51a0      	str	r0, [r4, r6]
  29e418:	5960      	ldr	r0, [r4, r5]
  29e41a:	2302      	movs	r3, #2
  29e41c:	4659      	mov	r1, fp
  29e41e:	0080      	lsls	r0, r0, #2
  29e420:	f7e3 f87e 	bl	281520 <_Z11CustomAllocjPKcii>
  29e424:	5962      	ldr	r2, [r4, r5]
  29e426:	2382      	movs	r3, #130
  29e428:	00db      	lsls	r3, r3, #3
  29e42a:	4682      	mov	sl, r0
  29e42c:	50e0      	str	r0, [r4, r3]
  29e42e:	2a00      	cmp	r2, #0
  29e430:	dd29      	ble.n	29e486 <_ZN17GameObjectManager13LoadMetatypesEv+0xde>
  29e432:	46b0      	mov	r8, r6
  29e434:	1c1e      	adds	r6, r3, #0
  29e436:	465b      	mov	r3, fp
  29e438:	2700      	movs	r7, #0
  29e43a:	9300      	str	r3, [sp, #0]
  29e43c:	46ab      	mov	fp, r5
  29e43e:	e001      	b.n	29e444 <_ZN17GameObjectManager13LoadMetatypesEv+0x9c>
  29e440:	59a3      	ldr	r3, [r4, r6]
  29e442:	469a      	mov	sl, r3
  29e444:	4648      	mov	r0, r9
  29e446:	f0cb f90d 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e44a:	00bd      	lsls	r5, r7, #2
  29e44c:	4651      	mov	r1, sl
  29e44e:	5148      	str	r0, [r1, r5]
  29e450:	4642      	mov	r2, r8
  29e452:	58a3      	ldr	r3, [r4, r2]
  29e454:	22d4      	movs	r2, #212
  29e456:	9900      	ldr	r1, [sp, #0]
  29e458:	195b      	adds	r3, r3, r5
  29e45a:	469a      	mov	sl, r3
  29e45c:	59a3      	ldr	r3, [r4, r6]
  29e45e:	0052      	lsls	r2, r2, #1
  29e460:	3701      	adds	r7, #1
  29e462:	5958      	ldr	r0, [r3, r5]
  29e464:	2302      	movs	r3, #2
  29e466:	f7e3 f85b 	bl	281520 <_Z11CustomAllocjPKcii>
  29e46a:	4653      	mov	r3, sl
  29e46c:	6018      	str	r0, [r3, #0]
  29e46e:	4641      	mov	r1, r8
  29e470:	5863      	ldr	r3, [r4, r1]
  29e472:	4648      	mov	r0, r9
  29e474:	5959      	ldr	r1, [r3, r5]
  29e476:	59a3      	ldr	r3, [r4, r6]
  29e478:	595a      	ldr	r2, [r3, r5]
  29e47a:	f0cb f8b5 	bl	3695e8 <_ZN10DataStream4ReadEPvi>
  29e47e:	465a      	mov	r2, fp
  29e480:	58a3      	ldr	r3, [r4, r2]
  29e482:	42bb      	cmp	r3, r7
  29e484:	dcdc      	bgt.n	29e440 <_ZN17GameObjectManager13LoadMetatypesEv+0x98>
  29e486:	9901      	ldr	r1, [sp, #4]
  29e488:	4b14      	ldr	r3, [pc, #80]	(29e4dc <_ZN17GameObjectManager13LoadMetatypesEv+0x134>)
  29e48a:	9802      	ldr	r0, [sp, #8]
  29e48c:	58cb      	ldr	r3, [r1, r3]
  29e48e:	3308      	adds	r3, #8
  29e490:	9305      	str	r3, [sp, #20]
  29e492:	f0cb fd95 	bl	369fc0 <_ZN9ResStreamD1Ev>
  29e496:	9a01      	ldr	r2, [sp, #4]
  29e498:	9903      	ldr	r1, [sp, #12]
  29e49a:	5853      	ldr	r3, [r2, r1]
  29e49c:	490a      	ldr	r1, [pc, #40]	(29e4c8 <_ZN17GameObjectManager13LoadMetatypesEv+0x120>)
  29e49e:	4469      	add	r1, sp
  29e4a0:	680a      	ldr	r2, [r1, #0]
  29e4a2:	681b      	ldr	r3, [r3, #0]
  29e4a4:	429a      	cmp	r2, r3
  29e4a6:	d107      	bne.n	29e4b8 <_ZN17GameObjectManager13LoadMetatypesEv+0x110>
  29e4a8:	4b0d      	ldr	r3, [pc, #52]	(29e4e0 <_ZN17GameObjectManager13LoadMetatypesEv+0x138>)
  29e4aa:	449d      	add	sp, r3
  29e4ac:	bc3c      	pop	{r2, r3, r4, r5}
  29e4ae:	4690      	mov	r8, r2
  29e4b0:	4699      	mov	r9, r3
  29e4b2:	46a2      	mov	sl, r4
  29e4b4:	46ab      	mov	fp, r5
  29e4b6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29e4b8:	f7e0 e9ca 	blx	27e850 <_stack+0x1fe850>
  29e4bc:	003d57ca 	.word	0x003d57ca
  29e4c0:	00002ec8 	.word	0x00002ec8
  29e4c4:	fffffbb4 	.word	0xfffffbb4
  29e4c8:	00000444 	.word	0x00000444
  29e4cc:	fff456d4 	.word	0xfff456d4
  29e4d0:	fff456e8 	.word	0xfff456e8
  29e4d4:	000001a3 	.word	0x000001a3
  29e4d8:	0000040c 	.word	0x0000040c
  29e4dc:	00002348 	.word	0x00002348
  29e4e0:	0000044c 	.word	0x0000044c
