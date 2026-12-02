/* _ZN11MenuManager16showChapterIntroEiiiiii
 * MenuManager::showChapterIntro(int, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67239
 * Address: 0x00356645  Size: 0x1a0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67239
 * Status: analysis listing
 */

00356644 <_ZN11MenuManager16showChapterIntroEiiiiii>:
  356644:	b5f0      	push	{r4, r5, r6, r7, lr}
  356646:	465f      	mov	r7, fp
  356648:	4656      	mov	r6, sl
  35664a:	464d      	mov	r5, r9
  35664c:	4644      	mov	r4, r8
  35664e:	b4f0      	push	{r4, r5, r6, r7}
  356650:	4c5f      	ldr	r4, [pc, #380]	(3567d0 <_ZN11MenuManager16showChapterIntroEiiiiii+0x18c>)
  356652:	b0ad      	sub	sp, #180
  356654:	9103      	str	r1, [sp, #12]
  356656:	a906      	add	r1, sp, #24
  356658:	46a0      	mov	r8, r4
  35665a:	9204      	str	r2, [sp, #16]
  35665c:	9305      	str	r3, [sp, #20]
  35665e:	4682      	mov	sl, r0
  356660:	468b      	mov	fp, r1
  356662:	1c0b      	adds	r3, r1, #0
  356664:	af18      	add	r7, sp, #96
  356666:	2200      	movs	r2, #0
  356668:	44f8      	add	r8, pc
  35666a:	2400      	movs	r4, #0
  35666c:	701a      	strb	r2, [r3, #0]
  35666e:	705c      	strb	r4, [r3, #1]
  356670:	330c      	adds	r3, #12
  356672:	429f      	cmp	r7, r3
  356674:	d1f9      	bne.n	35666a <_ZN11MenuManager16showChapterIntroEiiiiii+0x26>
  356676:	2202      	movs	r2, #2
  356678:	ad27      	add	r5, sp, #156
  35667a:	706a      	strb	r2, [r5, #1]
  35667c:	702c      	strb	r4, [r5, #0]
  35667e:	9803      	ldr	r0, [sp, #12]
  356680:	4691      	mov	r9, r2
  356682:	f728 ed66 	blx	27f150 <_stack+0x1ff150>
  356686:	902a      	str	r0, [sp, #168]
  356688:	912b      	str	r1, [sp, #172]
  35668a:	9b2a      	ldr	r3, [sp, #168]
  35668c:	ae2a      	add	r6, sp, #168
  35668e:	1c29      	adds	r1, r5, #0
  356690:	9328      	str	r3, [sp, #160]
  356692:	6873      	ldr	r3, [r6, #4]
  356694:	4658      	mov	r0, fp
  356696:	9329      	str	r3, [sp, #164]
  356698:	f04f f99e 	bl	3a59d8 <_ZN7gameswf8as_valueaSERKS0_>
  35669c:	1c28      	adds	r0, r5, #0
  35669e:	f04e ffa3 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  3566a2:	ad24      	add	r5, sp, #144
  3566a4:	4649      	mov	r1, r9
  3566a6:	702c      	strb	r4, [r5, #0]
  3566a8:	7069      	strb	r1, [r5, #1]
  3566aa:	9804      	ldr	r0, [sp, #16]
  3566ac:	f728 ed50 	blx	27f150 <_stack+0x1ff150>
  3566b0:	902a      	str	r0, [sp, #168]
  3566b2:	912b      	str	r1, [sp, #172]
  3566b4:	9b2a      	ldr	r3, [sp, #168]
  3566b6:	1c29      	adds	r1, r5, #0
  3566b8:	a809      	add	r0, sp, #36
  3566ba:	9325      	str	r3, [sp, #148]
  3566bc:	6873      	ldr	r3, [r6, #4]
  3566be:	9326      	str	r3, [sp, #152]
  3566c0:	f04f f98a 	bl	3a59d8 <_ZN7gameswf8as_valueaSERKS0_>
  3566c4:	1c28      	adds	r0, r5, #0
  3566c6:	f04e ff8f 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  3566ca:	ad21      	add	r5, sp, #132
  3566cc:	464a      	mov	r2, r9
  3566ce:	706a      	strb	r2, [r5, #1]
  3566d0:	702c      	strb	r4, [r5, #0]
  3566d2:	9805      	ldr	r0, [sp, #20]
  3566d4:	f728 ed3c 	blx	27f150 <_stack+0x1ff150>
  3566d8:	902a      	str	r0, [sp, #168]
  3566da:	912b      	str	r1, [sp, #172]
  3566dc:	9b2a      	ldr	r3, [sp, #168]
  3566de:	1c29      	adds	r1, r5, #0
  3566e0:	a80c      	add	r0, sp, #48
  3566e2:	9322      	str	r3, [sp, #136]
  3566e4:	6873      	ldr	r3, [r6, #4]
  3566e6:	9323      	str	r3, [sp, #140]
  3566e8:	f04f f976 	bl	3a59d8 <_ZN7gameswf8as_valueaSERKS0_>
  3566ec:	1c28      	adds	r0, r5, #0
  3566ee:	f04e ff7b 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  3566f2:	f72b fe89 	bl	282408 <_ZN11Application11GetInstanceEv>
  3566f6:	4b37      	ldr	r3, [pc, #220]	(3567d4 <_ZN11MenuManager16showChapterIntroEiiiiii+0x190>)
  3566f8:	9936      	ldr	r1, [sp, #216]
  3566fa:	ad1e      	add	r5, sp, #120
  3566fc:	58c0      	ldr	r0, [r0, r3]
  3566fe:	f010 f937 	bl	366970 <_ZNK13StringManager9getStringEi>
  356702:	1c01      	adds	r1, r0, #0
  356704:	1c28      	adds	r0, r5, #0
  356706:	702c      	strb	r4, [r5, #0]
  356708:	706c      	strb	r4, [r5, #1]
  35670a:	f04f f813 	bl	3a5734 <_ZN7gameswf8as_value10set_stringEPKc>
  35670e:	1c29      	adds	r1, r5, #0
  356710:	a80f      	add	r0, sp, #60
  356712:	f04f f961 	bl	3a59d8 <_ZN7gameswf8as_valueaSERKS0_>
  356716:	1c28      	adds	r0, r5, #0
  356718:	f04e ff66 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  35671c:	f72b fe74 	bl	282408 <_ZN11Application11GetInstanceEv>
  356720:	492c      	ldr	r1, [pc, #176]	(3567d4 <_ZN11MenuManager16showChapterIntroEiiiiii+0x190>)
  356722:	ad1b      	add	r5, sp, #108
  356724:	5840      	ldr	r0, [r0, r1]
  356726:	9937      	ldr	r1, [sp, #220]
  356728:	f010 f922 	bl	366970 <_ZNK13StringManager9getStringEi>
  35672c:	1c01      	adds	r1, r0, #0
  35672e:	1c28      	adds	r0, r5, #0
  356730:	702c      	strb	r4, [r5, #0]
  356732:	706c      	strb	r4, [r5, #1]
  356734:	f04e fffe 	bl	3a5734 <_ZN7gameswf8as_value10set_stringEPKc>
  356738:	1c29      	adds	r1, r5, #0
  35673a:	a812      	add	r0, sp, #72
  35673c:	f04f f94c 	bl	3a59d8 <_ZN7gameswf8as_valueaSERKS0_>
  356740:	1c28      	adds	r0, r5, #0
  356742:	f04e ff51 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  356746:	464a      	mov	r2, r9
  356748:	707a      	strb	r2, [r7, #1]
  35674a:	703c      	strb	r4, [r7, #0]
  35674c:	9838      	ldr	r0, [sp, #224]
  35674e:	f728 ed00 	blx	27f150 <_stack+0x1ff150>
  356752:	902a      	str	r0, [sp, #168]
  356754:	912b      	str	r1, [sp, #172]
  356756:	9b2a      	ldr	r3, [sp, #168]
  356758:	ad15      	add	r5, sp, #84
  35675a:	1c39      	adds	r1, r7, #0
  35675c:	9319      	str	r3, [sp, #100]
  35675e:	6873      	ldr	r3, [r6, #4]
  356760:	1c28      	adds	r0, r5, #0
  356762:	931a      	str	r3, [sp, #104]
  356764:	f04f f938 	bl	3a59d8 <_ZN7gameswf8as_valueaSERKS0_>
  356768:	1c38      	adds	r0, r7, #0
  35676a:	f04e ff3d 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  35676e:	9a03      	ldr	r2, [sp, #12]
  356770:	23fe      	movs	r3, #254
  356772:	4651      	mov	r1, sl
  356774:	005b      	lsls	r3, r3, #1
  356776:	50ca      	str	r2, [r1, r3]
  356778:	9a04      	ldr	r2, [sp, #16]
  35677a:	2380      	movs	r3, #128
  35677c:	009b      	lsls	r3, r3, #2
  35677e:	50ca      	str	r2, [r1, r3]
  356780:	4b15      	ldr	r3, [pc, #84]	(3567d8 <_ZN11MenuManager16showChapterIntroEiiiiii+0x194>)
  356782:	4641      	mov	r1, r8
  356784:	2201      	movs	r2, #1
  356786:	58cb      	ldr	r3, [r1, r3]
  356788:	4650      	mov	r0, sl
  35678a:	2100      	movs	r1, #0
  35678c:	701a      	strb	r2, [r3, #0]
  35678e:	f7ff fe9d 	bl	3564cc <_ZN11MenuManager11swapTextureEb>
  356792:	23b4      	movs	r3, #180
  356794:	4652      	mov	r2, sl
  356796:	58d0      	ldr	r0, [r2, r3]
  356798:	4910      	ldr	r1, [pc, #64]	(3567dc <_ZN11MenuManager16showChapterIntroEiiiiii+0x198>)
  35679a:	4a11      	ldr	r2, [pc, #68]	(3567e0 <_ZN11MenuManager16showChapterIntroEiiiiii+0x19c>)
  35679c:	2306      	movs	r3, #6
  35679e:	4441      	add	r1, r8
  3567a0:	9300      	str	r3, [sp, #0]
  3567a2:	4442      	add	r2, r8
  3567a4:	465b      	mov	r3, fp
  3567a6:	f05e f975 	bl	3b4a94 <_ZN8RenderFX16InvokeASCallbackEPKcS1_PKN7gameswf8as_valueEi>
  3567aa:	2381      	movs	r3, #129
  3567ac:	009b      	lsls	r3, r3, #2
  3567ae:	4651      	mov	r1, sl
  3567b0:	50cc      	str	r4, [r1, r3]
  3567b2:	465c      	mov	r4, fp
  3567b4:	3c0c      	subs	r4, #12
  3567b6:	1c28      	adds	r0, r5, #0
  3567b8:	3d0c      	subs	r5, #12
  3567ba:	f04e ff15 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  3567be:	42a5      	cmp	r5, r4
  3567c0:	d1f9      	bne.n	3567b6 <_ZN11MenuManager16showChapterIntroEiiiiii+0x172>
  3567c2:	b02d      	add	sp, #180
  3567c4:	bc3c      	pop	{r2, r3, r4, r5}
  3567c6:	4690      	mov	r8, r2
  3567c8:	4699      	mov	r9, r3
  3567ca:	46a2      	mov	sl, r4
  3567cc:	46ab      	mov	fp, r5
  3567ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3567d0:	0031d51c 	.word	0x0031d51c
  3567d4:	000179e0 	.word	0x000179e0
  3567d8:	00001f50 	.word	0x00001f50
  3567dc:	fff4f4a8 	.word	0xfff4f4a8
  3567e0:	fff4f790 	.word	0xfff4f790
