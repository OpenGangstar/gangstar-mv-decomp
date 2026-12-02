/* _ZN7Mission4loadEPKc
 * Mission::load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60845
 * Address: 0x002e562d  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60845
 * Status: analysis listing
 */

002e562c <_ZN7Mission4loadEPKc>:
  2e562c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e562e:	465f      	mov	r7, fp
  2e5630:	4656      	mov	r6, sl
  2e5632:	464d      	mov	r5, r9
  2e5634:	4644      	mov	r4, r8
  2e5636:	b4f0      	push	{r4, r5, r6, r7}
  2e5638:	4a35      	ldr	r2, [pc, #212]	(2e5710 <_ZN7Mission4loadEPKc+0xe4>)
  2e563a:	4c36      	ldr	r4, [pc, #216]	(2e5714 <_ZN7Mission4loadEPKc+0xe8>)
  2e563c:	4b36      	ldr	r3, [pc, #216]	(2e5718 <_ZN7Mission4loadEPKc+0xec>)
  2e563e:	4692      	mov	sl, r2
  2e5640:	44fa      	add	sl, pc
  2e5642:	44a5      	add	sp, r4
  2e5644:	1c06      	adds	r6, r0, #0
  2e5646:	4650      	mov	r0, sl
  2e5648:	9301      	str	r3, [sp, #4]
  2e564a:	58c3      	ldr	r3, [r0, r3]
  2e564c:	4a33      	ldr	r2, [pc, #204]	(2e571c <_ZN7Mission4loadEPKc+0xf0>)
  2e564e:	681b      	ldr	r3, [r3, #0]
  2e5650:	446a      	add	r2, sp
  2e5652:	6013      	str	r3, [r2, #0]
  2e5654:	ab07      	add	r3, sp, #28
  2e5656:	1c18      	adds	r0, r3, #0
  2e5658:	2201      	movs	r2, #1
  2e565a:	469b      	mov	fp, r3
  2e565c:	f084 fc4a 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  2e5660:	a803      	add	r0, sp, #12
  2e5662:	4680      	mov	r8, r0
  2e5664:	4659      	mov	r1, fp
  2e5666:	2200      	movs	r2, #0
  2e5668:	f084 f970 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2e566c:	4640      	mov	r0, r8
  2e566e:	f083 fff9 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2e5672:	6570      	str	r0, [r6, #84]
  2e5674:	2800      	cmp	r0, #0
  2e5676:	dd2f      	ble.n	2e56d8 <_ZN7Mission4loadEPKc+0xac>
  2e5678:	4c29      	ldr	r4, [pc, #164]	(2e5720 <_ZN7Mission4loadEPKc+0xf4>)
  2e567a:	2302      	movs	r3, #2
  2e567c:	226a      	movs	r2, #106
  2e567e:	4454      	add	r4, sl
  2e5680:	1c21      	adds	r1, r4, #0
  2e5682:	0080      	lsls	r0, r0, #2
  2e5684:	f79b ff4c 	bl	281520 <_Z11CustomAllocjPKcii>
  2e5688:	6d72      	ldr	r2, [r6, #84]
  2e568a:	6530      	str	r0, [r6, #80]
  2e568c:	2100      	movs	r1, #0
  2e568e:	0092      	lsls	r2, r2, #2
  2e5690:	f799 e962 	blx	27e958 <_stack+0x1fe958>
  2e5694:	6d73      	ldr	r3, [r6, #84]
  2e5696:	2b00      	cmp	r3, #0
  2e5698:	dd1e      	ble.n	2e56d8 <_ZN7Mission4loadEPKc+0xac>
  2e569a:	2700      	movs	r7, #0
  2e569c:	46a1      	mov	r9, r4
  2e569e:	2500      	movs	r5, #0
  2e56a0:	226e      	movs	r2, #110
  2e56a2:	2301      	movs	r3, #1
  2e56a4:	4649      	mov	r1, r9
  2e56a6:	202c      	movs	r0, #44
  2e56a8:	f79b ff3a 	bl	281520 <_Z11CustomAllocjPKcii>
  2e56ac:	4641      	mov	r1, r8
  2e56ae:	6005      	str	r5, [r0, #0]
  2e56b0:	6045      	str	r5, [r0, #4]
  2e56b2:	6085      	str	r5, [r0, #8]
  2e56b4:	60c5      	str	r5, [r0, #12]
  2e56b6:	6105      	str	r5, [r0, #16]
  2e56b8:	6145      	str	r5, [r0, #20]
  2e56ba:	6185      	str	r5, [r0, #24]
  2e56bc:	61c5      	str	r5, [r0, #28]
  2e56be:	6205      	str	r5, [r0, #32]
  2e56c0:	6245      	str	r5, [r0, #36]
  2e56c2:	6285      	str	r5, [r0, #40]
  2e56c4:	1c04      	adds	r4, r0, #0
  2e56c6:	f7ff ff81 	bl	2e55cc <_ZN7Structs7Mission4ReadER10DataStream>
  2e56ca:	6d33      	ldr	r3, [r6, #80]
  2e56cc:	00ba      	lsls	r2, r7, #2
  2e56ce:	3701      	adds	r7, #1
  2e56d0:	50d4      	str	r4, [r2, r3]
  2e56d2:	6d73      	ldr	r3, [r6, #84]
  2e56d4:	42bb      	cmp	r3, r7
  2e56d6:	dce3      	bgt.n	2e56a0 <_ZN7Mission4loadEPKc+0x74>
  2e56d8:	4b12      	ldr	r3, [pc, #72]	(2e5724 <_ZN7Mission4loadEPKc+0xf8>)
  2e56da:	4651      	mov	r1, sl
  2e56dc:	4658      	mov	r0, fp
  2e56de:	58cb      	ldr	r3, [r1, r3]
  2e56e0:	3308      	adds	r3, #8
  2e56e2:	9303      	str	r3, [sp, #12]
  2e56e4:	f084 fc6c 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2e56e8:	9801      	ldr	r0, [sp, #4]
  2e56ea:	4652      	mov	r2, sl
  2e56ec:	490b      	ldr	r1, [pc, #44]	(2e571c <_ZN7Mission4loadEPKc+0xf0>)
  2e56ee:	5813      	ldr	r3, [r2, r0]
  2e56f0:	4469      	add	r1, sp
  2e56f2:	680a      	ldr	r2, [r1, #0]
  2e56f4:	681b      	ldr	r3, [r3, #0]
  2e56f6:	429a      	cmp	r2, r3
  2e56f8:	d107      	bne.n	2e570a <_ZN7Mission4loadEPKc+0xde>
  2e56fa:	4b0b      	ldr	r3, [pc, #44]	(2e5728 <_ZN7Mission4loadEPKc+0xfc>)
  2e56fc:	449d      	add	sp, r3
  2e56fe:	bc3c      	pop	{r2, r3, r4, r5}
  2e5700:	4690      	mov	r8, r2
  2e5702:	4699      	mov	r9, r3
  2e5704:	46a2      	mov	sl, r4
  2e5706:	46ab      	mov	fp, r5
  2e5708:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e570a:	f799 e8a2 	blx	27e850 <_stack+0x1fe850>
  2e570e:	46c0      	nop			(mov r8, r8)
  2e5710:	0038e544 	.word	0x0038e544
  2e5714:	fffffbbc 	.word	0xfffffbbc
  2e5718:	00002ec8 	.word	0x00002ec8
  2e571c:	0000043c 	.word	0x0000043c
  2e5720:	fff48048 	.word	0xfff48048
  2e5724:	00002348 	.word	0x00002348
  2e5728:	00000444 	.word	0x00000444
