/* _ZN11MenuManager11swapTextureEb
 * MenuManager::swapTexture(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55112
 * Address: 0x003564cd  Size: 0x178
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55112
 * Status: analysis listing
 */

003564cc <_ZN11MenuManager11swapTextureEb>:
  3564cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3564ce:	465f      	mov	r7, fp
  3564d0:	4656      	mov	r6, sl
  3564d2:	464d      	mov	r5, r9
  3564d4:	4644      	mov	r4, r8
  3564d6:	b4f0      	push	{r4, r5, r6, r7}
  3564d8:	4d54      	ldr	r5, [pc, #336]	(35662c <_ZN11MenuManager11swapTextureEb+0x160>)
  3564da:	b085      	sub	sp, #20
  3564dc:	4680      	mov	r8, r0
  3564de:	447d      	add	r5, pc
  3564e0:	2900      	cmp	r1, #0
  3564e2:	d04a      	beq.n	35657a <_ZN11MenuManager11swapTextureEb+0xae>
  3564e4:	f72b ff90 	bl	282408 <_ZN11Application11GetInstanceEv>
  3564e8:	4b51      	ldr	r3, [pc, #324]	(356630 <_ZN11MenuManager11swapTextureEb+0x164>)
  3564ea:	58c3      	ldr	r3, [r0, r3]
  3564ec:	a803      	add	r0, sp, #12
  3564ee:	691a      	ldr	r2, [r3, #16]
  3564f0:	23e0      	movs	r3, #224
  3564f2:	58d1      	ldr	r1, [r2, r3]
  3564f4:	4a4f      	ldr	r2, [pc, #316]	(356634 <_ZN11MenuManager11swapTextureEb+0x168>)
  3564f6:	2300      	movs	r3, #0
  3564f8:	18aa      	adds	r2, r5, r2
  3564fa:	f0f2 fb6f 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3564fe:	9903      	ldr	r1, [sp, #12]
  356500:	4689      	mov	r9, r1
  356502:	2900      	cmp	r1, #0
  356504:	d027      	beq.n	356556 <_ZN11MenuManager11swapTextureEb+0x8a>
  356506:	4e4c      	ldr	r6, [pc, #304]	(356638 <_ZN11MenuManager11swapTextureEb+0x16c>)
  356508:	19ae      	adds	r6, r5, r6
  35650a:	6833      	ldr	r3, [r6, #0]
  35650c:	2b00      	cmp	r3, #0
  35650e:	dd22      	ble.n	356556 <_ZN11MenuManager11swapTextureEb+0x8a>
  356510:	4a4a      	ldr	r2, [pc, #296]	(35663c <_ZN11MenuManager11swapTextureEb+0x170>)
  356512:	2700      	movs	r7, #0
  356514:	23b4      	movs	r3, #180
  356516:	4693      	mov	fp, r2
  356518:	445d      	add	r5, fp
  35651a:	469a      	mov	sl, r3
  35651c:	46bb      	mov	fp, r7
  35651e:	6873      	ldr	r3, [r6, #4]
  356520:	4641      	mov	r1, r8
  356522:	00bc      	lsls	r4, r7, #2
  356524:	4451      	add	r1, sl
  356526:	6808      	ldr	r0, [r1, #0]
  356528:	464a      	mov	r2, r9
  35652a:	5919      	ldr	r1, [r3, r4]
  35652c:	f05c ff82 	bl	3b3434 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE>
  356530:	6e6b      	ldr	r3, [r5, #100]
  356532:	591b      	ldr	r3, [r3, r4]
  356534:	2b00      	cmp	r3, #0
  356536:	d008      	beq.n	35654a <_ZN11MenuManager11swapTextureEb+0x7e>
  356538:	f72b ff7a 	bl	282430 <_Z17GetTextureManagerv>
  35653c:	6e6b      	ldr	r3, [r5, #100]
  35653e:	5919      	ldr	r1, [r3, r4]
  356540:	f764 fb9a 	bl	2bac78 <_ZN6glitch5video15CTextureManager13removeTextureEPNS0_8ITextureE>
  356544:	6e6b      	ldr	r3, [r5, #100]
  356546:	465a      	mov	r2, fp
  356548:	511a      	str	r2, [r3, r4]
  35654a:	6833      	ldr	r3, [r6, #0]
  35654c:	3701      	adds	r7, #1
  35654e:	42bb      	cmp	r3, r7
  356550:	dce5      	bgt.n	35651e <_ZN11MenuManager11swapTextureEb+0x52>
  356552:	9b03      	ldr	r3, [sp, #12]
  356554:	4699      	mov	r9, r3
  356556:	23fe      	movs	r3, #254
  356558:	005b      	lsls	r3, r3, #1
  35655a:	2200      	movs	r2, #0
  35655c:	4644      	mov	r4, r8
  35655e:	4649      	mov	r1, r9
  356560:	50e2      	str	r2, [r4, r3]
  356562:	2900      	cmp	r1, #0
  356564:	d002      	beq.n	35656c <_ZN11MenuManager11swapTextureEb+0xa0>
  356566:	4648      	mov	r0, r9
  356568:	f72b fdc0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  35656c:	b005      	add	sp, #20
  35656e:	bc3c      	pop	{r2, r3, r4, r5}
  356570:	4690      	mov	r8, r2
  356572:	4699      	mov	r9, r3
  356574:	46a2      	mov	sl, r4
  356576:	46ab      	mov	fp, r5
  356578:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35657a:	f72b ff45 	bl	282408 <_ZN11Application11GetInstanceEv>
  35657e:	4b2c      	ldr	r3, [pc, #176]	(356630 <_ZN11MenuManager11swapTextureEb+0x164>)
  356580:	4e2d      	ldr	r6, [pc, #180]	(356638 <_ZN11MenuManager11swapTextureEb+0x16c>)
  356582:	4644      	mov	r4, r8
  356584:	58c3      	ldr	r3, [r0, r3]
  356586:	19a8      	adds	r0, r5, r6
  356588:	691a      	ldr	r2, [r3, #16]
  35658a:	23e0      	movs	r3, #224
  35658c:	58d1      	ldr	r1, [r2, r3]
  35658e:	23fe      	movs	r3, #254
  356590:	005b      	lsls	r3, r3, #1
  356592:	58e2      	ldr	r2, [r4, r3]
  356594:	6843      	ldr	r3, [r0, #4]
  356596:	a802      	add	r0, sp, #8
  356598:	3a01      	subs	r2, #1
  35659a:	0092      	lsls	r2, r2, #2
  35659c:	58d2      	ldr	r2, [r2, r3]
  35659e:	2300      	movs	r3, #0
  3565a0:	f0f2 fb1c 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3565a4:	9f02      	ldr	r7, [sp, #8]
  3565a6:	2f00      	cmp	r7, #0
  3565a8:	d002      	beq.n	3565b0 <_ZN11MenuManager11swapTextureEb+0xe4>
  3565aa:	1c38      	adds	r0, r7, #0
  3565ac:	f72b fd9e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3565b0:	24fe      	movs	r4, #254
  3565b2:	4641      	mov	r1, r8
  3565b4:	0064      	lsls	r4, r4, #1
  3565b6:	590a      	ldr	r2, [r1, r4]
  3565b8:	23b4      	movs	r3, #180
  3565ba:	19ae      	adds	r6, r5, r6
  3565bc:	58c8      	ldr	r0, [r1, r3]
  3565be:	6873      	ldr	r3, [r6, #4]
  3565c0:	3a01      	subs	r2, #1
  3565c2:	0092      	lsls	r2, r2, #2
  3565c4:	58d1      	ldr	r1, [r2, r3]
  3565c6:	1c3a      	adds	r2, r7, #0
  3565c8:	f05c ff34 	bl	3b3434 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE>
  3565cc:	4a1b      	ldr	r2, [pc, #108]	(35663c <_ZN11MenuManager11swapTextureEb+0x170>)
  3565ce:	4641      	mov	r1, r8
  3565d0:	18ab      	adds	r3, r5, r2
  3565d2:	4693      	mov	fp, r2
  3565d4:	590a      	ldr	r2, [r1, r4]
  3565d6:	6e5b      	ldr	r3, [r3, #100]
  3565d8:	3a01      	subs	r2, #1
  3565da:	0092      	lsls	r2, r2, #2
  3565dc:	50d7      	str	r7, [r2, r3]
  3565de:	590b      	ldr	r3, [r1, r4]
  3565e0:	2b02      	cmp	r3, #2
  3565e2:	d1c3      	bne.n	35656c <_ZN11MenuManager11swapTextureEb+0xa0>
  3565e4:	2380      	movs	r3, #128
  3565e6:	009b      	lsls	r3, r3, #2
  3565e8:	58cb      	ldr	r3, [r1, r3]
  3565ea:	2b03      	cmp	r3, #3
  3565ec:	ddbe      	ble.n	35656c <_ZN11MenuManager11swapTextureEb+0xa0>
  3565ee:	f72b ff0b 	bl	282408 <_ZN11Application11GetInstanceEv>
  3565f2:	4b0f      	ldr	r3, [pc, #60]	(356630 <_ZN11MenuManager11swapTextureEb+0x164>)
  3565f4:	4e12      	ldr	r6, [pc, #72]	(356640 <_ZN11MenuManager11swapTextureEb+0x174>)
  3565f6:	58c3      	ldr	r3, [r0, r3]
  3565f8:	a801      	add	r0, sp, #4
  3565fa:	691a      	ldr	r2, [r3, #16]
  3565fc:	23e0      	movs	r3, #224
  3565fe:	58d1      	ldr	r1, [r2, r3]
  356600:	19aa      	adds	r2, r5, r6
  356602:	2300      	movs	r3, #0
  356604:	f0f2 faea 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  356608:	9c01      	ldr	r4, [sp, #4]
  35660a:	2c00      	cmp	r4, #0
  35660c:	d002      	beq.n	356614 <_ZN11MenuManager11swapTextureEb+0x148>
  35660e:	1c20      	adds	r0, r4, #0
  356610:	f72b fd6c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  356614:	23b4      	movs	r3, #180
  356616:	4642      	mov	r2, r8
  356618:	58d0      	ldr	r0, [r2, r3]
  35661a:	19a9      	adds	r1, r5, r6
  35661c:	1c22      	adds	r2, r4, #0
  35661e:	445d      	add	r5, fp
  356620:	f05c ff08 	bl	3b3434 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE>
  356624:	6e6b      	ldr	r3, [r5, #100]
  356626:	601c      	str	r4, [r3, #0]
  356628:	e7a0      	b.n	35656c <_ZN11MenuManager11swapTextureEb+0xa0>
  35662a:	46c0      	nop			(mov r8, r8)
  35662c:	0031d6a6 	.word	0x0031d6a6
  356630:	000179bc 	.word	0x000179bc
  356634:	fff4f770 	.word	0xfff4f770
  356638:	004343b4 	.word	0x004343b4
  35663c:	00434db4 	.word	0x00434db4
  356640:	fff4f77c 	.word	0xfff4f77c
