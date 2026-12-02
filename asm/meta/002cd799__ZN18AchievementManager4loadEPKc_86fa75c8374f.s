/* _ZN18AchievementManager4loadEPKc
 * AchievementManager::load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58016
 * Address: 0x002cd799  Size: 0x214
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58016
 * Status: analysis listing
 */

002cd798 <_ZN18AchievementManager4loadEPKc>:
  2cd798:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cd79a:	465f      	mov	r7, fp
  2cd79c:	4656      	mov	r6, sl
  2cd79e:	464d      	mov	r5, r9
  2cd7a0:	4644      	mov	r4, r8
  2cd7a2:	b4f0      	push	{r4, r5, r6, r7}
  2cd7a4:	4c74      	ldr	r4, [pc, #464]	(2cd978 <_ZN18AchievementManager4loadEPKc+0x1e0>)
  2cd7a6:	4a75      	ldr	r2, [pc, #468]	(2cd97c <_ZN18AchievementManager4loadEPKc+0x1e4>)
  2cd7a8:	44a5      	add	sp, r4
  2cd7aa:	4c75      	ldr	r4, [pc, #468]	(2cd980 <_ZN18AchievementManager4loadEPKc+0x1e8>)
  2cd7ac:	9201      	str	r2, [sp, #4]
  2cd7ae:	af03      	add	r7, sp, #12
  2cd7b0:	447c      	add	r4, pc
  2cd7b2:	58a3      	ldr	r3, [r4, r2]
  2cd7b4:	4a73      	ldr	r2, [pc, #460]	(2cd984 <_ZN18AchievementManager4loadEPKc+0x1ec>)
  2cd7b6:	681b      	ldr	r3, [r3, #0]
  2cd7b8:	446a      	add	r2, sp
  2cd7ba:	6013      	str	r3, [r2, #0]
  2cd7bc:	ab07      	add	r3, sp, #28
  2cd7be:	469b      	mov	fp, r3
  2cd7c0:	1c18      	adds	r0, r3, #0
  2cd7c2:	2201      	movs	r2, #1
  2cd7c4:	f09c fb96 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  2cd7c8:	4659      	mov	r1, fp
  2cd7ca:	2200      	movs	r2, #0
  2cd7cc:	1c38      	adds	r0, r7, #0
  2cd7ce:	f09c f8bd 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2cd7d2:	1c38      	adds	r0, r7, #0
  2cd7d4:	f09b ff46 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd7d8:	496b      	ldr	r1, [pc, #428]	(2cd988 <_ZN18AchievementManager4loadEPKc+0x1f0>)
  2cd7da:	1c05      	adds	r5, r0, #0
  2cd7dc:	4a6b      	ldr	r2, [pc, #428]	(2cd98c <_ZN18AchievementManager4loadEPKc+0x1f4>)
  2cd7de:	5863      	ldr	r3, [r4, r1]
  2cd7e0:	4688      	mov	r8, r1
  2cd7e2:	4691      	mov	r9, r2
  2cd7e4:	6018      	str	r0, [r3, #0]
  2cd7e6:	00c0      	lsls	r0, r0, #3
  2cd7e8:	1b40      	subs	r0, r0, r5
  2cd7ea:	0080      	lsls	r0, r0, #2
  2cd7ec:	18a1      	adds	r1, r4, r2
  2cd7ee:	2302      	movs	r3, #2
  2cd7f0:	3008      	adds	r0, #8
  2cd7f2:	2254      	movs	r2, #84
  2cd7f4:	f7b3 fe94 	bl	281520 <_Z11CustomAllocjPKcii>
  2cd7f8:	231c      	movs	r3, #28
  2cd7fa:	6003      	str	r3, [r0, #0]
  2cd7fc:	6045      	str	r5, [r0, #4]
  2cd7fe:	3008      	adds	r0, #8
  2cd800:	2d00      	cmp	r5, #0
  2cd802:	d00a      	beq.n	2cd81a <_ZN18AchievementManager4loadEPKc+0x82>
  2cd804:	1c03      	adds	r3, r0, #0
  2cd806:	2100      	movs	r1, #0
  2cd808:	2200      	movs	r2, #0
  2cd80a:	3101      	adds	r1, #1
  2cd80c:	60da      	str	r2, [r3, #12]
  2cd80e:	611a      	str	r2, [r3, #16]
  2cd810:	615a      	str	r2, [r3, #20]
  2cd812:	619a      	str	r2, [r3, #24]
  2cd814:	331c      	adds	r3, #28
  2cd816:	428d      	cmp	r5, r1
  2cd818:	d1f7      	bne.n	2cd80a <_ZN18AchievementManager4loadEPKc+0x72>
  2cd81a:	4b5d      	ldr	r3, [pc, #372]	(2cd990 <_ZN18AchievementManager4loadEPKc+0x1f8>)
  2cd81c:	4641      	mov	r1, r8
  2cd81e:	469a      	mov	sl, r3
  2cd820:	58e3      	ldr	r3, [r4, r3]
  2cd822:	6018      	str	r0, [r3, #0]
  2cd824:	5863      	ldr	r3, [r4, r1]
  2cd826:	681b      	ldr	r3, [r3, #0]
  2cd828:	2b00      	cmp	r3, #0
  2cd82a:	dd10      	ble.n	2cd84e <_ZN18AchievementManager4loadEPKc+0xb6>
  2cd82c:	2600      	movs	r6, #0
  2cd82e:	2500      	movs	r5, #0
  2cd830:	e002      	b.n	2cd838 <_ZN18AchievementManager4loadEPKc+0xa0>
  2cd832:	4651      	mov	r1, sl
  2cd834:	5863      	ldr	r3, [r4, r1]
  2cd836:	6818      	ldr	r0, [r3, #0]
  2cd838:	1980      	adds	r0, r0, r6
  2cd83a:	1c39      	adds	r1, r7, #0
  2cd83c:	f7ff ff5a 	bl	2cd6f4 <_ZN7Structs15AchievementRule4ReadER10DataStream>
  2cd840:	4642      	mov	r2, r8
  2cd842:	58a3      	ldr	r3, [r4, r2]
  2cd844:	3501      	adds	r5, #1
  2cd846:	361c      	adds	r6, #28
  2cd848:	681b      	ldr	r3, [r3, #0]
  2cd84a:	42ab      	cmp	r3, r5
  2cd84c:	dcf1      	bgt.n	2cd832 <_ZN18AchievementManager4loadEPKc+0x9a>
  2cd84e:	1c38      	adds	r0, r7, #0
  2cd850:	f09b ff08 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd854:	4a4f      	ldr	r2, [pc, #316]	(2cd994 <_ZN18AchievementManager4loadEPKc+0x1fc>)
  2cd856:	1c05      	adds	r5, r0, #0
  2cd858:	58a3      	ldr	r3, [r4, r2]
  2cd85a:	4690      	mov	r8, r2
  2cd85c:	225c      	movs	r2, #92
  2cd85e:	6018      	str	r0, [r3, #0]
  2cd860:	00c0      	lsls	r0, r0, #3
  2cd862:	1b40      	subs	r0, r0, r5
  2cd864:	464b      	mov	r3, r9
  2cd866:	0080      	lsls	r0, r0, #2
  2cd868:	18e1      	adds	r1, r4, r3
  2cd86a:	3008      	adds	r0, #8
  2cd86c:	2302      	movs	r3, #2
  2cd86e:	f7b3 fe57 	bl	281520 <_Z11CustomAllocjPKcii>
  2cd872:	231c      	movs	r3, #28
  2cd874:	6003      	str	r3, [r0, #0]
  2cd876:	6045      	str	r5, [r0, #4]
  2cd878:	3008      	adds	r0, #8
  2cd87a:	2d00      	cmp	r5, #0
  2cd87c:	d00c      	beq.n	2cd898 <_ZN18AchievementManager4loadEPKc+0x100>
  2cd87e:	1c03      	adds	r3, r0, #0
  2cd880:	2100      	movs	r1, #0
  2cd882:	2200      	movs	r2, #0
  2cd884:	3101      	adds	r1, #1
  2cd886:	601a      	str	r2, [r3, #0]
  2cd888:	605a      	str	r2, [r3, #4]
  2cd88a:	609a      	str	r2, [r3, #8]
  2cd88c:	60da      	str	r2, [r3, #12]
  2cd88e:	611a      	str	r2, [r3, #16]
  2cd890:	615a      	str	r2, [r3, #20]
  2cd892:	331c      	adds	r3, #28
  2cd894:	428d      	cmp	r5, r1
  2cd896:	d1f5      	bne.n	2cd884 <_ZN18AchievementManager4loadEPKc+0xec>
  2cd898:	493f      	ldr	r1, [pc, #252]	(2cd998 <_ZN18AchievementManager4loadEPKc+0x200>)
  2cd89a:	4642      	mov	r2, r8
  2cd89c:	5863      	ldr	r3, [r4, r1]
  2cd89e:	468a      	mov	sl, r1
  2cd8a0:	6018      	str	r0, [r3, #0]
  2cd8a2:	58a3      	ldr	r3, [r4, r2]
  2cd8a4:	681b      	ldr	r3, [r3, #0]
  2cd8a6:	2b00      	cmp	r3, #0
  2cd8a8:	dd10      	ble.n	2cd8cc <_ZN18AchievementManager4loadEPKc+0x134>
  2cd8aa:	2600      	movs	r6, #0
  2cd8ac:	2500      	movs	r5, #0
  2cd8ae:	e002      	b.n	2cd8b6 <_ZN18AchievementManager4loadEPKc+0x11e>
  2cd8b0:	4652      	mov	r2, sl
  2cd8b2:	58a3      	ldr	r3, [r4, r2]
  2cd8b4:	6818      	ldr	r0, [r3, #0]
  2cd8b6:	1980      	adds	r0, r0, r6
  2cd8b8:	1c39      	adds	r1, r7, #0
  2cd8ba:	f7ff ff3b 	bl	2cd734 <_ZN7Structs11Achievement4ReadER10DataStream>
  2cd8be:	4641      	mov	r1, r8
  2cd8c0:	5863      	ldr	r3, [r4, r1]
  2cd8c2:	3501      	adds	r5, #1
  2cd8c4:	361c      	adds	r6, #28
  2cd8c6:	681b      	ldr	r3, [r3, #0]
  2cd8c8:	42ab      	cmp	r3, r5
  2cd8ca:	dcf1      	bgt.n	2cd8b0 <_ZN18AchievementManager4loadEPKc+0x118>
  2cd8cc:	1c38      	adds	r0, r7, #0
  2cd8ce:	f09b fec9 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd8d2:	4b32      	ldr	r3, [pc, #200]	(2cd99c <_ZN18AchievementManager4loadEPKc+0x204>)
  2cd8d4:	1c05      	adds	r5, r0, #0
  2cd8d6:	464a      	mov	r2, r9
  2cd8d8:	4698      	mov	r8, r3
  2cd8da:	58e3      	ldr	r3, [r4, r3]
  2cd8dc:	18a1      	adds	r1, r4, r2
  2cd8de:	2264      	movs	r2, #100
  2cd8e0:	6018      	str	r0, [r3, #0]
  2cd8e2:	00c0      	lsls	r0, r0, #3
  2cd8e4:	1b40      	subs	r0, r0, r5
  2cd8e6:	0080      	lsls	r0, r0, #2
  2cd8e8:	2302      	movs	r3, #2
  2cd8ea:	3008      	adds	r0, #8
  2cd8ec:	f7b3 fe18 	bl	281520 <_Z11CustomAllocjPKcii>
  2cd8f0:	231c      	movs	r3, #28
  2cd8f2:	6003      	str	r3, [r0, #0]
  2cd8f4:	6045      	str	r5, [r0, #4]
  2cd8f6:	3008      	adds	r0, #8
  2cd8f8:	2d00      	cmp	r5, #0
  2cd8fa:	d00a      	beq.n	2cd912 <_ZN18AchievementManager4loadEPKc+0x17a>
  2cd8fc:	1c03      	adds	r3, r0, #0
  2cd8fe:	2100      	movs	r1, #0
  2cd900:	2200      	movs	r2, #0
  2cd902:	3101      	adds	r1, #1
  2cd904:	60da      	str	r2, [r3, #12]
  2cd906:	611a      	str	r2, [r3, #16]
  2cd908:	615a      	str	r2, [r3, #20]
  2cd90a:	619a      	str	r2, [r3, #24]
  2cd90c:	331c      	adds	r3, #28
  2cd90e:	428d      	cmp	r5, r1
  2cd910:	d1f7      	bne.n	2cd902 <_ZN18AchievementManager4loadEPKc+0x16a>
  2cd912:	4b23      	ldr	r3, [pc, #140]	(2cd9a0 <_ZN18AchievementManager4loadEPKc+0x208>)
  2cd914:	4641      	mov	r1, r8
  2cd916:	469a      	mov	sl, r3
  2cd918:	58e3      	ldr	r3, [r4, r3]
  2cd91a:	6018      	str	r0, [r3, #0]
  2cd91c:	5863      	ldr	r3, [r4, r1]
  2cd91e:	681b      	ldr	r3, [r3, #0]
  2cd920:	2b00      	cmp	r3, #0
  2cd922:	dd10      	ble.n	2cd946 <_ZN18AchievementManager4loadEPKc+0x1ae>
  2cd924:	2600      	movs	r6, #0
  2cd926:	2500      	movs	r5, #0
  2cd928:	e002      	b.n	2cd930 <_ZN18AchievementManager4loadEPKc+0x198>
  2cd92a:	4651      	mov	r1, sl
  2cd92c:	5863      	ldr	r3, [r4, r1]
  2cd92e:	6818      	ldr	r0, [r3, #0]
  2cd930:	1980      	adds	r0, r0, r6
  2cd932:	1c39      	adds	r1, r7, #0
  2cd934:	f7ff feee 	bl	2cd714 <_ZN7Structs4Stat4ReadER10DataStream>
  2cd938:	4642      	mov	r2, r8
  2cd93a:	58a3      	ldr	r3, [r4, r2]
  2cd93c:	3501      	adds	r5, #1
  2cd93e:	361c      	adds	r6, #28
  2cd940:	681b      	ldr	r3, [r3, #0]
  2cd942:	42ab      	cmp	r3, r5
  2cd944:	dcf1      	bgt.n	2cd92a <_ZN18AchievementManager4loadEPKc+0x192>
  2cd946:	4b17      	ldr	r3, [pc, #92]	(2cd9a4 <_ZN18AchievementManager4loadEPKc+0x20c>)
  2cd948:	4658      	mov	r0, fp
  2cd94a:	58e3      	ldr	r3, [r4, r3]
  2cd94c:	3308      	adds	r3, #8
  2cd94e:	9303      	str	r3, [sp, #12]
  2cd950:	f09c fb36 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2cd954:	9a01      	ldr	r2, [sp, #4]
  2cd956:	490b      	ldr	r1, [pc, #44]	(2cd984 <_ZN18AchievementManager4loadEPKc+0x1ec>)
  2cd958:	58a3      	ldr	r3, [r4, r2]
  2cd95a:	4469      	add	r1, sp
  2cd95c:	680a      	ldr	r2, [r1, #0]
  2cd95e:	681b      	ldr	r3, [r3, #0]
  2cd960:	429a      	cmp	r2, r3
  2cd962:	d107      	bne.n	2cd974 <_ZN18AchievementManager4loadEPKc+0x1dc>
  2cd964:	4b10      	ldr	r3, [pc, #64]	(2cd9a8 <_ZN18AchievementManager4loadEPKc+0x210>)
  2cd966:	449d      	add	sp, r3
  2cd968:	bc3c      	pop	{r2, r3, r4, r5}
  2cd96a:	4690      	mov	r8, r2
  2cd96c:	4699      	mov	r9, r3
  2cd96e:	46a2      	mov	sl, r4
  2cd970:	46ab      	mov	fp, r5
  2cd972:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cd974:	f7b0 ef6c 	blx	27e850 <_stack+0x1fe850>
  2cd978:	fffffbbc 	.word	0xfffffbbc
  2cd97c:	00002ec8 	.word	0x00002ec8
  2cd980:	003a63d4 	.word	0x003a63d4
  2cd984:	0000043c 	.word	0x0000043c
  2cd988:	000013a4 	.word	0x000013a4
  2cd98c:	fff4723c 	.word	0xfff4723c
  2cd990:	00001bd8 	.word	0x00001bd8
  2cd994:	00001ae4 	.word	0x00001ae4
  2cd998:	00002bc8 	.word	0x00002bc8
  2cd99c:	00003500 	.word	0x00003500
  2cd9a0:	00001b1c 	.word	0x00001b1c
  2cd9a4:	00002348 	.word	0x00002348
  2cd9a8:	00000444 	.word	0x00000444
