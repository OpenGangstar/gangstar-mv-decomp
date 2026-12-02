/* _ZN11MenuManager7initMapEv
 * MenuManager::initMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51922
 * Address: 0x003583d1  Size: 0x190
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager_Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51922
 * Status: analysis listing
 */

003583d0 <_ZN11MenuManager7initMapEv>:
  3583d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3583d2:	4657      	mov	r7, sl
  3583d4:	4646      	mov	r6, r8
  3583d6:	b4c0      	push	{r6, r7}
  3583d8:	b091      	sub	sp, #68
  3583da:	1c04      	adds	r4, r0, #0
  3583dc:	f72a f814 	bl	282408 <_ZN11Application11GetInstanceEv>
  3583e0:	aa0f      	add	r2, sp, #60
  3583e2:	a90e      	add	r1, sp, #56
  3583e4:	f72b f972 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  3583e8:	9b0e      	ldr	r3, [sp, #56]
  3583ea:	2600      	movs	r6, #0
  3583ec:	4d58      	ldr	r5, [pc, #352]	(358550 <_ZN11MenuManager7initMapEv+0x180>)
  3583ee:	6063      	str	r3, [r4, #4]
  3583f0:	9b0f      	ldr	r3, [sp, #60]
  3583f2:	61e6      	str	r6, [r4, #28]
  3583f4:	447d      	add	r5, pc
  3583f6:	60a3      	str	r3, [r4, #8]
  3583f8:	f762 fe1a 	bl	2bb030 <_ZN3Map11getInstanceEv>
  3583fc:	6803      	ldr	r3, [r0, #0]
  3583fe:	6a58      	ldr	r0, [r3, #36]
  358400:	f726 ecc6 	blx	27ed90 <_stack+0x1fed90>
  358404:	4953      	ldr	r1, [pc, #332]	(358554 <_ZN11MenuManager7initMapEv+0x184>)
  358406:	f726 ee56 	blx	27f0b4 <_stack+0x1ff0b4>
  35840a:	6260      	str	r0, [r4, #36]
  35840c:	f762 fe10 	bl	2bb030 <_ZN3Map11getInstanceEv>
  358410:	2300      	movs	r3, #0
  358412:	6043      	str	r3, [r0, #4]
  358414:	69e7      	ldr	r7, [r4, #28]
  358416:	f762 fe0b 	bl	2bb030 <_ZN3Map11getInstanceEv>
  35841a:	4b4f      	ldr	r3, [pc, #316]	(358558 <_ZN11MenuManager7initMapEv+0x188>)
  35841c:	6147      	str	r7, [r0, #20]
  35841e:	6186      	str	r6, [r0, #24]
  358420:	58eb      	ldr	r3, [r5, r3]
  358422:	af09      	add	r7, sp, #36
  358424:	681d      	ldr	r5, [r3, #0]
  358426:	686b      	ldr	r3, [r5, #4]
  358428:	1d28      	adds	r0, r5, #4
  35842a:	4682      	mov	sl, r0
  35842c:	6ddb      	ldr	r3, [r3, #92]
  35842e:	1c38      	adds	r0, r7, #0
  358430:	4651      	mov	r1, sl
  358432:	4798      	blx	r3
  358434:	682b      	ldr	r3, [r5, #0]
  358436:	1c28      	adds	r0, r5, #0
  358438:	6c5b      	ldr	r3, [r3, #68]
  35843a:	4798      	blx	r3
  35843c:	1e06      	subs	r6, r0, #0
  35843e:	d100      	bne.n	358442 <_ZN11MenuManager7initMapEv+0x72>
  358440:	e07e      	b.n	358540 <_ZN11MenuManager7initMapEv+0x170>
  358442:	6833      	ldr	r3, [r6, #0]
  358444:	a906      	add	r1, sp, #24
  358446:	1c08      	adds	r0, r1, #0
  358448:	4688      	mov	r8, r1
  35844a:	6ddb      	ldr	r3, [r3, #92]
  35844c:	1c31      	adds	r1, r6, #0
  35844e:	4798      	blx	r3
  358450:	4640      	mov	r0, r8
  358452:	9a06      	ldr	r2, [sp, #24]
  358454:	6843      	ldr	r3, [r0, #4]
  358456:	6881      	ldr	r1, [r0, #8]
  358458:	9209      	str	r2, [sp, #36]
  35845a:	607b      	str	r3, [r7, #4]
  35845c:	60b9      	str	r1, [r7, #8]
  35845e:	a90c      	add	r1, sp, #48
  358460:	604b      	str	r3, [r1, #4]
  358462:	1c20      	adds	r0, r4, #0
  358464:	920c      	str	r2, [sp, #48]
  358466:	f7ff fb93 	bl	357b90 <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE>
  35846a:	686b      	ldr	r3, [r5, #4]
  35846c:	af03      	add	r7, sp, #12
  35846e:	1c38      	adds	r0, r7, #0
  358470:	6e9b      	ldr	r3, [r3, #104]
  358472:	4651      	mov	r1, sl
  358474:	4798      	blx	r3
  358476:	2e00      	cmp	r6, #0
  358478:	d065      	beq.n	358546 <_ZN11MenuManager7initMapEv+0x176>
  35847a:	6833      	ldr	r3, [r6, #0]
  35847c:	466c      	mov	r4, sp
  35847e:	1c31      	adds	r1, r6, #0
  358480:	6e9b      	ldr	r3, [r3, #104]
  358482:	4668      	mov	r0, sp
  358484:	4798      	blx	r3
  358486:	6865      	ldr	r5, [r4, #4]
  358488:	9e00      	ldr	r6, [sp, #0]
  35848a:	68a4      	ldr	r4, [r4, #8]
  35848c:	607d      	str	r5, [r7, #4]
  35848e:	9603      	str	r6, [sp, #12]
  358490:	60bc      	str	r4, [r7, #8]
  358492:	1c30      	adds	r0, r6, #0
  358494:	2100      	movs	r1, #0
  358496:	f726 ee7a 	blx	27f18c <_stack+0x1ff18c>
  35849a:	1c29      	adds	r1, r5, #0
  35849c:	f726 ed9e 	blx	27efdc <_stack+0x1fefdc>
  3584a0:	2100      	movs	r1, #0
  3584a2:	1c07      	adds	r7, r0, #0
  3584a4:	1c20      	adds	r0, r4, #0
  3584a6:	f726 ee72 	blx	27f18c <_stack+0x1ff18c>
  3584aa:	1c01      	adds	r1, r0, #0
  3584ac:	1c38      	adds	r0, r7, #0
  3584ae:	f726 ed96 	blx	27efdc <_stack+0x1fefdc>
  3584b2:	1c31      	adds	r1, r6, #0
  3584b4:	1c07      	adds	r7, r0, #0
  3584b6:	1c30      	adds	r0, r6, #0
  3584b8:	f726 ee68 	blx	27f18c <_stack+0x1ff18c>
  3584bc:	1c29      	adds	r1, r5, #0
  3584be:	1c06      	adds	r6, r0, #0
  3584c0:	1c28      	adds	r0, r5, #0
  3584c2:	f726 ee64 	blx	27f18c <_stack+0x1ff18c>
  3584c6:	1c01      	adds	r1, r0, #0
  3584c8:	1c30      	adds	r0, r6, #0
  3584ca:	f726 ed88 	blx	27efdc <_stack+0x1fefdc>
  3584ce:	1c21      	adds	r1, r4, #0
  3584d0:	1c05      	adds	r5, r0, #0
  3584d2:	1c20      	adds	r0, r4, #0
  3584d4:	f726 ee5a 	blx	27f18c <_stack+0x1ff18c>
  3584d8:	1c01      	adds	r1, r0, #0
  3584da:	1c28      	adds	r0, r5, #0
  3584dc:	f726 ed7e 	blx	27efdc <_stack+0x1fefdc>
  3584e0:	f726 ebfc 	blx	27ecdc <_stack+0x1fecdc>
  3584e4:	f726 e924 	blx	27e730 <_stack+0x1fe730>
  3584e8:	f726 eb5c 	blx	27eba4 <_stack+0x1feba4>
  3584ec:	1c01      	adds	r1, r0, #0
  3584ee:	1c38      	adds	r0, r7, #0
  3584f0:	f726 ede0 	blx	27f0b4 <_stack+0x1ff0b4>
  3584f4:	4919      	ldr	r1, [pc, #100]	(35855c <_ZN11MenuManager7initMapEv+0x18c>)
  3584f6:	1c04      	adds	r4, r0, #0
  3584f8:	f726 eb72 	blx	27ebe0 <_stack+0x1febe0>
  3584fc:	2800      	cmp	r0, #0
  3584fe:	d015      	beq.n	35852c <_ZN11MenuManager7initMapEv+0x15c>
  358500:	4c16      	ldr	r4, [pc, #88]	(35855c <_ZN11MenuManager7initMapEv+0x18c>)
  358502:	1c20      	adds	r0, r4, #0
  358504:	f726 e9e6 	blx	27e8d4 <_stack+0x1fe8d4>
  358508:	2100      	movs	r1, #0
  35850a:	1c04      	adds	r4, r0, #0
  35850c:	9803      	ldr	r0, [sp, #12]
  35850e:	f726 e994 	blx	27e838 <_stack+0x1fe838>
  358512:	2800      	cmp	r0, #0
  358514:	d102      	bne.n	35851c <_ZN11MenuManager7initMapEv+0x14c>
  358516:	2180      	movs	r1, #128
  358518:	0609      	lsls	r1, r1, #24
  35851a:	1864      	adds	r4, r4, r1
  35851c:	f763 fab8 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  358520:	b011      	add	sp, #68
  358522:	60c4      	str	r4, [r0, #12]
  358524:	bc0c      	pop	{r2, r3}
  358526:	4690      	mov	r8, r2
  358528:	469a      	mov	sl, r3
  35852a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35852c:	21fe      	movs	r1, #254
  35852e:	1c20      	adds	r0, r4, #0
  358530:	0589      	lsls	r1, r1, #22
  358532:	f726 eb56 	blx	27ebe0 <_stack+0x1febe0>
  358536:	2800      	cmp	r0, #0
  358538:	d1e3      	bne.n	358502 <_ZN11MenuManager7initMapEv+0x132>
  35853a:	24fe      	movs	r4, #254
  35853c:	05a4      	lsls	r4, r4, #22
  35853e:	e7e0      	b.n	358502 <_ZN11MenuManager7initMapEv+0x132>
  358540:	9a09      	ldr	r2, [sp, #36]
  358542:	687b      	ldr	r3, [r7, #4]
  358544:	e78b      	b.n	35845e <_ZN11MenuManager7initMapEv+0x8e>
  358546:	9e03      	ldr	r6, [sp, #12]
  358548:	687d      	ldr	r5, [r7, #4]
  35854a:	68bc      	ldr	r4, [r7, #8]
  35854c:	e7a1      	b.n	358492 <_ZN11MenuManager7initMapEv+0xc2>
  35854e:	46c0      	nop			(mov r8, r8)
  358550:	0031b790 	.word	0x0031b790
  358554:	43f00000 	.word	0x43f00000
  358558:	00002844 	.word	0x00002844
  35855c:	bf800000 	.word	0xbf800000
