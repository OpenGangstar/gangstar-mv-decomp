/* _ZN4Data11ActorFollow4readEP11IStreamBase
 * Data::ActorFollow::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58280
 * Address: 0x00300411  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollow
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58280
 * Status: analysis listing
 */

00300410 <_ZN4Data11ActorFollow4readEP11IStreamBase>:
  300410:	b5f0      	push	{r4, r5, r6, r7, lr}
  300412:	4657      	mov	r7, sl
  300414:	4646      	mov	r6, r8
  300416:	b4c0      	push	{r6, r7}
  300418:	1d03      	adds	r3, r0, #4
  30041a:	b083      	sub	sp, #12
  30041c:	1c04      	adds	r4, r0, #0
  30041e:	1c0d      	adds	r5, r1, #0
  300420:	1c08      	adds	r0, r1, #0
  300422:	1c19      	adds	r1, r3, #0
  300424:	4698      	mov	r8, r3
  300426:	f7c8 fe1b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30042a:	2301      	movs	r3, #1
  30042c:	9301      	str	r3, [sp, #4]
  30042e:	af01      	add	r7, sp, #4
  300430:	4e43      	ldr	r6, [pc, #268]	(300540 <_ZN4Data11ActorFollow4readEP11IStreamBase+0x130>)
  300432:	783b      	ldrb	r3, [r7, #0]
  300434:	447e      	add	r6, pc
  300436:	2b00      	cmp	r3, #0
  300438:	d10f      	bne.n	30045a <_ZN4Data11ActorFollow4readEP11IStreamBase+0x4a>
  30043a:	4643      	mov	r3, r8
  30043c:	1de2      	adds	r2, r4, #7
  30043e:	7810      	ldrb	r0, [r2, #0]
  300440:	7819      	ldrb	r1, [r3, #0]
  300442:	4041      	eors	r1, r0
  300444:	7019      	strb	r1, [r3, #0]
  300446:	7810      	ldrb	r0, [r2, #0]
  300448:	4041      	eors	r1, r0
  30044a:	7011      	strb	r1, [r2, #0]
  30044c:	7818      	ldrb	r0, [r3, #0]
  30044e:	3a01      	subs	r2, #1
  300450:	4041      	eors	r1, r0
  300452:	7019      	strb	r1, [r3, #0]
  300454:	3301      	adds	r3, #1
  300456:	4293      	cmp	r3, r2
  300458:	d3f1      	bcc.n	30043e <_ZN4Data11ActorFollow4readEP11IStreamBase+0x2e>
  30045a:	2308      	movs	r3, #8
  30045c:	191b      	adds	r3, r3, r4
  30045e:	1c19      	adds	r1, r3, #0
  300460:	1c28      	adds	r0, r5, #0
  300462:	4698      	mov	r8, r3
  300464:	f7c8 fe04 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300468:	2301      	movs	r3, #1
  30046a:	9301      	str	r3, [sp, #4]
  30046c:	783b      	ldrb	r3, [r7, #0]
  30046e:	2b00      	cmp	r3, #0
  300470:	d110      	bne.n	300494 <_ZN4Data11ActorFollow4readEP11IStreamBase+0x84>
  300472:	1c22      	adds	r2, r4, #0
  300474:	4643      	mov	r3, r8
  300476:	320b      	adds	r2, #11
  300478:	7810      	ldrb	r0, [r2, #0]
  30047a:	7819      	ldrb	r1, [r3, #0]
  30047c:	4041      	eors	r1, r0
  30047e:	7019      	strb	r1, [r3, #0]
  300480:	7810      	ldrb	r0, [r2, #0]
  300482:	4041      	eors	r1, r0
  300484:	7011      	strb	r1, [r2, #0]
  300486:	7818      	ldrb	r0, [r3, #0]
  300488:	3a01      	subs	r2, #1
  30048a:	4041      	eors	r1, r0
  30048c:	7019      	strb	r1, [r3, #0]
  30048e:	3301      	adds	r3, #1
  300490:	4293      	cmp	r3, r2
  300492:	d3f1      	bcc.n	300478 <_ZN4Data11ActorFollow4readEP11IStreamBase+0x68>
  300494:	68e0      	ldr	r0, [r4, #12]
  300496:	2800      	cmp	r0, #0
  300498:	d001      	beq.n	30049e <_ZN4Data11ActorFollow4readEP11IStreamBase+0x8e>
  30049a:	f780 ffbd 	bl	281418 <_ZdaPv>
  30049e:	4b29      	ldr	r3, [pc, #164]	(300544 <_ZN4Data11ActorFollow4readEP11IStreamBase+0x134>)
  3004a0:	68a0      	ldr	r0, [r4, #8]
  3004a2:	22d7      	movs	r2, #215
  3004a4:	18f1      	adds	r1, r6, r3
  3004a6:	0052      	lsls	r2, r2, #1
  3004a8:	3001      	adds	r0, #1
  3004aa:	4698      	mov	r8, r3
  3004ac:	2302      	movs	r3, #2
  3004ae:	f781 f837 	bl	281520 <_Z11CustomAllocjPKcii>
  3004b2:	68a2      	ldr	r2, [r4, #8]
  3004b4:	1c01      	adds	r1, r0, #0
  3004b6:	60e0      	str	r0, [r4, #12]
  3004b8:	2300      	movs	r3, #0
  3004ba:	1c28      	adds	r0, r5, #0
  3004bc:	f781 f9e4 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3004c0:	68a3      	ldr	r3, [r4, #8]
  3004c2:	68e2      	ldr	r2, [r4, #12]
  3004c4:	2100      	movs	r1, #0
  3004c6:	1c28      	adds	r0, r5, #0
  3004c8:	54d1      	strb	r1, [r2, r3]
  3004ca:	2310      	movs	r3, #16
  3004cc:	191b      	adds	r3, r3, r4
  3004ce:	1c19      	adds	r1, r3, #0
  3004d0:	469a      	mov	sl, r3
  3004d2:	f7c8 fdcd 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3004d6:	2301      	movs	r3, #1
  3004d8:	9301      	str	r3, [sp, #4]
  3004da:	783b      	ldrb	r3, [r7, #0]
  3004dc:	2b00      	cmp	r3, #0
  3004de:	d110      	bne.n	300502 <_ZN4Data11ActorFollow4readEP11IStreamBase+0xf2>
  3004e0:	1c22      	adds	r2, r4, #0
  3004e2:	4653      	mov	r3, sl
  3004e4:	3213      	adds	r2, #19
  3004e6:	7810      	ldrb	r0, [r2, #0]
  3004e8:	7819      	ldrb	r1, [r3, #0]
  3004ea:	4041      	eors	r1, r0
  3004ec:	7019      	strb	r1, [r3, #0]
  3004ee:	7810      	ldrb	r0, [r2, #0]
  3004f0:	4041      	eors	r1, r0
  3004f2:	7011      	strb	r1, [r2, #0]
  3004f4:	7818      	ldrb	r0, [r3, #0]
  3004f6:	3a01      	subs	r2, #1
  3004f8:	4041      	eors	r1, r0
  3004fa:	7019      	strb	r1, [r3, #0]
  3004fc:	3301      	adds	r3, #1
  3004fe:	4293      	cmp	r3, r2
  300500:	d3f1      	bcc.n	3004e6 <_ZN4Data11ActorFollow4readEP11IStreamBase+0xd6>
  300502:	6960      	ldr	r0, [r4, #20]
  300504:	2800      	cmp	r0, #0
  300506:	d001      	beq.n	30050c <_ZN4Data11ActorFollow4readEP11IStreamBase+0xfc>
  300508:	f780 ff86 	bl	281418 <_ZdaPv>
  30050c:	6920      	ldr	r0, [r4, #16]
  30050e:	4643      	mov	r3, r8
  300510:	22dc      	movs	r2, #220
  300512:	18f1      	adds	r1, r6, r3
  300514:	0052      	lsls	r2, r2, #1
  300516:	2302      	movs	r3, #2
  300518:	3001      	adds	r0, #1
  30051a:	f781 f801 	bl	281520 <_Z11CustomAllocjPKcii>
  30051e:	6922      	ldr	r2, [r4, #16]
  300520:	1c01      	adds	r1, r0, #0
  300522:	6160      	str	r0, [r4, #20]
  300524:	2300      	movs	r3, #0
  300526:	1c28      	adds	r0, r5, #0
  300528:	f781 f9ae 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30052c:	6962      	ldr	r2, [r4, #20]
  30052e:	6923      	ldr	r3, [r4, #16]
  300530:	2100      	movs	r1, #0
  300532:	b003      	add	sp, #12
  300534:	54d1      	strb	r1, [r2, r3]
  300536:	bc0c      	pop	{r2, r3}
  300538:	4690      	mov	r8, r2
  30053a:	469a      	mov	sl, r3
  30053c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30053e:	46c0      	nop			(mov r8, r8)
  300540:	00373750 	.word	0x00373750
  300544:	fff48c6c 	.word	0xfff48c6c
