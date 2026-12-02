/* _ZN4Data17ObjectApplyDamage4readEP11IStreamBase
 * Data::ObjectApplyDamage::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67656
 * Address: 0x00305831  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectApplyDamage
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67656
 * Status: analysis listing
 */

00305830 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase>:
  305830:	b5f0      	push	{r4, r5, r6, r7, lr}
  305832:	4647      	mov	r7, r8
  305834:	b480      	push	{r7}
  305836:	1d03      	adds	r3, r0, #4
  305838:	b082      	sub	sp, #8
  30583a:	1c04      	adds	r4, r0, #0
  30583c:	1c0d      	adds	r5, r1, #0
  30583e:	1c08      	adds	r0, r1, #0
  305840:	1c19      	adds	r1, r3, #0
  305842:	4698      	mov	r8, r3
  305844:	f7c3 fc0c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305848:	2301      	movs	r3, #1
  30584a:	9301      	str	r3, [sp, #4]
  30584c:	af01      	add	r7, sp, #4
  30584e:	4e44      	ldr	r6, [pc, #272]	(305960 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x130>)
  305850:	783b      	ldrb	r3, [r7, #0]
  305852:	447e      	add	r6, pc
  305854:	2b00      	cmp	r3, #0
  305856:	d10f      	bne.n	305878 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x48>
  305858:	4643      	mov	r3, r8
  30585a:	1de2      	adds	r2, r4, #7
  30585c:	7810      	ldrb	r0, [r2, #0]
  30585e:	7819      	ldrb	r1, [r3, #0]
  305860:	4041      	eors	r1, r0
  305862:	7019      	strb	r1, [r3, #0]
  305864:	7810      	ldrb	r0, [r2, #0]
  305866:	4041      	eors	r1, r0
  305868:	7011      	strb	r1, [r2, #0]
  30586a:	7818      	ldrb	r0, [r3, #0]
  30586c:	3a01      	subs	r2, #1
  30586e:	4041      	eors	r1, r0
  305870:	7019      	strb	r1, [r3, #0]
  305872:	3301      	adds	r3, #1
  305874:	4293      	cmp	r3, r2
  305876:	d3f1      	bcc.n	30585c <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x2c>
  305878:	2308      	movs	r3, #8
  30587a:	191b      	adds	r3, r3, r4
  30587c:	1c19      	adds	r1, r3, #0
  30587e:	1c28      	adds	r0, r5, #0
  305880:	4698      	mov	r8, r3
  305882:	f7c3 fbed 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305886:	2301      	movs	r3, #1
  305888:	9301      	str	r3, [sp, #4]
  30588a:	783b      	ldrb	r3, [r7, #0]
  30588c:	2b00      	cmp	r3, #0
  30588e:	d110      	bne.n	3058b2 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x82>
  305890:	1c22      	adds	r2, r4, #0
  305892:	4643      	mov	r3, r8
  305894:	320b      	adds	r2, #11
  305896:	7810      	ldrb	r0, [r2, #0]
  305898:	7819      	ldrb	r1, [r3, #0]
  30589a:	4041      	eors	r1, r0
  30589c:	7019      	strb	r1, [r3, #0]
  30589e:	7810      	ldrb	r0, [r2, #0]
  3058a0:	4041      	eors	r1, r0
  3058a2:	7011      	strb	r1, [r2, #0]
  3058a4:	7818      	ldrb	r0, [r3, #0]
  3058a6:	3a01      	subs	r2, #1
  3058a8:	4041      	eors	r1, r0
  3058aa:	7019      	strb	r1, [r3, #0]
  3058ac:	3301      	adds	r3, #1
  3058ae:	4293      	cmp	r3, r2
  3058b0:	d3f1      	bcc.n	305896 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x66>
  3058b2:	230c      	movs	r3, #12
  3058b4:	191b      	adds	r3, r3, r4
  3058b6:	1c19      	adds	r1, r3, #0
  3058b8:	1c28      	adds	r0, r5, #0
  3058ba:	4698      	mov	r8, r3
  3058bc:	f7c3 fbd0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3058c0:	2301      	movs	r3, #1
  3058c2:	9301      	str	r3, [sp, #4]
  3058c4:	783b      	ldrb	r3, [r7, #0]
  3058c6:	2b00      	cmp	r3, #0
  3058c8:	d110      	bne.n	3058ec <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0xbc>
  3058ca:	1c22      	adds	r2, r4, #0
  3058cc:	4643      	mov	r3, r8
  3058ce:	320f      	adds	r2, #15
  3058d0:	7810      	ldrb	r0, [r2, #0]
  3058d2:	7819      	ldrb	r1, [r3, #0]
  3058d4:	4041      	eors	r1, r0
  3058d6:	7019      	strb	r1, [r3, #0]
  3058d8:	7810      	ldrb	r0, [r2, #0]
  3058da:	4041      	eors	r1, r0
  3058dc:	7011      	strb	r1, [r2, #0]
  3058de:	7818      	ldrb	r0, [r3, #0]
  3058e0:	3a01      	subs	r2, #1
  3058e2:	4041      	eors	r1, r0
  3058e4:	7019      	strb	r1, [r3, #0]
  3058e6:	3301      	adds	r3, #1
  3058e8:	4293      	cmp	r3, r2
  3058ea:	d3f1      	bcc.n	3058d0 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0xa0>
  3058ec:	2310      	movs	r3, #16
  3058ee:	191b      	adds	r3, r3, r4
  3058f0:	1c19      	adds	r1, r3, #0
  3058f2:	1c28      	adds	r0, r5, #0
  3058f4:	4698      	mov	r8, r3
  3058f6:	f7c3 fbbb 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3058fa:	2301      	movs	r3, #1
  3058fc:	9301      	str	r3, [sp, #4]
  3058fe:	783b      	ldrb	r3, [r7, #0]
  305900:	2b00      	cmp	r3, #0
  305902:	d110      	bne.n	305926 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0xf6>
  305904:	1c22      	adds	r2, r4, #0
  305906:	4643      	mov	r3, r8
  305908:	3213      	adds	r2, #19
  30590a:	7810      	ldrb	r0, [r2, #0]
  30590c:	7819      	ldrb	r1, [r3, #0]
  30590e:	4041      	eors	r1, r0
  305910:	7019      	strb	r1, [r3, #0]
  305912:	7810      	ldrb	r0, [r2, #0]
  305914:	4041      	eors	r1, r0
  305916:	7011      	strb	r1, [r2, #0]
  305918:	7818      	ldrb	r0, [r3, #0]
  30591a:	3a01      	subs	r2, #1
  30591c:	4041      	eors	r1, r0
  30591e:	7019      	strb	r1, [r3, #0]
  305920:	3301      	adds	r3, #1
  305922:	4293      	cmp	r3, r2
  305924:	d3f1      	bcc.n	30590a <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0xda>
  305926:	6960      	ldr	r0, [r4, #20]
  305928:	2800      	cmp	r0, #0
  30592a:	d001      	beq.n	305930 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x100>
  30592c:	f77b fd74 	bl	281418 <_ZdaPv>
  305930:	6920      	ldr	r0, [r4, #16]
  305932:	490c      	ldr	r1, [pc, #48]	(305964 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x134>)
  305934:	4a0c      	ldr	r2, [pc, #48]	(305968 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x138>)
  305936:	2302      	movs	r3, #2
  305938:	1871      	adds	r1, r6, r1
  30593a:	3001      	adds	r0, #1
  30593c:	f77b fdf0 	bl	281520 <_Z11CustomAllocjPKcii>
  305940:	6922      	ldr	r2, [r4, #16]
  305942:	1c01      	adds	r1, r0, #0
  305944:	6160      	str	r0, [r4, #20]
  305946:	2300      	movs	r3, #0
  305948:	1c28      	adds	r0, r5, #0
  30594a:	f77b ff9d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30594e:	6962      	ldr	r2, [r4, #20]
  305950:	6923      	ldr	r3, [r4, #16]
  305952:	2100      	movs	r1, #0
  305954:	b002      	add	sp, #8
  305956:	54d1      	strb	r1, [r2, r3]
  305958:	bc04      	pop	{r2}
  30595a:	4690      	mov	r8, r2
  30595c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30595e:	46c0      	nop			(mov r8, r8)
  305960:	0036e332 	.word	0x0036e332
  305964:	fff48c6c 	.word	0xfff48c6c
  305968:	00000714 	.word	0x00000714
