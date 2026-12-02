/* _ZN11MenuManager13updateMarkersEi
 * MenuManager::updateMarkers(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62960
 * Address: 0x00358561  Size: 0x188
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager_Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62960
 * Status: analysis listing
 */

00358560 <_ZN11MenuManager13updateMarkersEi>:
  358560:	b5f0      	push	{r4, r5, r6, r7, lr}
  358562:	465f      	mov	r7, fp
  358564:	4656      	mov	r6, sl
  358566:	464d      	mov	r5, r9
  358568:	4644      	mov	r4, r8
  35856a:	b4f0      	push	{r4, r5, r6, r7}
  35856c:	4c5b      	ldr	r4, [pc, #364]	(3586dc <_ZN11MenuManager13updateMarkersEi+0x17c>)
  35856e:	4b5c      	ldr	r3, [pc, #368]	(3586e0 <_ZN11MenuManager13updateMarkersEi+0x180>)
  358570:	b089      	sub	sp, #36
  358572:	447c      	add	r4, pc
  358574:	58e3      	ldr	r3, [r4, r3]
  358576:	af05      	add	r7, sp, #20
  358578:	1c06      	adds	r6, r0, #0
  35857a:	681d      	ldr	r5, [r3, #0]
  35857c:	1c38      	adds	r0, r7, #0
  35857e:	4688      	mov	r8, r1
  358580:	686b      	ldr	r3, [r5, #4]
  358582:	1d29      	adds	r1, r5, #4
  358584:	6ddb      	ldr	r3, [r3, #92]
  358586:	4798      	blx	r3
  358588:	682b      	ldr	r3, [r5, #0]
  35858a:	1c28      	adds	r0, r5, #0
  35858c:	6c5b      	ldr	r3, [r3, #68]
  35858e:	4798      	blx	r3
  358590:	1e01      	subs	r1, r0, #0
  358592:	d00a      	beq.n	3585aa <_ZN11MenuManager13updateMarkersEi+0x4a>
  358594:	680b      	ldr	r3, [r1, #0]
  358596:	ad02      	add	r5, sp, #8
  358598:	1c28      	adds	r0, r5, #0
  35859a:	6ddb      	ldr	r3, [r3, #92]
  35859c:	4798      	blx	r3
  35859e:	9b02      	ldr	r3, [sp, #8]
  3585a0:	9305      	str	r3, [sp, #20]
  3585a2:	686b      	ldr	r3, [r5, #4]
  3585a4:	607b      	str	r3, [r7, #4]
  3585a6:	68ab      	ldr	r3, [r5, #8]
  3585a8:	60bb      	str	r3, [r7, #8]
  3585aa:	f762 fd41 	bl	2bb030 <_ZN3Map11getInstanceEv>
  3585ae:	6b02      	ldr	r2, [r0, #48]
  3585b0:	6b43      	ldr	r3, [r0, #52]
  3585b2:	6ac5      	ldr	r5, [r0, #44]
  3585b4:	6b80      	ldr	r0, [r0, #56]
  3585b6:	469a      	mov	sl, r3
  3585b8:	1c29      	adds	r1, r5, #0
  3585ba:	9000      	str	r0, [sp, #0]
  3585bc:	9805      	ldr	r0, [sp, #20]
  3585be:	4693      	mov	fp, r2
  3585c0:	f726 e970 	blx	27e8a4 <_stack+0x1fe8a4>
  3585c4:	1c29      	adds	r1, r5, #0
  3585c6:	4681      	mov	r9, r0
  3585c8:	4650      	mov	r0, sl
  3585ca:	f726 e96c 	blx	27e8a4 <_stack+0x1fe8a4>
  3585ce:	1c01      	adds	r1, r0, #0
  3585d0:	4648      	mov	r0, r9
  3585d2:	f726 ed70 	blx	27f0b4 <_stack+0x1ff0b4>
  3585d6:	687f      	ldr	r7, [r7, #4]
  3585d8:	4682      	mov	sl, r0
  3585da:	9701      	str	r7, [sp, #4]
  3585dc:	f762 fd28 	bl	2bb030 <_ZN3Map11getInstanceEv>
  3585e0:	6805      	ldr	r5, [r0, #0]
  3585e2:	1c03      	adds	r3, r0, #0
  3585e4:	20fe      	movs	r0, #254
  3585e6:	6aaa      	ldr	r2, [r5, #40]
  3585e8:	6899      	ldr	r1, [r3, #8]
  3585ea:	0580      	lsls	r0, r0, #22
  3585ec:	4691      	mov	r9, r2
  3585ee:	f726 ed62 	blx	27f0b4 <_stack+0x1ff0b4>
  3585f2:	1c07      	adds	r7, r0, #0
  3585f4:	6a68      	ldr	r0, [r5, #36]
  3585f6:	f726 ebcc 	blx	27ed90 <_stack+0x1fed90>
  3585fa:	1c39      	adds	r1, r7, #0
  3585fc:	f726 edc6 	blx	27f18c <_stack+0x1ff18c>
  358600:	f726 e9c8 	blx	27e994 <_stack+0x1fe994>
  358604:	f726 ebc4 	blx	27ed90 <_stack+0x1fed90>
  358608:	4651      	mov	r1, sl
  35860a:	f726 edc0 	blx	27f18c <_stack+0x1ff18c>
  35860e:	f726 e9c2 	blx	27e994 <_stack+0x1fe994>
  358612:	68f3      	ldr	r3, [r6, #12]
  358614:	1c05      	adds	r5, r0, #0
  358616:	469a      	mov	sl, r3
  358618:	4550      	cmp	r0, sl
  35861a:	db26      	blt.n	35866a <_ZN11MenuManager13updateMarkersEi+0x10a>
  35861c:	4648      	mov	r0, r9
  35861e:	f726 ebb8 	blx	27ed90 <_stack+0x1fed90>
  358622:	1c01      	adds	r1, r0, #0
  358624:	1c38      	adds	r0, r7, #0
  358626:	f726 edb2 	blx	27f18c <_stack+0x1ff18c>
  35862a:	f726 e9b4 	blx	27e994 <_stack+0x1fe994>
  35862e:	f726 ebb0 	blx	27ed90 <_stack+0x1fed90>
  358632:	9a01      	ldr	r2, [sp, #4]
  358634:	2380      	movs	r3, #128
  358636:	061b      	lsls	r3, r3, #24
  358638:	4681      	mov	r9, r0
  35863a:	4659      	mov	r1, fp
  35863c:	18d0      	adds	r0, r2, r3
  35863e:	f726 e932 	blx	27e8a4 <_stack+0x1fe8a4>
  358642:	4659      	mov	r1, fp
  358644:	1c07      	adds	r7, r0, #0
  358646:	9800      	ldr	r0, [sp, #0]
  358648:	f726 e92c 	blx	27e8a4 <_stack+0x1fe8a4>
  35864c:	1c01      	adds	r1, r0, #0
  35864e:	1c38      	adds	r0, r7, #0
  358650:	f726 ed30 	blx	27f0b4 <_stack+0x1ff0b4>
  358654:	1c01      	adds	r1, r0, #0
  358656:	4648      	mov	r0, r9
  358658:	f726 ed98 	blx	27f18c <_stack+0x1ff18c>
  35865c:	f726 e99a 	blx	27e994 <_stack+0x1fe994>
  358660:	6932      	ldr	r2, [r6, #16]
  358662:	1c07      	adds	r7, r0, #0
  358664:	4691      	mov	r9, r2
  358666:	4548      	cmp	r0, r9
  358668:	da23      	bge.n	3586b2 <_ZN11MenuManager13updateMarkersEi+0x152>
  35866a:	f763 fa11 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  35866e:	2300      	movs	r3, #0
  358670:	7403      	strb	r3, [r0, #16]
  358672:	4b1c      	ldr	r3, [pc, #112]	(3586e4 <_ZN11MenuManager13updateMarkersEi+0x184>)
  358674:	58e3      	ldr	r3, [r4, r3]
  358676:	681a      	ldr	r2, [r3, #0]
  358678:	239c      	movs	r3, #156
  35867a:	58d5      	ldr	r5, [r2, r3]
  35867c:	6dec      	ldr	r4, [r5, #92]
  35867e:	355c      	adds	r5, #92
  358680:	42a5      	cmp	r5, r4
  358682:	d005      	beq.n	358690 <_ZN11MenuManager13updateMarkersEi+0x130>
  358684:	7c23      	ldrb	r3, [r4, #16]
  358686:	2b00      	cmp	r3, #0
  358688:	d109      	bne.n	35869e <_ZN11MenuManager13updateMarkersEi+0x13e>
  35868a:	6824      	ldr	r4, [r4, #0]
  35868c:	42a5      	cmp	r5, r4
  35868e:	d1f9      	bne.n	358684 <_ZN11MenuManager13updateMarkersEi+0x124>
  358690:	b009      	add	sp, #36
  358692:	bc3c      	pop	{r2, r3, r4, r5}
  358694:	4690      	mov	r8, r2
  358696:	4699      	mov	r9, r3
  358698:	46a2      	mov	sl, r4
  35869a:	46ab      	mov	fp, r5
  35869c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35869e:	4640      	mov	r0, r8
  3586a0:	f726 eb76 	blx	27ed90 <_stack+0x1fed90>
  3586a4:	68e6      	ldr	r6, [r4, #12]
  3586a6:	1c01      	adds	r1, r0, #0
  3586a8:	1c30      	adds	r0, r6, #0
  3586aa:	f00a fdf7 	bl	36329c <_ZN10AnimObject11UpdateFrameEf>
  3586ae:	6824      	ldr	r4, [r4, #0]
  3586b0:	e7ec      	b.n	35868c <_ZN11MenuManager13updateMarkersEi+0x12c>
  3586b2:	6973      	ldr	r3, [r6, #20]
  3586b4:	429d      	cmp	r5, r3
  3586b6:	dcd8      	bgt.n	35866a <_ZN11MenuManager13updateMarkersEi+0x10a>
  3586b8:	69b3      	ldr	r3, [r6, #24]
  3586ba:	4298      	cmp	r0, r3
  3586bc:	dcd5      	bgt.n	35866a <_ZN11MenuManager13updateMarkersEi+0x10a>
  3586be:	69f3      	ldr	r3, [r6, #28]
  3586c0:	4652      	mov	r2, sl
  3586c2:	1a9b      	subs	r3, r3, r2
  3586c4:	195d      	adds	r5, r3, r5
  3586c6:	f763 f9e3 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  3586ca:	464b      	mov	r3, r9
  3586cc:	1aff      	subs	r7, r7, r3
  3586ce:	6145      	str	r5, [r0, #20]
  3586d0:	6187      	str	r7, [r0, #24]
  3586d2:	f763 f9dd 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  3586d6:	2301      	movs	r3, #1
  3586d8:	7403      	strb	r3, [r0, #16]
  3586da:	e7ca      	b.n	358672 <_ZN11MenuManager13updateMarkersEi+0x112>
  3586dc:	0031b612 	.word	0x0031b612
  3586e0:	00002844 	.word	0x00002844
  3586e4:	000034a4 	.word	0x000034a4
