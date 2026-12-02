/* _Z6NewAppiPPc
 * NewApp(int, char**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70896
 * Address: 0x00287431  Size: 0x21c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:NewApp
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70896
 * Status: analysis listing
 */

00287430 <_Z6NewAppiPPc>:
  287430:	b5f0      	push	{r4, r5, r6, r7, lr}
  287432:	465f      	mov	r7, fp
  287434:	4656      	mov	r6, sl
  287436:	464d      	mov	r5, r9
  287438:	4644      	mov	r4, r8
  28743a:	b4f0      	push	{r4, r5, r6, r7}
  28743c:	4d6c      	ldr	r5, [pc, #432]	(2875f0 <_Z6NewAppiPPc+0x1c0>)
  28743e:	4a6d      	ldr	r2, [pc, #436]	(2875f4 <_Z6NewAppiPPc+0x1c4>)
  287440:	b085      	sub	sp, #20
  287442:	447d      	add	r5, pc
  287444:	58ab      	ldr	r3, [r5, r2]
  287446:	4693      	mov	fp, r2
  287448:	2201      	movs	r2, #1
  28744a:	1c07      	adds	r7, r0, #0
  28744c:	1c0e      	adds	r6, r1, #0
  28744e:	701a      	strb	r2, [r3, #0]
  287450:	2800      	cmp	r0, #0
  287452:	dd2a      	ble.n	2874aa <_Z6NewAppiPPc+0x7a>
  287454:	4b68      	ldr	r3, [pc, #416]	(2875f8 <_Z6NewAppiPPc+0x1c8>)
  287456:	2400      	movs	r4, #0
  287458:	9400      	str	r4, [sp, #0]
  28745a:	195b      	adds	r3, r3, r5
  28745c:	4699      	mov	r9, r3
  28745e:	4b67      	ldr	r3, [pc, #412]	(2875fc <_Z6NewAppiPPc+0x1cc>)
  287460:	18eb      	adds	r3, r5, r3
  287462:	9301      	str	r3, [sp, #4]
  287464:	4b66      	ldr	r3, [pc, #408]	(287600 <_Z6NewAppiPPc+0x1d0>)
  287466:	18eb      	adds	r3, r5, r3
  287468:	9302      	str	r3, [sp, #8]
  28746a:	4b66      	ldr	r3, [pc, #408]	(287604 <_Z6NewAppiPPc+0x1d4>)
  28746c:	18eb      	adds	r3, r5, r3
  28746e:	9303      	str	r3, [sp, #12]
  287470:	e002      	b.n	287478 <_Z6NewAppiPPc+0x48>
  287472:	3401      	adds	r4, #1
  287474:	42a7      	cmp	r7, r4
  287476:	dd15      	ble.n	2874a4 <_Z6NewAppiPPc+0x74>
  287478:	00a3      	lsls	r3, r4, #2
  28747a:	599b      	ldr	r3, [r3, r6]
  28747c:	46a0      	mov	r8, r4
  28747e:	2200      	movs	r2, #0
  287480:	569a      	ldrsb	r2, [r3, r2]
  287482:	2a2d      	cmp	r2, #45
  287484:	d1f5      	bne.n	287472 <_Z6NewAppiPPc+0x42>
  287486:	3301      	adds	r3, #1
  287488:	1c18      	adds	r0, r3, #0
  28748a:	4649      	mov	r1, r9
  28748c:	469a      	mov	sl, r3
  28748e:	f7f7 eba2 	blx	27ebd4 <_stack+0x1febd4>
  287492:	2800      	cmp	r0, #0
  287494:	d11f      	bne.n	2874d6 <_Z6NewAppiPPc+0xa6>
  287496:	4b5c      	ldr	r3, [pc, #368]	(287608 <_Z6NewAppiPPc+0x1d8>)
  287498:	2201      	movs	r2, #1
  28749a:	3401      	adds	r4, #1
  28749c:	58eb      	ldr	r3, [r5, r3]
  28749e:	701a      	strb	r2, [r3, #0]
  2874a0:	42a7      	cmp	r7, r4
  2874a2:	dce9      	bgt.n	287478 <_Z6NewAppiPPc+0x48>
  2874a4:	9b00      	ldr	r3, [sp, #0]
  2874a6:	2b00      	cmp	r3, #0
  2874a8:	d103      	bne.n	2874b2 <_Z6NewAppiPPc+0x82>
  2874aa:	4b58      	ldr	r3, [pc, #352]	(28760c <_Z6NewAppiPPc+0x1dc>)
  2874ac:	2200      	movs	r2, #0
  2874ae:	58eb      	ldr	r3, [r5, r3]
  2874b0:	701a      	strb	r2, [r3, #0]
  2874b2:	4957      	ldr	r1, [pc, #348]	(287610 <_Z6NewAppiPPc+0x1e0>)
  2874b4:	4a57      	ldr	r2, [pc, #348]	(287614 <_Z6NewAppiPPc+0x1e4>)
  2874b6:	2301      	movs	r3, #1
  2874b8:	1869      	adds	r1, r5, r1
  2874ba:	4857      	ldr	r0, [pc, #348]	(287618 <_Z6NewAppiPPc+0x1e8>)
  2874bc:	f7fa f830 	bl	281520 <_Z11CustomAllocjPKcii>
  2874c0:	1c04      	adds	r4, r0, #0
  2874c2:	f7fe fa97 	bl	2859f4 <_ZN11ApplicationC1Ev>
  2874c6:	b005      	add	sp, #20
  2874c8:	1c20      	adds	r0, r4, #0
  2874ca:	bc3c      	pop	{r2, r3, r4, r5}
  2874cc:	4690      	mov	r8, r2
  2874ce:	4699      	mov	r9, r3
  2874d0:	46a2      	mov	sl, r4
  2874d2:	46ab      	mov	fp, r5
  2874d4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2874d6:	4650      	mov	r0, sl
  2874d8:	9901      	ldr	r1, [sp, #4]
  2874da:	f7f7 eb7c 	blx	27ebd4 <_stack+0x1febd4>
  2874de:	2800      	cmp	r0, #0
  2874e0:	d105      	bne.n	2874ee <_Z6NewAppiPPc+0xbe>
  2874e2:	4b4a      	ldr	r3, [pc, #296]	(28760c <_Z6NewAppiPPc+0x1dc>)
  2874e4:	2201      	movs	r2, #1
  2874e6:	9200      	str	r2, [sp, #0]
  2874e8:	58eb      	ldr	r3, [r5, r3]
  2874ea:	701a      	strb	r2, [r3, #0]
  2874ec:	e7c1      	b.n	287472 <_Z6NewAppiPPc+0x42>
  2874ee:	4650      	mov	r0, sl
  2874f0:	9902      	ldr	r1, [sp, #8]
  2874f2:	f7f7 eb70 	blx	27ebd4 <_stack+0x1febd4>
  2874f6:	2800      	cmp	r0, #0
  2874f8:	d10d      	bne.n	287516 <_Z6NewAppiPPc+0xe6>
  2874fa:	4b48      	ldr	r3, [pc, #288]	(28761c <_Z6NewAppiPPc+0x1ec>)
  2874fc:	2201      	movs	r2, #1
  2874fe:	3401      	adds	r4, #1
  287500:	58eb      	ldr	r3, [r5, r3]
  287502:	701a      	strb	r2, [r3, #0]
  287504:	465a      	mov	r2, fp
  287506:	58ab      	ldr	r3, [r5, r2]
  287508:	7018      	strb	r0, [r3, #0]
  28750a:	4b45      	ldr	r3, [pc, #276]	(287620 <_Z6NewAppiPPc+0x1f0>)
  28750c:	00a2      	lsls	r2, r4, #2
  28750e:	5992      	ldr	r2, [r2, r6]
  287510:	58eb      	ldr	r3, [r5, r3]
  287512:	601a      	str	r2, [r3, #0]
  287514:	e7ad      	b.n	287472 <_Z6NewAppiPPc+0x42>
  287516:	4650      	mov	r0, sl
  287518:	9903      	ldr	r1, [sp, #12]
  28751a:	f7f7 eb5c 	blx	27ebd4 <_stack+0x1febd4>
  28751e:	2800      	cmp	r0, #0
  287520:	d113      	bne.n	28754a <_Z6NewAppiPPc+0x11a>
  287522:	465a      	mov	r2, fp
  287524:	58ab      	ldr	r3, [r5, r2]
  287526:	2201      	movs	r2, #1
  287528:	3401      	adds	r4, #1
  28752a:	701a      	strb	r2, [r3, #0]
  28752c:	4b3b      	ldr	r3, [pc, #236]	(28761c <_Z6NewAppiPPc+0x1ec>)
  28752e:	58eb      	ldr	r3, [r5, r3]
  287530:	7018      	strb	r0, [r3, #0]
  287532:	42a7      	cmp	r7, r4
  287534:	ddb6      	ble.n	2874a4 <_Z6NewAppiPPc+0x74>
  287536:	4643      	mov	r3, r8
  287538:	3301      	adds	r3, #1
  28753a:	009b      	lsls	r3, r3, #2
  28753c:	599b      	ldr	r3, [r3, r6]
  28753e:	781b      	ldrb	r3, [r3, #0]
  287540:	061b      	lsls	r3, r3, #24
  287542:	161b      	asrs	r3, r3, #24
  287544:	2b2d      	cmp	r3, #45
  287546:	d1e0      	bne.n	28750a <_Z6NewAppiPPc+0xda>
  287548:	e796      	b.n	287478 <_Z6NewAppiPPc+0x48>
  28754a:	4936      	ldr	r1, [pc, #216]	(287624 <_Z6NewAppiPPc+0x1f4>)
  28754c:	4650      	mov	r0, sl
  28754e:	1869      	adds	r1, r5, r1
  287550:	f7f7 eb40 	blx	27ebd4 <_stack+0x1febd4>
  287554:	2800      	cmp	r0, #0
  287556:	d106      	bne.n	287566 <_Z6NewAppiPPc+0x136>
  287558:	4b33      	ldr	r3, [pc, #204]	(287628 <_Z6NewAppiPPc+0x1f8>)
  28755a:	3401      	adds	r4, #1
  28755c:	00a2      	lsls	r2, r4, #2
  28755e:	58eb      	ldr	r3, [r5, r3]
  287560:	5992      	ldr	r2, [r2, r6]
  287562:	601a      	str	r2, [r3, #0]
  287564:	e785      	b.n	287472 <_Z6NewAppiPPc+0x42>
  287566:	4931      	ldr	r1, [pc, #196]	(28762c <_Z6NewAppiPPc+0x1fc>)
  287568:	4650      	mov	r0, sl
  28756a:	1869      	adds	r1, r5, r1
  28756c:	f7f7 eb32 	blx	27ebd4 <_stack+0x1febd4>
  287570:	2800      	cmp	r0, #0
  287572:	d00f      	beq.n	287594 <_Z6NewAppiPPc+0x164>
  287574:	492e      	ldr	r1, [pc, #184]	(287630 <_Z6NewAppiPPc+0x200>)
  287576:	4650      	mov	r0, sl
  287578:	1869      	adds	r1, r5, r1
  28757a:	f7f7 eb2c 	blx	27ebd4 <_stack+0x1febd4>
  28757e:	2800      	cmp	r0, #0
  287580:	d10d      	bne.n	28759e <_Z6NewAppiPPc+0x16e>
  287582:	4b2c      	ldr	r3, [pc, #176]	(287634 <_Z6NewAppiPPc+0x204>)
  287584:	2201      	movs	r2, #1
  287586:	58eb      	ldr	r3, [r5, r3]
  287588:	701a      	strb	r2, [r3, #0]
  28758a:	4b2b      	ldr	r3, [pc, #172]	(287638 <_Z6NewAppiPPc+0x208>)
  28758c:	2202      	movs	r2, #2
  28758e:	58eb      	ldr	r3, [r5, r3]
  287590:	601a      	str	r2, [r3, #0]
  287592:	e76e      	b.n	287472 <_Z6NewAppiPPc+0x42>
  287594:	4b29      	ldr	r3, [pc, #164]	(28763c <_Z6NewAppiPPc+0x20c>)
  287596:	2201      	movs	r2, #1
  287598:	58eb      	ldr	r3, [r5, r3]
  28759a:	701a      	strb	r2, [r3, #0]
  28759c:	e769      	b.n	287472 <_Z6NewAppiPPc+0x42>
  28759e:	4928      	ldr	r1, [pc, #160]	(287640 <_Z6NewAppiPPc+0x210>)
  2875a0:	4650      	mov	r0, sl
  2875a2:	1869      	adds	r1, r5, r1
  2875a4:	f7f7 eb16 	blx	27ebd4 <_stack+0x1febd4>
  2875a8:	2800      	cmp	r0, #0
  2875aa:	d106      	bne.n	2875ba <_Z6NewAppiPPc+0x18a>
  2875ac:	4b21      	ldr	r3, [pc, #132]	(287634 <_Z6NewAppiPPc+0x204>)
  2875ae:	58eb      	ldr	r3, [r5, r3]
  2875b0:	7018      	strb	r0, [r3, #0]
  2875b2:	4b21      	ldr	r3, [pc, #132]	(287638 <_Z6NewAppiPPc+0x208>)
  2875b4:	58eb      	ldr	r3, [r5, r3]
  2875b6:	6018      	str	r0, [r3, #0]
  2875b8:	e75b      	b.n	287472 <_Z6NewAppiPPc+0x42>
  2875ba:	4922      	ldr	r1, [pc, #136]	(287644 <_Z6NewAppiPPc+0x214>)
  2875bc:	4650      	mov	r0, sl
  2875be:	1869      	adds	r1, r5, r1
  2875c0:	f7f7 eb08 	blx	27ebd4 <_stack+0x1febd4>
  2875c4:	2800      	cmp	r0, #0
  2875c6:	d000      	beq.n	2875ca <_Z6NewAppiPPc+0x19a>
  2875c8:	e753      	b.n	287472 <_Z6NewAppiPPc+0x42>
  2875ca:	3401      	adds	r4, #1
  2875cc:	42a7      	cmp	r7, r4
  2875ce:	dc00      	bgt.n	2875d2 <_Z6NewAppiPPc+0x1a2>
  2875d0:	e768      	b.n	2874a4 <_Z6NewAppiPPc+0x74>
  2875d2:	4643      	mov	r3, r8
  2875d4:	3301      	adds	r3, #1
  2875d6:	009b      	lsls	r3, r3, #2
  2875d8:	5998      	ldr	r0, [r3, r6]
  2875da:	2300      	movs	r3, #0
  2875dc:	56c3      	ldrsb	r3, [r0, r3]
  2875de:	2b2d      	cmp	r3, #45
  2875e0:	d100      	bne.n	2875e4 <_Z6NewAppiPPc+0x1b4>
  2875e2:	e749      	b.n	287478 <_Z6NewAppiPPc+0x48>
  2875e4:	f7fc fb3c 	bl	283c60 <_Z8Str2LangPKc>
  2875e8:	4b17      	ldr	r3, [pc, #92]	(287648 <_Z6NewAppiPPc+0x218>)
  2875ea:	58eb      	ldr	r3, [r5, r3]
  2875ec:	6018      	str	r0, [r3, #0]
  2875ee:	e743      	b.n	287478 <_Z6NewAppiPPc+0x48>
  2875f0:	003ec742 	.word	0x003ec742
  2875f4:	00002684 	.word	0x00002684
  2875f8:	fff43c00 	.word	0xfff43c00
  2875fc:	fff43c14 	.word	0xfff43c14
  287600:	fff43c20 	.word	0xfff43c20
  287604:	fff43c2c 	.word	0xfff43c2c
  287608:	00002980 	.word	0x00002980
  28760c:	00002d3c 	.word	0x00002d3c
  287610:	fff43c5c 	.word	0xfff43c5c
  287614:	00000d64 	.word	0x00000d64
  287618:	00017a10 	.word	0x00017a10
  28761c:	00002518 	.word	0x00002518
  287620:	00000c8c 	.word	0x00000c8c
  287624:	fff43c38 	.word	0xfff43c38
  287628:	00001b84 	.word	0x00001b84
  28762c:	fff43c44 	.word	0xfff43c44
  287630:	fff43c4c 	.word	0xfff43c4c
  287634:	000028a8 	.word	0x000028a8
  287638:	00000708 	.word	0x00000708
  28763c:	000022c0 	.word	0x000022c0
  287640:	fff4af34 	.word	0xfff4af34
  287644:	fff43c54 	.word	0xfff43c54
  287648:	000021dc 	.word	0x000021dc
