/* _ZN8SaveGame13SampleAndSaveEPKc
 * SaveGame::SampleAndSave(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50293
 * Address: 0x002cb725  Size: 0x6d0
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50293
 * Status: analysis listing
 */

002cb724 <_ZN8SaveGame13SampleAndSaveEPKc>:
  2cb724:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cb726:	465f      	mov	r7, fp
  2cb728:	4656      	mov	r6, sl
  2cb72a:	464d      	mov	r5, r9
  2cb72c:	4644      	mov	r4, r8
  2cb72e:	b4f0      	push	{r4, r5, r6, r7}
  2cb730:	4caf      	ldr	r4, [pc, #700]	(2cb9f0 <_ZN8SaveGame13SampleAndSaveEPKc+0x2cc>)
  2cb732:	1c0f      	adds	r7, r1, #0
  2cb734:	49af      	ldr	r1, [pc, #700]	(2cb9f4 <_ZN8SaveGame13SampleAndSaveEPKc+0x2d0>)
  2cb736:	44a5      	add	sp, r4
  2cb738:	4caf      	ldr	r4, [pc, #700]	(2cb9f8 <_ZN8SaveGame13SampleAndSaveEPKc+0x2d4>)
  2cb73a:	4ab0      	ldr	r2, [pc, #704]	(2cb9fc <_ZN8SaveGame13SampleAndSaveEPKc+0x2d8>)
  2cb73c:	9100      	str	r1, [sp, #0]
  2cb73e:	447c      	add	r4, pc
  2cb740:	5863      	ldr	r3, [r4, r1]
  2cb742:	446a      	add	r2, sp
  2cb744:	1c05      	adds	r5, r0, #0
  2cb746:	681b      	ldr	r3, [r3, #0]
  2cb748:	2600      	movs	r6, #0
  2cb74a:	6013      	str	r3, [r2, #0]
  2cb74c:	4bac      	ldr	r3, [pc, #688]	(2cba00 <_ZN8SaveGame13SampleAndSaveEPKc+0x2dc>)
  2cb74e:	2201      	movs	r2, #1
  2cb750:	54e2      	strb	r2, [r4, r3]
  2cb752:	f7cf fb2f 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2cb756:	2800      	cmp	r0, #0
  2cb758:	d111      	bne.n	2cb77e <_ZN8SaveGame13SampleAndSaveEPKc+0x5a>
  2cb75a:	9900      	ldr	r1, [sp, #0]
  2cb75c:	1c30      	adds	r0, r6, #0
  2cb75e:	5863      	ldr	r3, [r4, r1]
  2cb760:	49a6      	ldr	r1, [pc, #664]	(2cb9fc <_ZN8SaveGame13SampleAndSaveEPKc+0x2d8>)
  2cb762:	4469      	add	r1, sp
  2cb764:	680a      	ldr	r2, [r1, #0]
  2cb766:	681b      	ldr	r3, [r3, #0]
  2cb768:	429a      	cmp	r2, r3
  2cb76a:	d000      	beq.n	2cb76e <_ZN8SaveGame13SampleAndSaveEPKc+0x4a>
  2cb76c:	e31e      	b.n	2cbdac <_ZN8SaveGame13SampleAndSaveEPKc+0x688>
  2cb76e:	4ba5      	ldr	r3, [pc, #660]	(2cba04 <_ZN8SaveGame13SampleAndSaveEPKc+0x2e0>)
  2cb770:	449d      	add	sp, r3
  2cb772:	bc3c      	pop	{r2, r3, r4, r5}
  2cb774:	4690      	mov	r8, r2
  2cb776:	4699      	mov	r9, r3
  2cb778:	46a2      	mov	sl, r4
  2cb77a:	46ab      	mov	fp, r5
  2cb77c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cb77e:	466b      	mov	r3, sp
  2cb780:	33f9      	adds	r3, #249
  2cb782:	33ff      	adds	r3, #255
  2cb784:	1c18      	adds	r0, r3, #0
  2cb786:	1c39      	adds	r1, r7, #0
  2cb788:	22a0      	movs	r2, #160
  2cb78a:	9301      	str	r3, [sp, #4]
  2cb78c:	f09e fa84 	bl	369c98 <_ZN10FileStreamC1EPKci>
  2cb790:	9801      	ldr	r0, [sp, #4]
  2cb792:	f09e f965 	bl	369a60 <_ZNK10FileStream7IsValidEv>
  2cb796:	2800      	cmp	r0, #0
  2cb798:	d103      	bne.n	2cb7a2 <_ZN8SaveGame13SampleAndSaveEPKc+0x7e>
  2cb79a:	9801      	ldr	r0, [sp, #4]
  2cb79c:	f09e fa3e 	bl	369c1c <_ZN10FileStreamD1Ev>
  2cb7a0:	e7db      	b.n	2cb75a <_ZN8SaveGame13SampleAndSaveEPKc+0x36>
  2cb7a2:	ae77      	add	r6, sp, #476
  2cb7a4:	2200      	movs	r2, #0
  2cb7a6:	1c30      	adds	r0, r6, #0
  2cb7a8:	9901      	ldr	r1, [sp, #4]
  2cb7aa:	f09e f8cf 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2cb7ae:	1c31      	adds	r1, r6, #0
  2cb7b0:	1c28      	adds	r0, r5, #0
  2cb7b2:	f7fe ff87 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2cb7b6:	4b94      	ldr	r3, [pc, #592]	(2cba08 <_ZN8SaveGame13SampleAndSaveEPKc+0x2e4>)
  2cb7b8:	4a94      	ldr	r2, [pc, #592]	(2cba0c <_ZN8SaveGame13SampleAndSaveEPKc+0x2e8>)
  2cb7ba:	a973      	add	r1, sp, #460
  2cb7bc:	58e3      	ldr	r3, [r4, r3]
  2cb7be:	1c28      	adds	r0, r5, #0
  2cb7c0:	9203      	str	r2, [sp, #12]
  2cb7c2:	681b      	ldr	r3, [r3, #0]
  2cb7c4:	af14      	add	r7, sp, #80
  2cb7c6:	9302      	str	r3, [sp, #8]
  2cb7c8:	4b91      	ldr	r3, [pc, #580]	(2cba10 <_ZN8SaveGame13SampleAndSaveEPKc+0x2ec>)
  2cb7ca:	58e3      	ldr	r3, [r4, r3]
  2cb7cc:	681b      	ldr	r3, [r3, #0]
  2cb7ce:	9305      	str	r3, [sp, #20]
  2cb7d0:	58a3      	ldr	r3, [r4, r2]
  2cb7d2:	3308      	adds	r3, #8
  2cb7d4:	4698      	mov	r8, r3
  2cb7d6:	9373      	str	r3, [sp, #460]
  2cb7d8:	2301      	movs	r3, #1
  2cb7da:	425b      	negs	r3, r3
  2cb7dc:	604b      	str	r3, [r1, #4]
  2cb7de:	4b8d      	ldr	r3, [pc, #564]	(2cba14 <_ZN8SaveGame13SampleAndSaveEPKc+0x2f0>)
  2cb7e0:	60cb      	str	r3, [r1, #12]
  2cb7e2:	f7fe ff71 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb7e6:	4a8c      	ldr	r2, [pc, #560]	(2cba18 <_ZN8SaveGame13SampleAndSaveEPKc+0x2f4>)
  2cb7e8:	4643      	mov	r3, r8
  2cb7ea:	936f      	str	r3, [sp, #444]
  2cb7ec:	58a6      	ldr	r6, [r4, r2]
  2cb7ee:	4b8b      	ldr	r3, [pc, #556]	(2cba1c <_ZN8SaveGame13SampleAndSaveEPKc+0x2f8>)
  2cb7f0:	a96f      	add	r1, sp, #444
  2cb7f2:	9204      	str	r2, [sp, #16]
  2cb7f4:	604b      	str	r3, [r1, #4]
  2cb7f6:	6832      	ldr	r2, [r6, #0]
  2cb7f8:	4b89      	ldr	r3, [pc, #548]	(2cba20 <_ZN8SaveGame13SampleAndSaveEPKc+0x2fc>)
  2cb7fa:	1c28      	adds	r0, r5, #0
  2cb7fc:	58d3      	ldr	r3, [r2, r3]
  2cb7fe:	60cb      	str	r3, [r1, #12]
  2cb800:	f7fe ff62 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb804:	4b87      	ldr	r3, [pc, #540]	(2cba24 <_ZN8SaveGame13SampleAndSaveEPKc+0x300>)
  2cb806:	a92e      	add	r1, sp, #184
  2cb808:	6832      	ldr	r2, [r6, #0]
  2cb80a:	469b      	mov	fp, r3
  2cb80c:	58e3      	ldr	r3, [r4, r3]
  2cb80e:	1c28      	adds	r0, r5, #0
  2cb810:	3308      	adds	r3, #8
  2cb812:	932e      	str	r3, [sp, #184]
  2cb814:	469a      	mov	sl, r3
  2cb816:	4b84      	ldr	r3, [pc, #528]	(2cba28 <_ZN8SaveGame13SampleAndSaveEPKc+0x304>)
  2cb818:	604b      	str	r3, [r1, #4]
  2cb81a:	2300      	movs	r3, #0
  2cb81c:	60cb      	str	r3, [r1, #12]
  2cb81e:	23b0      	movs	r3, #176
  2cb820:	00db      	lsls	r3, r3, #3
  2cb822:	58d3      	ldr	r3, [r2, r3]
  2cb824:	610b      	str	r3, [r1, #16]
  2cb826:	f7fe ff4f 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb82a:	4b80      	ldr	r3, [pc, #512]	(2cba2c <_ZN8SaveGame13SampleAndSaveEPKc+0x308>)
  2cb82c:	58e3      	ldr	r3, [r4, r3]
  2cb82e:	3308      	adds	r3, #8
  2cb830:	9314      	str	r3, [sp, #80]
  2cb832:	4b7f      	ldr	r3, [pc, #508]	(2cba30 <_ZN8SaveGame13SampleAndSaveEPKc+0x30c>)
  2cb834:	607b      	str	r3, [r7, #4]
  2cb836:	6833      	ldr	r3, [r6, #0]
  2cb838:	ae7b      	add	r6, sp, #492
  2cb83a:	1c30      	adds	r0, r6, #0
  2cb83c:	1d19      	adds	r1, r3, #4
  2cb83e:	685b      	ldr	r3, [r3, #4]
  2cb840:	6ddb      	ldr	r3, [r3, #92]
  2cb842:	4798      	blx	r3
  2cb844:	9b7b      	ldr	r3, [sp, #492]
  2cb846:	1c39      	adds	r1, r7, #0
  2cb848:	1c28      	adds	r0, r5, #0
  2cb84a:	60fb      	str	r3, [r7, #12]
  2cb84c:	6873      	ldr	r3, [r6, #4]
  2cb84e:	613b      	str	r3, [r7, #16]
  2cb850:	68b3      	ldr	r3, [r6, #8]
  2cb852:	ae29      	add	r6, sp, #164
  2cb854:	617b      	str	r3, [r7, #20]
  2cb856:	f7fe ff37 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb85a:	4b76      	ldr	r3, [pc, #472]	(2cba34 <_ZN8SaveGame13SampleAndSaveEPKc+0x310>)
  2cb85c:	a96b      	add	r1, sp, #428
  2cb85e:	4642      	mov	r2, r8
  2cb860:	604b      	str	r3, [r1, #4]
  2cb862:	4b75      	ldr	r3, [pc, #468]	(2cba38 <_ZN8SaveGame13SampleAndSaveEPKc+0x314>)
  2cb864:	1c28      	adds	r0, r5, #0
  2cb866:	926b      	str	r2, [sp, #428]
  2cb868:	58e3      	ldr	r3, [r4, r3]
  2cb86a:	781b      	ldrb	r3, [r3, #0]
  2cb86c:	60cb      	str	r3, [r1, #12]
  2cb86e:	f7fe ff2b 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb872:	4643      	mov	r3, r8
  2cb874:	9367      	str	r3, [sp, #412]
  2cb876:	4b71      	ldr	r3, [pc, #452]	(2cba3c <_ZN8SaveGame13SampleAndSaveEPKc+0x318>)
  2cb878:	a967      	add	r1, sp, #412
  2cb87a:	1c28      	adds	r0, r5, #0
  2cb87c:	604b      	str	r3, [r1, #4]
  2cb87e:	4b70      	ldr	r3, [pc, #448]	(2cba40 <_ZN8SaveGame13SampleAndSaveEPKc+0x31c>)
  2cb880:	58e3      	ldr	r3, [r4, r3]
  2cb882:	781b      	ldrb	r3, [r3, #0]
  2cb884:	60cb      	str	r3, [r1, #12]
  2cb886:	f7fe ff1f 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb88a:	4b6e      	ldr	r3, [pc, #440]	(2cba44 <_ZN8SaveGame13SampleAndSaveEPKc+0x320>)
  2cb88c:	4651      	mov	r1, sl
  2cb88e:	9129      	str	r1, [sp, #164]
  2cb890:	6073      	str	r3, [r6, #4]
  2cb892:	4b6d      	ldr	r3, [pc, #436]	(2cba48 <_ZN8SaveGame13SampleAndSaveEPKc+0x324>)
  2cb894:	58e3      	ldr	r3, [r4, r3]
  2cb896:	681b      	ldr	r3, [r3, #0]
  2cb898:	4699      	mov	r9, r3
  2cb89a:	2b00      	cmp	r3, #0
  2cb89c:	dd17      	ble.n	2cb8ce <_ZN8SaveGame13SampleAndSaveEPKc+0x1aa>
  2cb89e:	4b6b      	ldr	r3, [pc, #428]	(2cba4c <_ZN8SaveGame13SampleAndSaveEPKc+0x328>)
  2cb8a0:	2200      	movs	r2, #0
  2cb8a2:	46a8      	mov	r8, r5
  2cb8a4:	58e3      	ldr	r3, [r4, r3]
  2cb8a6:	46a2      	mov	sl, r4
  2cb8a8:	2700      	movs	r7, #0
  2cb8aa:	1c15      	adds	r5, r2, #0
  2cb8ac:	1c1c      	adds	r4, r3, #0
  2cb8ae:	6820      	ldr	r0, [r4, #0]
  2cb8b0:	60f7      	str	r7, [r6, #12]
  2cb8b2:	3701      	adds	r7, #1
  2cb8b4:	1940      	adds	r0, r0, r5
  2cb8b6:	f001 f99f 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cb8ba:	1c31      	adds	r1, r6, #0
  2cb8bc:	6130      	str	r0, [r6, #16]
  2cb8be:	4640      	mov	r0, r8
  2cb8c0:	f7fe ff02 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb8c4:	351c      	adds	r5, #28
  2cb8c6:	454f      	cmp	r7, r9
  2cb8c8:	dbf1      	blt.n	2cb8ae <_ZN8SaveGame13SampleAndSaveEPKc+0x18a>
  2cb8ca:	4645      	mov	r5, r8
  2cb8cc:	4654      	mov	r4, sl
  2cb8ce:	9b03      	ldr	r3, [sp, #12]
  2cb8d0:	ae63      	add	r6, sp, #396
  2cb8d2:	1c31      	adds	r1, r6, #0
  2cb8d4:	58e7      	ldr	r7, [r4, r3]
  2cb8d6:	4b5e      	ldr	r3, [pc, #376]	(2cba50 <_ZN8SaveGame13SampleAndSaveEPKc+0x32c>)
  2cb8d8:	1c28      	adds	r0, r5, #0
  2cb8da:	3708      	adds	r7, #8
  2cb8dc:	6073      	str	r3, [r6, #4]
  2cb8de:	4b5d      	ldr	r3, [pc, #372]	(2cba54 <_ZN8SaveGame13SampleAndSaveEPKc+0x330>)
  2cb8e0:	9763      	str	r7, [sp, #396]
  2cb8e2:	58e3      	ldr	r3, [r4, r3]
  2cb8e4:	781b      	ldrb	r3, [r3, #0]
  2cb8e6:	60f3      	str	r3, [r6, #12]
  2cb8e8:	f7fe feee 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb8ec:	4b5a      	ldr	r3, [pc, #360]	(2cba58 <_ZN8SaveGame13SampleAndSaveEPKc+0x334>)
  2cb8ee:	1c31      	adds	r1, r6, #0
  2cb8f0:	1c28      	adds	r0, r5, #0
  2cb8f2:	6073      	str	r3, [r6, #4]
  2cb8f4:	4b59      	ldr	r3, [pc, #356]	(2cba5c <_ZN8SaveGame13SampleAndSaveEPKc+0x338>)
  2cb8f6:	58e3      	ldr	r3, [r4, r3]
  2cb8f8:	781b      	ldrb	r3, [r3, #0]
  2cb8fa:	60f3      	str	r3, [r6, #12]
  2cb8fc:	f7fe fee4 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb900:	4b57      	ldr	r3, [pc, #348]	(2cba60 <_ZN8SaveGame13SampleAndSaveEPKc+0x33c>)
  2cb902:	1c31      	adds	r1, r6, #0
  2cb904:	1c28      	adds	r0, r5, #0
  2cb906:	6073      	str	r3, [r6, #4]
  2cb908:	4b56      	ldr	r3, [pc, #344]	(2cba64 <_ZN8SaveGame13SampleAndSaveEPKc+0x340>)
  2cb90a:	58e3      	ldr	r3, [r4, r3]
  2cb90c:	781b      	ldrb	r3, [r3, #0]
  2cb90e:	60f3      	str	r3, [r6, #12]
  2cb910:	f7fe feda 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb914:	9a04      	ldr	r2, [sp, #16]
  2cb916:	4b54      	ldr	r3, [pc, #336]	(2cba68 <_ZN8SaveGame13SampleAndSaveEPKc+0x344>)
  2cb918:	a95f      	add	r1, sp, #380
  2cb91a:	975f      	str	r7, [sp, #380]
  2cb91c:	604b      	str	r3, [r1, #4]
  2cb91e:	58a3      	ldr	r3, [r4, r2]
  2cb920:	1c28      	adds	r0, r5, #0
  2cb922:	681a      	ldr	r2, [r3, #0]
  2cb924:	4b51      	ldr	r3, [pc, #324]	(2cba6c <_ZN8SaveGame13SampleAndSaveEPKc+0x348>)
  2cb926:	58d3      	ldr	r3, [r2, r3]
  2cb928:	60cb      	str	r3, [r1, #12]
  2cb92a:	f7fe fecd 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb92e:	4b50      	ldr	r3, [pc, #320]	(2cba70 <_ZN8SaveGame13SampleAndSaveEPKc+0x34c>)
  2cb930:	a95b      	add	r1, sp, #364
  2cb932:	1c28      	adds	r0, r5, #0
  2cb934:	604b      	str	r3, [r1, #4]
  2cb936:	2300      	movs	r3, #0
  2cb938:	60cb      	str	r3, [r1, #12]
  2cb93a:	975b      	str	r7, [sp, #364]
  2cb93c:	f7fe fec4 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb940:	4b4c      	ldr	r3, [pc, #304]	(2cba74 <_ZN8SaveGame13SampleAndSaveEPKc+0x350>)
  2cb942:	a957      	add	r1, sp, #348
  2cb944:	1c28      	adds	r0, r5, #0
  2cb946:	604b      	str	r3, [r1, #4]
  2cb948:	4b4b      	ldr	r3, [pc, #300]	(2cba78 <_ZN8SaveGame13SampleAndSaveEPKc+0x354>)
  2cb94a:	9757      	str	r7, [sp, #348]
  2cb94c:	58e3      	ldr	r3, [r4, r3]
  2cb94e:	781b      	ldrb	r3, [r3, #0]
  2cb950:	60cb      	str	r3, [r1, #12]
  2cb952:	f7fe feb9 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb956:	4b49      	ldr	r3, [pc, #292]	(2cba7c <_ZN8SaveGame13SampleAndSaveEPKc+0x358>)
  2cb958:	a953      	add	r1, sp, #332
  2cb95a:	1c28      	adds	r0, r5, #0
  2cb95c:	604b      	str	r3, [r1, #4]
  2cb95e:	4b48      	ldr	r3, [pc, #288]	(2cba80 <_ZN8SaveGame13SampleAndSaveEPKc+0x35c>)
  2cb960:	9753      	str	r7, [sp, #332]
  2cb962:	58e3      	ldr	r3, [r4, r3]
  2cb964:	781b      	ldrb	r3, [r3, #0]
  2cb966:	60cb      	str	r3, [r1, #12]
  2cb968:	f7fe feae 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb96c:	4b45      	ldr	r3, [pc, #276]	(2cba84 <_ZN8SaveGame13SampleAndSaveEPKc+0x360>)
  2cb96e:	a94f      	add	r1, sp, #316
  2cb970:	1c28      	adds	r0, r5, #0
  2cb972:	604b      	str	r3, [r1, #4]
  2cb974:	4b44      	ldr	r3, [pc, #272]	(2cba88 <_ZN8SaveGame13SampleAndSaveEPKc+0x364>)
  2cb976:	974f      	str	r7, [sp, #316]
  2cb978:	58e3      	ldr	r3, [r4, r3]
  2cb97a:	781b      	ldrb	r3, [r3, #0]
  2cb97c:	60cb      	str	r3, [r1, #12]
  2cb97e:	f7fe fea3 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb982:	4b42      	ldr	r3, [pc, #264]	(2cba8c <_ZN8SaveGame13SampleAndSaveEPKc+0x368>)
  2cb984:	a94b      	add	r1, sp, #300
  2cb986:	1c28      	adds	r0, r5, #0
  2cb988:	604b      	str	r3, [r1, #4]
  2cb98a:	4b41      	ldr	r3, [pc, #260]	(2cba90 <_ZN8SaveGame13SampleAndSaveEPKc+0x36c>)
  2cb98c:	974b      	str	r7, [sp, #300]
  2cb98e:	58e3      	ldr	r3, [r4, r3]
  2cb990:	781b      	ldrb	r3, [r3, #0]
  2cb992:	60cb      	str	r3, [r1, #12]
  2cb994:	f7fe fe98 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb998:	4b3e      	ldr	r3, [pc, #248]	(2cba94 <_ZN8SaveGame13SampleAndSaveEPKc+0x370>)
  2cb99a:	a947      	add	r1, sp, #284
  2cb99c:	1c28      	adds	r0, r5, #0
  2cb99e:	604b      	str	r3, [r1, #4]
  2cb9a0:	4b3d      	ldr	r3, [pc, #244]	(2cba98 <_ZN8SaveGame13SampleAndSaveEPKc+0x374>)
  2cb9a2:	9747      	str	r7, [sp, #284]
  2cb9a4:	58e3      	ldr	r3, [r4, r3]
  2cb9a6:	781b      	ldrb	r3, [r3, #0]
  2cb9a8:	60cb      	str	r3, [r1, #12]
  2cb9aa:	f7fe fe8d 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb9ae:	4b3b      	ldr	r3, [pc, #236]	(2cba9c <_ZN8SaveGame13SampleAndSaveEPKc+0x378>)
  2cb9b0:	a943      	add	r1, sp, #268
  2cb9b2:	1c28      	adds	r0, r5, #0
  2cb9b4:	604b      	str	r3, [r1, #4]
  2cb9b6:	4b3a      	ldr	r3, [pc, #232]	(2cbaa0 <_ZN8SaveGame13SampleAndSaveEPKc+0x37c>)
  2cb9b8:	9743      	str	r7, [sp, #268]
  2cb9ba:	af24      	add	r7, sp, #144
  2cb9bc:	58e3      	ldr	r3, [r4, r3]
  2cb9be:	781b      	ldrb	r3, [r3, #0]
  2cb9c0:	60cb      	str	r3, [r1, #12]
  2cb9c2:	f7fe fe81 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb9c6:	4659      	mov	r1, fp
  2cb9c8:	5863      	ldr	r3, [r4, r1]
  2cb9ca:	3308      	adds	r3, #8
  2cb9cc:	9324      	str	r3, [sp, #144]
  2cb9ce:	4b35      	ldr	r3, [pc, #212]	(2cbaa4 <_ZN8SaveGame13SampleAndSaveEPKc+0x380>)
  2cb9d0:	607b      	str	r3, [r7, #4]
  2cb9d2:	f002 f9c1 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2cb9d6:	6840      	ldr	r0, [r0, #4]
  2cb9d8:	f019 f9ce 	bl	2e4d78 <_ZN7Mission15getMissionMasksEv>
  2cb9dc:	23ec      	movs	r3, #236
  2cb9de:	0099      	lsls	r1, r3, #2
  2cb9e0:	2200      	movs	r2, #0
  2cb9e2:	1c23      	adds	r3, r4, #0
  2cb9e4:	1c06      	adds	r6, r0, #0
  2cb9e6:	468a      	mov	sl, r1
  2cb9e8:	1c14      	adds	r4, r2, #0
  2cb9ea:	4698      	mov	r8, r3
  2cb9ec:	e064      	b.n	2cbab8 <_ZN8SaveGame13SampleAndSaveEPKc+0x394>
  2cb9ee:	46c0      	nop			(mov r8, r8)
  2cb9f0:	fffff88c 	.word	0xfffff88c
  2cb9f4:	00002ec8 	.word	0x00002ec8
  2cb9f8:	003a8446 	.word	0x003a8446
  2cb9fc:	0000076c 	.word	0x0000076c
  2cba00:	00431850 	.word	0x00431850
  2cba04:	00000774 	.word	0x00000774
  2cba08:	00001224 	.word	0x00001224
  2cba0c:	00000818 	.word	0x00000818
  2cba10:	00000950 	.word	0x00000950
  2cba14:	03010630 	.word	0x03010630
  2cba18:	00002844 	.word	0x00002844
  2cba1c:	43415348 	.word	0x43415348
  2cba20:	0000074c 	.word	0x0000074c
  2cba24:	00003654 	.word	0x00003654
  2cba28:	41524d52 	.word	0x41524d52
  2cba2c:	0000369c 	.word	0x0000369c
  2cba30:	50504f53 	.word	0x50504f53
  2cba34:	54434f4e 	.word	0x54434f4e
  2cba38:	00002d08 	.word	0x00002d08
  2cba3c:	5457414e 	.word	0x5457414e
  2cba40:	00001fc0 	.word	0x00001fc0
  2cba44:	53544154 	.word	0x53544154
  2cba48:	00003500 	.word	0x00003500
  2cba4c:	00001b1c 	.word	0x00001b1c
  2cba50:	43444945 	.word	0x43444945
  2cba54:	0000358c 	.word	0x0000358c
  2cba58:	43425553 	.word	0x43425553
  2cba5c:	00003650 	.word	0x00003650
  2cba60:	4346414c 	.word	0x4346414c
  2cba64:	00003064 	.word	0x00003064
  2cba68:	50434f4e 	.word	0x50434f4e
  2cba6c:	00000754 	.word	0x00000754
  2cba70:	574c494d 	.word	0x574c494d
  2cba74:	54574550 	.word	0x54574550
  2cba78:	0000294c 	.word	0x0000294c
  2cba7c:	54534156 	.word	0x54534156
  2cba80:	000019b0 	.word	0x000019b0
  2cba84:	5443414d 	.word	0x5443414d
  2cba88:	000007ac 	.word	0x000007ac
  2cba8c:	54534e49 	.word	0x54534e49
  2cba90:	00001824 	.word	0x00001824
  2cba94:	544d4f54 	.word	0x544d4f54
  2cba98:	00001560 	.word	0x00001560
  2cba9c:	5448454c 	.word	0x5448454c
  2cbaa0:	000006ec 	.word	0x000006ec
  2cbaa4:	4d4d534b 	.word	0x4d4d534b
  2cbaa8:	60fc      	str	r4, [r7, #12]
  2cbaaa:	ce08      	ldmia	r6!, {r3}
  2cbaac:	1c28      	adds	r0, r5, #0
  2cbaae:	1c39      	adds	r1, r7, #0
  2cbab0:	613b      	str	r3, [r7, #16]
  2cbab2:	f7fe fe09 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbab6:	3401      	adds	r4, #1
  2cbab8:	f03d f966 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cbabc:	4652      	mov	r2, sl
  2cbabe:	5883      	ldr	r3, [r0, r2]
  2cbac0:	429c      	cmp	r4, r3
  2cbac2:	dbf1      	blt.n	2cbaa8 <_ZN8SaveGame13SampleAndSaveEPKc+0x384>
  2cbac4:	4644      	mov	r4, r8
  2cbac6:	ab1f      	add	r3, sp, #124
  2cbac8:	4659      	mov	r1, fp
  2cbaca:	469a      	mov	sl, r3
  2cbacc:	5863      	ldr	r3, [r4, r1]
  2cbace:	4652      	mov	r2, sl
  2cbad0:	1c2f      	adds	r7, r5, #0
  2cbad2:	3308      	adds	r3, #8
  2cbad4:	931f      	str	r3, [sp, #124]
  2cbad6:	4bb6      	ldr	r3, [pc, #728]	(2cbdb0 <_ZN8SaveGame13SampleAndSaveEPKc+0x68c>)
  2cbad8:	2600      	movs	r6, #0
  2cbada:	46a0      	mov	r8, r4
  2cbadc:	6053      	str	r3, [r2, #4]
  2cbade:	23be      	movs	r3, #190
  2cbae0:	0099      	lsls	r1, r3, #2
  2cbae2:	1c0d      	adds	r5, r1, #0
  2cbae4:	f03d f950 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cbae8:	5943      	ldr	r3, [r0, r5]
  2cbaea:	429e      	cmp	r6, r3
  2cbaec:	da13      	bge.n	2cbb16 <_ZN8SaveGame13SampleAndSaveEPKc+0x3f2>
  2cbaee:	f03d f94b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cbaf2:	1c31      	adds	r1, r6, #0
  2cbaf4:	2200      	movs	r2, #0
  2cbaf6:	f03b f915 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2cbafa:	1e04      	subs	r4, r0, #0
  2cbafc:	d005      	beq.n	2cbb0a <_ZN8SaveGame13SampleAndSaveEPKc+0x3e6>
  2cbafe:	1c20      	adds	r0, r4, #0
  2cbb00:	f01c f878 	bl	2e7bf4 <_ZNK6Script9getParentEv>
  2cbb04:	2800      	cmp	r0, #0
  2cbb06:	d100      	bne.n	2cbb0a <_ZN8SaveGame13SampleAndSaveEPKc+0x3e6>
  2cbb08:	e140      	b.n	2cbd8c <_ZN8SaveGame13SampleAndSaveEPKc+0x668>
  2cbb0a:	3601      	adds	r6, #1
  2cbb0c:	f03d f93c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cbb10:	5943      	ldr	r3, [r0, r5]
  2cbb12:	429e      	cmp	r6, r3
  2cbb14:	dbeb      	blt.n	2cbaee <_ZN8SaveGame13SampleAndSaveEPKc+0x3ca>
  2cbb16:	4644      	mov	r4, r8
  2cbb18:	4659      	mov	r1, fp
  2cbb1a:	5863      	ldr	r3, [r4, r1]
  2cbb1c:	4aa5      	ldr	r2, [pc, #660]	(2cbdb4 <_ZN8SaveGame13SampleAndSaveEPKc+0x690>)
  2cbb1e:	ae1a      	add	r6, sp, #104
  2cbb20:	3308      	adds	r3, #8
  2cbb22:	931a      	str	r3, [sp, #104]
  2cbb24:	4692      	mov	sl, r2
  2cbb26:	4ba4      	ldr	r3, [pc, #656]	(2cbdb8 <_ZN8SaveGame13SampleAndSaveEPKc+0x694>)
  2cbb28:	58a2      	ldr	r2, [r4, r2]
  2cbb2a:	1c3d      	adds	r5, r7, #0
  2cbb2c:	6073      	str	r3, [r6, #4]
  2cbb2e:	6813      	ldr	r3, [r2, #0]
  2cbb30:	6852      	ldr	r2, [r2, #4]
  2cbb32:	1ad2      	subs	r2, r2, r3
  2cbb34:	1092      	asrs	r2, r2, #2
  2cbb36:	2a00      	cmp	r2, #0
  2cbb38:	d01c      	beq.n	2cbb74 <_ZN8SaveGame13SampleAndSaveEPKc+0x450>
  2cbb3a:	4aa0      	ldr	r2, [pc, #640]	(2cbdbc <_ZN8SaveGame13SampleAndSaveEPKc+0x698>)
  2cbb3c:	46a8      	mov	r8, r5
  2cbb3e:	2100      	movs	r1, #0
  2cbb40:	58a2      	ldr	r2, [r4, r2]
  2cbb42:	1c25      	adds	r5, r4, #0
  2cbb44:	2700      	movs	r7, #0
  2cbb46:	1c14      	adds	r4, r2, #0
  2cbb48:	0089      	lsls	r1, r1, #2
  2cbb4a:	585b      	ldr	r3, [r3, r1]
  2cbb4c:	4640      	mov	r0, r8
  2cbb4e:	3701      	adds	r7, #1
  2cbb50:	60f3      	str	r3, [r6, #12]
  2cbb52:	6823      	ldr	r3, [r4, #0]
  2cbb54:	585b      	ldr	r3, [r3, r1]
  2cbb56:	1c31      	adds	r1, r6, #0
  2cbb58:	6133      	str	r3, [r6, #16]
  2cbb5a:	f7fe fdb5 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbb5e:	4653      	mov	r3, sl
  2cbb60:	58ea      	ldr	r2, [r5, r3]
  2cbb62:	1c39      	adds	r1, r7, #0
  2cbb64:	6813      	ldr	r3, [r2, #0]
  2cbb66:	6852      	ldr	r2, [r2, #4]
  2cbb68:	1ad2      	subs	r2, r2, r3
  2cbb6a:	1092      	asrs	r2, r2, #2
  2cbb6c:	42ba      	cmp	r2, r7
  2cbb6e:	d8eb      	bhi.n	2cbb48 <_ZN8SaveGame13SampleAndSaveEPKc+0x424>
  2cbb70:	1c2c      	adds	r4, r5, #0
  2cbb72:	4645      	mov	r5, r8
  2cbb74:	4b92      	ldr	r3, [pc, #584]	(2cbdc0 <_ZN8SaveGame13SampleAndSaveEPKc+0x69c>)
  2cbb76:	af0e      	add	r7, sp, #56
  2cbb78:	9a04      	ldr	r2, [sp, #16]
  2cbb7a:	58e3      	ldr	r3, [r4, r3]
  2cbb7c:	ae06      	add	r6, sp, #24
  2cbb7e:	58a2      	ldr	r2, [r4, r2]
  2cbb80:	3308      	adds	r3, #8
  2cbb82:	930e      	str	r3, [sp, #56]
  2cbb84:	4b8f      	ldr	r3, [pc, #572]	(2cbdc4 <_ZN8SaveGame13SampleAndSaveEPKc+0x6a0>)
  2cbb86:	2100      	movs	r1, #0
  2cbb88:	46a2      	mov	sl, r4
  2cbb8a:	607b      	str	r3, [r7, #4]
  2cbb8c:	4b8e      	ldr	r3, [pc, #568]	(2cbdc8 <_ZN8SaveGame13SampleAndSaveEPKc+0x6a4>)
  2cbb8e:	46b0      	mov	r8, r6
  2cbb90:	4689      	mov	r9, r1
  2cbb92:	58e3      	ldr	r3, [r4, r3]
  2cbb94:	1c0c      	adds	r4, r1, #0
  2cbb96:	3308      	adds	r3, #8
  2cbb98:	9306      	str	r3, [sp, #24]
  2cbb9a:	4b8c      	ldr	r3, [pc, #560]	(2cbdcc <_ZN8SaveGame13SampleAndSaveEPKc+0x6a8>)
  2cbb9c:	6073      	str	r3, [r6, #4]
  2cbb9e:	2390      	movs	r3, #144
  2cbba0:	1c2e      	adds	r6, r5, #0
  2cbba2:	469b      	mov	fp, r3
  2cbba4:	1c15      	adds	r5, r2, #0
  2cbba6:	6828      	ldr	r0, [r5, #0]
  2cbba8:	4649      	mov	r1, r9
  2cbbaa:	60fc      	str	r4, [r7, #12]
  2cbbac:	6139      	str	r1, [r7, #16]
  2cbbae:	6803      	ldr	r3, [r0, #0]
  2cbbb0:	465a      	mov	r2, fp
  2cbbb2:	589b      	ldr	r3, [r3, r2]
  2cbbb4:	4798      	blx	r3
  2cbbb6:	1c21      	adds	r1, r4, #0
  2cbbb8:	1c02      	adds	r2, r0, #0
  2cbbba:	9802      	ldr	r0, [sp, #8]
  2cbbbc:	f7fb feaa 	bl	2c7914 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  2cbbc0:	3401      	adds	r4, #1
  2cbbc2:	6178      	str	r0, [r7, #20]
  2cbbc4:	1c39      	adds	r1, r7, #0
  2cbbc6:	1c30      	adds	r0, r6, #0
  2cbbc8:	f7fe fd7e 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbbcc:	2c0b      	cmp	r4, #11
  2cbbce:	d1ea      	bne.n	2cbba6 <_ZN8SaveGame13SampleAndSaveEPKc+0x482>
  2cbbd0:	9b04      	ldr	r3, [sp, #16]
  2cbbd2:	4654      	mov	r4, sl
  2cbbd4:	1c35      	adds	r5, r6, #0
  2cbbd6:	58e3      	ldr	r3, [r4, r3]
  2cbbd8:	4646      	mov	r6, r8
  2cbbda:	2190      	movs	r1, #144
  2cbbdc:	4698      	mov	r8, r3
  2cbbde:	9b02      	ldr	r3, [sp, #8]
  2cbbe0:	2200      	movs	r2, #0
  2cbbe2:	9402      	str	r4, [sp, #8]
  2cbbe4:	2701      	movs	r7, #1
  2cbbe6:	4644      	mov	r4, r8
  2cbbe8:	4689      	mov	r9, r1
  2cbbea:	4693      	mov	fp, r2
  2cbbec:	469a      	mov	sl, r3
  2cbbee:	46a8      	mov	r8, r5
  2cbbf0:	6820      	ldr	r0, [r4, #0]
  2cbbf2:	4649      	mov	r1, r9
  2cbbf4:	6803      	ldr	r3, [r0, #0]
  2cbbf6:	585b      	ldr	r3, [r3, r1]
  2cbbf8:	4798      	blx	r3
  2cbbfa:	1c39      	adds	r1, r7, #0
  2cbbfc:	1c02      	adds	r2, r0, #0
  2cbbfe:	4650      	mov	r0, sl
  2cbc00:	f7fb feae 	bl	2c7960 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  2cbc04:	1c05      	adds	r5, r0, #0
  2cbc06:	f7f9 fca5 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2cbc0a:	465a      	mov	r2, fp
  2cbc0c:	6132      	str	r2, [r6, #16]
  2cbc0e:	7730      	strb	r0, [r6, #28]
  2cbc10:	60f7      	str	r7, [r6, #12]
  2cbc12:	1c28      	adds	r0, r5, #0
  2cbc14:	f7f9 fc8e 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2cbc18:	61b0      	str	r0, [r6, #24]
  2cbc1a:	1c28      	adds	r0, r5, #0
  2cbc1c:	f7f9 fc86 	bl	2c552c <_ZNK6Weapon11getClipSizeEv>
  2cbc20:	3701      	adds	r7, #1
  2cbc22:	6170      	str	r0, [r6, #20]
  2cbc24:	1c31      	adds	r1, r6, #0
  2cbc26:	4640      	mov	r0, r8
  2cbc28:	f7fe fd4e 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbc2c:	2f10      	cmp	r7, #16
  2cbc2e:	d1df      	bne.n	2cbbf0 <_ZN8SaveGame13SampleAndSaveEPKc+0x4cc>
  2cbc30:	9c02      	ldr	r4, [sp, #8]
  2cbc32:	9903      	ldr	r1, [sp, #12]
  2cbc34:	ab3f      	add	r3, sp, #252
  2cbc36:	4645      	mov	r5, r8
  2cbc38:	4698      	mov	r8, r3
  2cbc3a:	5863      	ldr	r3, [r4, r1]
  2cbc3c:	4642      	mov	r2, r8
  2cbc3e:	3308      	adds	r3, #8
  2cbc40:	933f      	str	r3, [sp, #252]
  2cbc42:	4b63      	ldr	r3, [pc, #396]	(2cbdd0 <_ZN8SaveGame13SampleAndSaveEPKc+0x6ac>)
  2cbc44:	6053      	str	r3, [r2, #4]
  2cbc46:	4b63      	ldr	r3, [pc, #396]	(2cbdd4 <_ZN8SaveGame13SampleAndSaveEPKc+0x6b0>)
  2cbc48:	58e3      	ldr	r3, [r4, r3]
  2cbc4a:	681f      	ldr	r7, [r3, #0]
  2cbc4c:	2f00      	cmp	r7, #0
  2cbc4e:	dd1b      	ble.n	2cbc88 <_ZN8SaveGame13SampleAndSaveEPKc+0x564>
  2cbc50:	9905      	ldr	r1, [sp, #20]
  2cbc52:	2302      	movs	r3, #2
  2cbc54:	46a0      	mov	r8, r4
  2cbc56:	2600      	movs	r6, #0
  2cbc58:	469a      	mov	sl, r3
  2cbc5a:	4689      	mov	r9, r1
  2cbc5c:	1c14      	adds	r4, r2, #0
  2cbc5e:	e002      	b.n	2cbc66 <_ZN8SaveGame13SampleAndSaveEPKc+0x542>
  2cbc60:	3601      	adds	r6, #1
  2cbc62:	42be      	cmp	r6, r7
  2cbc64:	da0f      	bge.n	2cbc86 <_ZN8SaveGame13SampleAndSaveEPKc+0x562>
  2cbc66:	4648      	mov	r0, r9
  2cbc68:	1c31      	adds	r1, r6, #0
  2cbc6a:	f000 ffc7 	bl	2ccbfc <_ZNK18AchievementManager20getAchievementFromIDEi>
  2cbc6e:	6943      	ldr	r3, [r0, #20]
  2cbc70:	4652      	mov	r2, sl
  2cbc72:	4213      	tst	r3, r2
  2cbc74:	d0f4      	beq.n	2cbc60 <_ZN8SaveGame13SampleAndSaveEPKc+0x53c>
  2cbc76:	60e6      	str	r6, [r4, #12]
  2cbc78:	1c28      	adds	r0, r5, #0
  2cbc7a:	1c21      	adds	r1, r4, #0
  2cbc7c:	3601      	adds	r6, #1
  2cbc7e:	f7fe fd23 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbc82:	42be      	cmp	r6, r7
  2cbc84:	dbef      	blt.n	2cbc66 <_ZN8SaveGame13SampleAndSaveEPKc+0x542>
  2cbc86:	4644      	mov	r4, r8
  2cbc88:	9903      	ldr	r1, [sp, #12]
  2cbc8a:	4a53      	ldr	r2, [pc, #332]	(2cbdd8 <_ZN8SaveGame13SampleAndSaveEPKc+0x6b4>)
  2cbc8c:	af3b      	add	r7, sp, #236
  2cbc8e:	5863      	ldr	r3, [r4, r1]
  2cbc90:	4690      	mov	r8, r2
  2cbc92:	3308      	adds	r3, #8
  2cbc94:	933b      	str	r3, [sp, #236]
  2cbc96:	4b51      	ldr	r3, [pc, #324]	(2cbddc <_ZN8SaveGame13SampleAndSaveEPKc+0x6b8>)
  2cbc98:	607b      	str	r3, [r7, #4]
  2cbc9a:	58a3      	ldr	r3, [r4, r2]
  2cbc9c:	685a      	ldr	r2, [r3, #4]
  2cbc9e:	681e      	ldr	r6, [r3, #0]
  2cbca0:	1b93      	subs	r3, r2, r6
  2cbca2:	109b      	asrs	r3, r3, #2
  2cbca4:	2b00      	cmp	r3, #0
  2cbca6:	d015      	beq.n	2cbcd4 <_ZN8SaveGame13SampleAndSaveEPKc+0x5b0>
  2cbca8:	42b2      	cmp	r2, r6
  2cbcaa:	d013      	beq.n	2cbcd4 <_ZN8SaveGame13SampleAndSaveEPKc+0x5b0>
  2cbcac:	2364      	movs	r3, #100
  2cbcae:	469a      	mov	sl, r3
  2cbcb0:	6830      	ldr	r0, [r6, #0]
  2cbcb2:	f056 f993 	bl	321fdc <_ZNK4Item5getIdEv>
  2cbcb6:	ce08      	ldmia	r6!, {r3}
  2cbcb8:	4651      	mov	r1, sl
  2cbcba:	0100      	lsls	r0, r0, #4
  2cbcbc:	5c5b      	ldrb	r3, [r3, r1]
  2cbcbe:	1c39      	adds	r1, r7, #0
  2cbcc0:	18c0      	adds	r0, r0, r3
  2cbcc2:	60f8      	str	r0, [r7, #12]
  2cbcc4:	1c28      	adds	r0, r5, #0
  2cbcc6:	f7fe fcff 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbcca:	4642      	mov	r2, r8
  2cbccc:	58a3      	ldr	r3, [r4, r2]
  2cbcce:	685b      	ldr	r3, [r3, #4]
  2cbcd0:	429e      	cmp	r6, r3
  2cbcd2:	d1ed      	bne.n	2cbcb0 <_ZN8SaveGame13SampleAndSaveEPKc+0x58c>
  2cbcd4:	9903      	ldr	r1, [sp, #12]
  2cbcd6:	4a42      	ldr	r2, [pc, #264]	(2cbde0 <_ZN8SaveGame13SampleAndSaveEPKc+0x6bc>)
  2cbcd8:	af37      	add	r7, sp, #220
  2cbcda:	5863      	ldr	r3, [r4, r1]
  2cbcdc:	4690      	mov	r8, r2
  2cbcde:	3308      	adds	r3, #8
  2cbce0:	9337      	str	r3, [sp, #220]
  2cbce2:	4b40      	ldr	r3, [pc, #256]	(2cbde4 <_ZN8SaveGame13SampleAndSaveEPKc+0x6c0>)
  2cbce4:	607b      	str	r3, [r7, #4]
  2cbce6:	58a3      	ldr	r3, [r4, r2]
  2cbce8:	685a      	ldr	r2, [r3, #4]
  2cbcea:	681e      	ldr	r6, [r3, #0]
  2cbcec:	1b93      	subs	r3, r2, r6
  2cbcee:	109b      	asrs	r3, r3, #2
  2cbcf0:	2b00      	cmp	r3, #0
  2cbcf2:	d015      	beq.n	2cbd20 <_ZN8SaveGame13SampleAndSaveEPKc+0x5fc>
  2cbcf4:	42b2      	cmp	r2, r6
  2cbcf6:	d013      	beq.n	2cbd20 <_ZN8SaveGame13SampleAndSaveEPKc+0x5fc>
  2cbcf8:	2364      	movs	r3, #100
  2cbcfa:	469a      	mov	sl, r3
  2cbcfc:	6830      	ldr	r0, [r6, #0]
  2cbcfe:	f056 f96d 	bl	321fdc <_ZNK4Item5getIdEv>
  2cbd02:	ce08      	ldmia	r6!, {r3}
  2cbd04:	4651      	mov	r1, sl
  2cbd06:	0100      	lsls	r0, r0, #4
  2cbd08:	5c5b      	ldrb	r3, [r3, r1]
  2cbd0a:	1c39      	adds	r1, r7, #0
  2cbd0c:	18c0      	adds	r0, r0, r3
  2cbd0e:	60f8      	str	r0, [r7, #12]
  2cbd10:	1c28      	adds	r0, r5, #0
  2cbd12:	f7fe fcd9 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbd16:	4642      	mov	r2, r8
  2cbd18:	58a3      	ldr	r3, [r4, r2]
  2cbd1a:	685b      	ldr	r3, [r3, #4]
  2cbd1c:	429e      	cmp	r6, r3
  2cbd1e:	d1ed      	bne.n	2cbcfc <_ZN8SaveGame13SampleAndSaveEPKc+0x5d8>
  2cbd20:	9a03      	ldr	r2, [sp, #12]
  2cbd22:	a933      	add	r1, sp, #204
  2cbd24:	1c28      	adds	r0, r5, #0
  2cbd26:	58a3      	ldr	r3, [r4, r2]
  2cbd28:	2601      	movs	r6, #1
  2cbd2a:	3308      	adds	r3, #8
  2cbd2c:	9333      	str	r3, [sp, #204]
  2cbd2e:	4b2e      	ldr	r3, [pc, #184]	(2cbde8 <_ZN8SaveGame13SampleAndSaveEPKc+0x6c4>)
  2cbd30:	604b      	str	r3, [r1, #4]
  2cbd32:	2301      	movs	r3, #1
  2cbd34:	425b      	negs	r3, r3
  2cbd36:	60cb      	str	r3, [r1, #12]
  2cbd38:	f7fe fcc6 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbd3c:	1c28      	adds	r0, r5, #0
  2cbd3e:	2100      	movs	r1, #0
  2cbd40:	f7fe fcc0 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2cbd44:	9801      	ldr	r0, [sp, #4]
  2cbd46:	f09d fee3 	bl	369b10 <_ZN10FileStream5CloseEv>
  2cbd4a:	4b28      	ldr	r3, [pc, #160]	(2cbdec <_ZN8SaveGame13SampleAndSaveEPKc+0x6c8>)
  2cbd4c:	58e3      	ldr	r3, [r4, r3]
  2cbd4e:	3308      	adds	r3, #8
  2cbd50:	9333      	str	r3, [sp, #204]
  2cbd52:	9337      	str	r3, [sp, #220]
  2cbd54:	933b      	str	r3, [sp, #236]
  2cbd56:	933f      	str	r3, [sp, #252]
  2cbd58:	9306      	str	r3, [sp, #24]
  2cbd5a:	930e      	str	r3, [sp, #56]
  2cbd5c:	931a      	str	r3, [sp, #104]
  2cbd5e:	931f      	str	r3, [sp, #124]
  2cbd60:	9324      	str	r3, [sp, #144]
  2cbd62:	9343      	str	r3, [sp, #268]
  2cbd64:	9347      	str	r3, [sp, #284]
  2cbd66:	934b      	str	r3, [sp, #300]
  2cbd68:	934f      	str	r3, [sp, #316]
  2cbd6a:	9353      	str	r3, [sp, #332]
  2cbd6c:	9357      	str	r3, [sp, #348]
  2cbd6e:	935b      	str	r3, [sp, #364]
  2cbd70:	935f      	str	r3, [sp, #380]
  2cbd72:	9363      	str	r3, [sp, #396]
  2cbd74:	9329      	str	r3, [sp, #164]
  2cbd76:	9367      	str	r3, [sp, #412]
  2cbd78:	936b      	str	r3, [sp, #428]
  2cbd7a:	9314      	str	r3, [sp, #80]
  2cbd7c:	932e      	str	r3, [sp, #184]
  2cbd7e:	936f      	str	r3, [sp, #444]
  2cbd80:	9373      	str	r3, [sp, #460]
  2cbd82:	4b1b      	ldr	r3, [pc, #108]	(2cbdf0 <_ZN8SaveGame13SampleAndSaveEPKc+0x6cc>)
  2cbd84:	58e3      	ldr	r3, [r4, r3]
  2cbd86:	3308      	adds	r3, #8
  2cbd88:	9377      	str	r3, [sp, #476]
  2cbd8a:	e506      	b.n	2cb79a <_ZN8SaveGame13SampleAndSaveEPKc+0x76>
  2cbd8c:	1c20      	adds	r0, r4, #0
  2cbd8e:	f01b fee7 	bl	2e7b60 <_ZNK6Script8getStateEv>
  2cbd92:	2800      	cmp	r0, #0
  2cbd94:	d100      	bne.n	2cbd98 <_ZN8SaveGame13SampleAndSaveEPKc+0x674>
  2cbd96:	e6b8      	b.n	2cbb0a <_ZN8SaveGame13SampleAndSaveEPKc+0x3e6>
  2cbd98:	4652      	mov	r2, sl
  2cbd9a:	60d6      	str	r6, [r2, #12]
  2cbd9c:	6a23      	ldr	r3, [r4, #32]
  2cbd9e:	1c38      	adds	r0, r7, #0
  2cbda0:	4651      	mov	r1, sl
  2cbda2:	6113      	str	r3, [r2, #16]
  2cbda4:	f7fe fc90 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cbda8:	3601      	adds	r6, #1
  2cbdaa:	e6af      	b.n	2cbb0c <_ZN8SaveGame13SampleAndSaveEPKc+0x3e8>
  2cbdac:	f7b2 ed50 	blx	27e850 <_stack+0x1fe850>
  2cbdb0:	52555343 	.word	0x52555343
  2cbdb4:	00002288 	.word	0x00002288
  2cbdb8:	4d494e54 	.word	0x4d494e54
  2cbdbc:	00001800 	.word	0x00001800
  2cbdc0:	00001994 	.word	0x00001994
  2cbdc4:	414d4d4f 	.word	0x414d4d4f
  2cbdc8:	00000548 	.word	0x00000548
  2cbdcc:	5745504e 	.word	0x5745504e
  2cbdd0:	41434849 	.word	0x41434849
  2cbdd4:	00001ae4 	.word	0x00001ae4
  2cbdd8:	00000f7c 	.word	0x00000f7c
  2cbddc:	43434f4c 	.word	0x43434f4c
  2cbde0:	000028c8 	.word	0x000028c8
  2cbde4:	42434f4c 	.word	0x42434f4c
  2cbde8:	454e4458 	.word	0x454e4458
  2cbdec:	00002d38 	.word	0x00002d38
  2cbdf0:	00002348 	.word	0x00002348
