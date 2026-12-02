/* _ZN4Data17ObjectSetProperty4readEP11IStreamBase
 * Data::ObjectSetProperty::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65968
 * Address: 0x00304871  Size: 0x134
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetProperty
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65968
 * Status: analysis listing
 */

00304870 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase>:
  304870:	b5f0      	push	{r4, r5, r6, r7, lr}
  304872:	4647      	mov	r7, r8
  304874:	b480      	push	{r7}
  304876:	1d03      	adds	r3, r0, #4
  304878:	b082      	sub	sp, #8
  30487a:	1c04      	adds	r4, r0, #0
  30487c:	1c0d      	adds	r5, r1, #0
  30487e:	1c08      	adds	r0, r1, #0
  304880:	1c19      	adds	r1, r3, #0
  304882:	4698      	mov	r8, r3
  304884:	f7c4 fbec 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304888:	2301      	movs	r3, #1
  30488a:	9301      	str	r3, [sp, #4]
  30488c:	af01      	add	r7, sp, #4
  30488e:	4e42      	ldr	r6, [pc, #264]	(304998 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x128>)
  304890:	783b      	ldrb	r3, [r7, #0]
  304892:	447e      	add	r6, pc
  304894:	2b00      	cmp	r3, #0
  304896:	d10f      	bne.n	3048b8 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x48>
  304898:	4643      	mov	r3, r8
  30489a:	1de2      	adds	r2, r4, #7
  30489c:	7810      	ldrb	r0, [r2, #0]
  30489e:	7819      	ldrb	r1, [r3, #0]
  3048a0:	4041      	eors	r1, r0
  3048a2:	7019      	strb	r1, [r3, #0]
  3048a4:	7810      	ldrb	r0, [r2, #0]
  3048a6:	4041      	eors	r1, r0
  3048a8:	7011      	strb	r1, [r2, #0]
  3048aa:	7818      	ldrb	r0, [r3, #0]
  3048ac:	3a01      	subs	r2, #1
  3048ae:	4041      	eors	r1, r0
  3048b0:	7019      	strb	r1, [r3, #0]
  3048b2:	3301      	adds	r3, #1
  3048b4:	4293      	cmp	r3, r2
  3048b6:	d3f1      	bcc.n	30489c <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x2c>
  3048b8:	2308      	movs	r3, #8
  3048ba:	191b      	adds	r3, r3, r4
  3048bc:	1c19      	adds	r1, r3, #0
  3048be:	1c28      	adds	r0, r5, #0
  3048c0:	4698      	mov	r8, r3
  3048c2:	f7c4 fbcd 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3048c6:	2301      	movs	r3, #1
  3048c8:	9301      	str	r3, [sp, #4]
  3048ca:	783b      	ldrb	r3, [r7, #0]
  3048cc:	2b00      	cmp	r3, #0
  3048ce:	d110      	bne.n	3048f2 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x82>
  3048d0:	1c22      	adds	r2, r4, #0
  3048d2:	4643      	mov	r3, r8
  3048d4:	320b      	adds	r2, #11
  3048d6:	7810      	ldrb	r0, [r2, #0]
  3048d8:	7819      	ldrb	r1, [r3, #0]
  3048da:	4041      	eors	r1, r0
  3048dc:	7019      	strb	r1, [r3, #0]
  3048de:	7810      	ldrb	r0, [r2, #0]
  3048e0:	4041      	eors	r1, r0
  3048e2:	7011      	strb	r1, [r2, #0]
  3048e4:	7818      	ldrb	r0, [r3, #0]
  3048e6:	3a01      	subs	r2, #1
  3048e8:	4041      	eors	r1, r0
  3048ea:	7019      	strb	r1, [r3, #0]
  3048ec:	3301      	adds	r3, #1
  3048ee:	4293      	cmp	r3, r2
  3048f0:	d3f1      	bcc.n	3048d6 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x66>
  3048f2:	230c      	movs	r3, #12
  3048f4:	191b      	adds	r3, r3, r4
  3048f6:	1c19      	adds	r1, r3, #0
  3048f8:	1c28      	adds	r0, r5, #0
  3048fa:	4698      	mov	r8, r3
  3048fc:	f7c4 fbb8 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  304900:	2301      	movs	r3, #1
  304902:	9301      	str	r3, [sp, #4]
  304904:	783b      	ldrb	r3, [r7, #0]
  304906:	2b00      	cmp	r3, #0
  304908:	d110      	bne.n	30492c <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0xbc>
  30490a:	1c22      	adds	r2, r4, #0
  30490c:	4643      	mov	r3, r8
  30490e:	320f      	adds	r2, #15
  304910:	7810      	ldrb	r0, [r2, #0]
  304912:	7819      	ldrb	r1, [r3, #0]
  304914:	4041      	eors	r1, r0
  304916:	7019      	strb	r1, [r3, #0]
  304918:	7810      	ldrb	r0, [r2, #0]
  30491a:	4041      	eors	r1, r0
  30491c:	7011      	strb	r1, [r2, #0]
  30491e:	7818      	ldrb	r0, [r3, #0]
  304920:	3a01      	subs	r2, #1
  304922:	4041      	eors	r1, r0
  304924:	7019      	strb	r1, [r3, #0]
  304926:	3301      	adds	r3, #1
  304928:	4293      	cmp	r3, r2
  30492a:	d3f1      	bcc.n	304910 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0xa0>
  30492c:	6920      	ldr	r0, [r4, #16]
  30492e:	2800      	cmp	r0, #0
  304930:	d001      	beq.n	304936 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0xc6>
  304932:	f77c fd71 	bl	281418 <_ZdaPv>
  304936:	68e0      	ldr	r0, [r4, #12]
  304938:	4918      	ldr	r1, [pc, #96]	(30499c <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x12c>)
  30493a:	4a19      	ldr	r2, [pc, #100]	(3049a0 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x130>)
  30493c:	2302      	movs	r3, #2
  30493e:	1871      	adds	r1, r6, r1
  304940:	3001      	adds	r0, #1
  304942:	f77c fded 	bl	281520 <_Z11CustomAllocjPKcii>
  304946:	68e2      	ldr	r2, [r4, #12]
  304948:	1c01      	adds	r1, r0, #0
  30494a:	6120      	str	r0, [r4, #16]
  30494c:	2300      	movs	r3, #0
  30494e:	1c28      	adds	r0, r5, #0
  304950:	f77c ff9a 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304954:	68e3      	ldr	r3, [r4, #12]
  304956:	6922      	ldr	r2, [r4, #16]
  304958:	1c26      	adds	r6, r4, #0
  30495a:	2100      	movs	r1, #0
  30495c:	3614      	adds	r6, #20
  30495e:	54d1      	strb	r1, [r2, r3]
  304960:	1c28      	adds	r0, r5, #0
  304962:	1c31      	adds	r1, r6, #0
  304964:	f7c4 fb7c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  304968:	2301      	movs	r3, #1
  30496a:	9301      	str	r3, [sp, #4]
  30496c:	783b      	ldrb	r3, [r7, #0]
  30496e:	2b00      	cmp	r3, #0
  304970:	d10e      	bne.n	304990 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x120>
  304972:	3417      	adds	r4, #23
  304974:	7822      	ldrb	r2, [r4, #0]
  304976:	7833      	ldrb	r3, [r6, #0]
  304978:	4053      	eors	r3, r2
  30497a:	7033      	strb	r3, [r6, #0]
  30497c:	7822      	ldrb	r2, [r4, #0]
  30497e:	4053      	eors	r3, r2
  304980:	7023      	strb	r3, [r4, #0]
  304982:	7832      	ldrb	r2, [r6, #0]
  304984:	3c01      	subs	r4, #1
  304986:	4053      	eors	r3, r2
  304988:	7033      	strb	r3, [r6, #0]
  30498a:	3601      	adds	r6, #1
  30498c:	42a6      	cmp	r6, r4
  30498e:	d3f1      	bcc.n	304974 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x104>
  304990:	b002      	add	sp, #8
  304992:	bc04      	pop	{r2}
  304994:	4690      	mov	r8, r2
  304996:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304998:	0036f2f2 	.word	0x0036f2f2
  30499c:	fff48c6c 	.word	0xfff48c6c
  3049a0:	00000816 	.word	0x00000816
