/* _ZN7Widgets8Tutorial18UpdateLocalizationEv
 * Widgets::Tutorial::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71539
 * Address: 0x0036287d  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71539
 * Status: analysis listing
 */

0036287c <_ZN7Widgets8Tutorial18UpdateLocalizationEv>:
  36287c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36287e:	465f      	mov	r7, fp
  362880:	4656      	mov	r6, sl
  362882:	464d      	mov	r5, r9
  362884:	4644      	mov	r4, r8
  362886:	b4f0      	push	{r4, r5, r6, r7}
  362888:	4c68      	ldr	r4, [pc, #416]	(362a2c <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1b0>)
  36288a:	4a69      	ldr	r2, [pc, #420]	(362a30 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1b4>)
  36288c:	b0af      	sub	sp, #188
  36288e:	447c      	add	r4, pc
  362890:	58a3      	ldr	r3, [r4, r2]
  362892:	4693      	mov	fp, r2
  362894:	1c05      	adds	r5, r0, #0
  362896:	681b      	ldr	r3, [r3, #0]
  362898:	932d      	str	r3, [sp, #180]
  36289a:	f71f fdb5 	bl	282408 <_ZN11Application11GetInstanceEv>
  36289e:	4b65      	ldr	r3, [pc, #404]	(362a34 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1b8>)
  3628a0:	58c3      	ldr	r3, [r0, r3]
  3628a2:	469a      	mov	sl, r3
  3628a4:	f7f3 fb1a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3628a8:	a907      	add	r1, sp, #28
  3628aa:	aa06      	add	r2, sp, #24
  3628ac:	f7f2 f818 	bl	3548e0 <_ZNK11MenuManager14getTutorialIdsERiS0_>
  3628b0:	686b      	ldr	r3, [r5, #4]
  3628b2:	2244      	movs	r2, #68
  3628b4:	5699      	ldrsb	r1, [r3, r2]
  3628b6:	1c1a      	adds	r2, r3, #0
  3628b8:	3245      	adds	r2, #69
  3628ba:	3101      	adds	r1, #1
  3628bc:	d100      	bne.n	3628c0 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x44>
  3628be:	e0a4      	b.n	362a0a <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x18e>
  3628c0:	4b5d      	ldr	r3, [pc, #372]	(362a38 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1bc>)
  3628c2:	ae08      	add	r6, sp, #32
  3628c4:	1c30      	adds	r0, r6, #0
  3628c6:	18e1      	adds	r1, r4, r3
  3628c8:	4698      	mov	r8, r3
  3628ca:	4b5c      	ldr	r3, [pc, #368]	(362a3c <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1c0>)
  3628cc:	18e3      	adds	r3, r4, r3
  3628ce:	f71c eb08 	blx	27eee0 <_stack+0x1feee0>
  3628d2:	9907      	ldr	r1, [sp, #28]
  3628d4:	4650      	mov	r0, sl
  3628d6:	68af      	ldr	r7, [r5, #8]
  3628d8:	f004 f84a 	bl	366970 <_ZNK13StringManager9getStringEi>
  3628dc:	1c31      	adds	r1, r6, #0
  3628de:	1c02      	adds	r2, r0, #0
  3628e0:	2301      	movs	r3, #1
  3628e2:	1c38      	adds	r0, r7, #0
  3628e4:	f04f f878 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  3628e8:	686b      	ldr	r3, [r5, #4]
  3628ea:	2244      	movs	r2, #68
  3628ec:	5699      	ldrsb	r1, [r3, r2]
  3628ee:	1c1a      	adds	r2, r3, #0
  3628f0:	3245      	adds	r2, #69
  3628f2:	3101      	adds	r1, #1
  3628f4:	d100      	bne.n	3628f8 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x7c>
  3628f6:	e090      	b.n	362a1a <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x19e>
  3628f8:	4643      	mov	r3, r8
  3628fa:	18e1      	adds	r1, r4, r3
  3628fc:	4b50      	ldr	r3, [pc, #320]	(362a40 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1c4>)
  3628fe:	1c30      	adds	r0, r6, #0
  362900:	18e3      	adds	r3, r4, r3
  362902:	f71c eaee 	blx	27eee0 <_stack+0x1feee0>
  362906:	1c31      	adds	r1, r6, #0
  362908:	68a8      	ldr	r0, [r5, #8]
  36290a:	f04e ffb1 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  36290e:	68aa      	ldr	r2, [r5, #8]
  362910:	1c07      	adds	r7, r0, #0
  362912:	9906      	ldr	r1, [sp, #24]
  362914:	4650      	mov	r0, sl
  362916:	4691      	mov	r9, r2
  362918:	f004 f82a 	bl	366970 <_ZNK13StringManager9getStringEi>
  36291c:	1c39      	adds	r1, r7, #0
  36291e:	1c02      	adds	r2, r0, #0
  362920:	2301      	movs	r3, #1
  362922:	4648      	mov	r0, r9
  362924:	f04f f81e 	bl	3b1964 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb>
  362928:	ab03      	add	r3, sp, #12
  36292a:	469a      	mov	sl, r3
  36292c:	4652      	mov	r2, sl
  36292e:	2300      	movs	r3, #0
  362930:	7013      	strb	r3, [r2, #0]
  362932:	7053      	strb	r3, [r2, #1]
  362934:	683b      	ldr	r3, [r7, #0]
  362936:	4943      	ldr	r1, [pc, #268]	(362a44 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1c8>)
  362938:	6a1b      	ldr	r3, [r3, #32]
  36293a:	1861      	adds	r1, r4, r1
  36293c:	9301      	str	r3, [sp, #4]
  36293e:	ab28      	add	r3, sp, #160
  362940:	4699      	mov	r9, r3
  362942:	1c18      	adds	r0, r3, #0
  362944:	f7f2 f9ae 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  362948:	4652      	mov	r2, sl
  36294a:	9b01      	ldr	r3, [sp, #4]
  36294c:	1c38      	adds	r0, r7, #0
  36294e:	4649      	mov	r1, r9
  362950:	4798      	blx	r3
  362952:	464a      	mov	r2, r9
  362954:	2300      	movs	r3, #0
  362956:	56d3      	ldrsb	r3, [r2, r3]
  362958:	3301      	adds	r3, #1
  36295a:	d060      	beq.n	362a1e <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1a2>
  36295c:	4650      	mov	r0, sl
  36295e:	f043 f943 	bl	3a5be8 <_ZNK7gameswf8as_value9to_numberEv>
  362962:	f71c ea70 	blx	27ee44 <_stack+0x1fee44>
  362966:	686b      	ldr	r3, [r5, #4]
  362968:	2244      	movs	r2, #68
  36296a:	62a8      	str	r0, [r5, #40]
  36296c:	5699      	ldrsb	r1, [r3, r2]
  36296e:	1c1a      	adds	r2, r3, #0
  362970:	3245      	adds	r2, #69
  362972:	3101      	adds	r1, #1
  362974:	d04f      	beq.n	362a16 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x19a>
  362976:	4643      	mov	r3, r8
  362978:	18e1      	adds	r1, r4, r3
  36297a:	4b33      	ldr	r3, [pc, #204]	(362a48 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1cc>)
  36297c:	1c30      	adds	r0, r6, #0
  36297e:	18e3      	adds	r3, r4, r3
  362980:	f71c eaae 	blx	27eee0 <_stack+0x1feee0>
  362984:	1c31      	adds	r1, r6, #0
  362986:	2200      	movs	r2, #0
  362988:	2300      	movs	r3, #0
  36298a:	68a8      	ldr	r0, [r5, #8]
  36298c:	f04e ffba 	bl	3b1904 <_ZN8RenderFX9GotoFrameEPKcib>
  362990:	686b      	ldr	r3, [r5, #4]
  362992:	2244      	movs	r2, #68
  362994:	5699      	ldrsb	r1, [r3, r2]
  362996:	1c1a      	adds	r2, r3, #0
  362998:	3245      	adds	r2, #69
  36299a:	3101      	adds	r1, #1
  36299c:	d039      	beq.n	362a12 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x196>
  36299e:	4643      	mov	r3, r8
  3629a0:	18e1      	adds	r1, r4, r3
  3629a2:	4b2a      	ldr	r3, [pc, #168]	(362a4c <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1d0>)
  3629a4:	1c30      	adds	r0, r6, #0
  3629a6:	18e3      	adds	r3, r4, r3
  3629a8:	f71c ea9a 	blx	27eee0 <_stack+0x1feee0>
  3629ac:	1c31      	adds	r1, r6, #0
  3629ae:	2200      	movs	r2, #0
  3629b0:	68a8      	ldr	r0, [r5, #8]
  3629b2:	f04e ffbf 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3629b6:	686b      	ldr	r3, [r5, #4]
  3629b8:	2244      	movs	r2, #68
  3629ba:	5699      	ldrsb	r1, [r3, r2]
  3629bc:	1c1a      	adds	r2, r3, #0
  3629be:	3245      	adds	r2, #69
  3629c0:	3101      	adds	r1, #1
  3629c2:	d024      	beq.n	362a0e <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x192>
  3629c4:	4643      	mov	r3, r8
  3629c6:	18e1      	adds	r1, r4, r3
  3629c8:	4b21      	ldr	r3, [pc, #132]	(362a50 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1d4>)
  3629ca:	1c30      	adds	r0, r6, #0
  3629cc:	18e3      	adds	r3, r4, r3
  3629ce:	f71c ea88 	blx	27eee0 <_stack+0x1feee0>
  3629d2:	6aa9      	ldr	r1, [r5, #40]
  3629d4:	6a2b      	ldr	r3, [r5, #32]
  3629d6:	68a8      	ldr	r0, [r5, #8]
  3629d8:	2201      	movs	r2, #1
  3629da:	4299      	cmp	r1, r3
  3629dc:	dc00      	bgt.n	3629e0 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x164>
  3629de:	2200      	movs	r2, #0
  3629e0:	0612      	lsls	r2, r2, #24
  3629e2:	0e12      	lsrs	r2, r2, #24
  3629e4:	1c31      	adds	r1, r6, #0
  3629e6:	f04e ffa5 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  3629ea:	4650      	mov	r0, sl
  3629ec:	f042 fdfc 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  3629f0:	465a      	mov	r2, fp
  3629f2:	58a3      	ldr	r3, [r4, r2]
  3629f4:	9a2d      	ldr	r2, [sp, #180]
  3629f6:	681b      	ldr	r3, [r3, #0]
  3629f8:	429a      	cmp	r2, r3
  3629fa:	d115      	bne.n	362a28 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x1ac>
  3629fc:	b02f      	add	sp, #188
  3629fe:	bc3c      	pop	{r2, r3, r4, r5}
  362a00:	4690      	mov	r8, r2
  362a02:	4699      	mov	r9, r3
  362a04:	46a2      	mov	sl, r4
  362a06:	46ab      	mov	fp, r5
  362a08:	bdf0      	pop	{r4, r5, r6, r7, pc}
  362a0a:	6d1a      	ldr	r2, [r3, #80]
  362a0c:	e758      	b.n	3628c0 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x44>
  362a0e:	6d1a      	ldr	r2, [r3, #80]
  362a10:	e7d8      	b.n	3629c4 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x148>
  362a12:	6d1a      	ldr	r2, [r3, #80]
  362a14:	e7c3      	b.n	36299e <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x122>
  362a16:	6d1a      	ldr	r2, [r3, #80]
  362a18:	e7ad      	b.n	362976 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0xfa>
  362a1a:	6d1a      	ldr	r2, [r3, #80]
  362a1c:	e76c      	b.n	3628f8 <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0x7c>
  362a1e:	68d0      	ldr	r0, [r2, #12]
  362a20:	6891      	ldr	r1, [r2, #8]
  362a22:	f014 ff1f 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  362a26:	e799      	b.n	36295c <_ZN7Widgets8Tutorial18UpdateLocalizationEv+0xe0>
  362a28:	f71b ef12 	blx	27e850 <_stack+0x1fe850>
  362a2c:	003112f6 	.word	0x003112f6
  362a30:	00002ec8 	.word	0x00002ec8
  362a34:	000179e0 	.word	0x000179e0
  362a38:	fff4f930 	.word	0xfff4f930
  362a3c:	fff51048 	.word	0xfff51048
  362a40:	fff51058 	.word	0xfff51058
  362a44:	fff4f73c 	.word	0xfff4f73c
  362a48:	fff51010 	.word	0xfff51010
  362a4c:	fff51024 	.word	0xfff51024
  362a50:	fff51034 	.word	0xfff51034
