/* _ZN4Data14StoryWaitPhoto4readEP11IStreamBase
 * Data::StoryWaitPhoto::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65618
 * Address: 0x003068f5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitPhoto
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65618
 * Status: analysis listing
 */

003068f4 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase>:
  3068f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3068f6:	4647      	mov	r7, r8
  3068f8:	b480      	push	{r7}
  3068fa:	1d03      	adds	r3, r0, #4
  3068fc:	b082      	sub	sp, #8
  3068fe:	1c04      	adds	r4, r0, #0
  306900:	1c0e      	adds	r6, r1, #0
  306902:	1c08      	adds	r0, r1, #0
  306904:	1c19      	adds	r1, r3, #0
  306906:	4698      	mov	r8, r3
  306908:	f7c2 fbaa 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30690c:	2301      	movs	r3, #1
  30690e:	9301      	str	r3, [sp, #4]
  306910:	af01      	add	r7, sp, #4
  306912:	4d27      	ldr	r5, [pc, #156]	(3069b0 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0xbc>)
  306914:	783b      	ldrb	r3, [r7, #0]
  306916:	447d      	add	r5, pc
  306918:	2b00      	cmp	r3, #0
  30691a:	d10f      	bne.n	30693c <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0x48>
  30691c:	4643      	mov	r3, r8
  30691e:	1de2      	adds	r2, r4, #7
  306920:	7810      	ldrb	r0, [r2, #0]
  306922:	7819      	ldrb	r1, [r3, #0]
  306924:	4041      	eors	r1, r0
  306926:	7019      	strb	r1, [r3, #0]
  306928:	7810      	ldrb	r0, [r2, #0]
  30692a:	4041      	eors	r1, r0
  30692c:	7011      	strb	r1, [r2, #0]
  30692e:	7818      	ldrb	r0, [r3, #0]
  306930:	3a01      	subs	r2, #1
  306932:	4041      	eors	r1, r0
  306934:	7019      	strb	r1, [r3, #0]
  306936:	3301      	adds	r3, #1
  306938:	4293      	cmp	r3, r2
  30693a:	d3f1      	bcc.n	306920 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0x2c>
  30693c:	2308      	movs	r3, #8
  30693e:	191b      	adds	r3, r3, r4
  306940:	1c19      	adds	r1, r3, #0
  306942:	1c30      	adds	r0, r6, #0
  306944:	4698      	mov	r8, r3
  306946:	f7c2 fb93 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30694a:	2301      	movs	r3, #1
  30694c:	9301      	str	r3, [sp, #4]
  30694e:	783b      	ldrb	r3, [r7, #0]
  306950:	2b00      	cmp	r3, #0
  306952:	d110      	bne.n	306976 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0x82>
  306954:	1c22      	adds	r2, r4, #0
  306956:	4643      	mov	r3, r8
  306958:	320b      	adds	r2, #11
  30695a:	7810      	ldrb	r0, [r2, #0]
  30695c:	7819      	ldrb	r1, [r3, #0]
  30695e:	4041      	eors	r1, r0
  306960:	7019      	strb	r1, [r3, #0]
  306962:	7810      	ldrb	r0, [r2, #0]
  306964:	4041      	eors	r1, r0
  306966:	7011      	strb	r1, [r2, #0]
  306968:	7818      	ldrb	r0, [r3, #0]
  30696a:	3a01      	subs	r2, #1
  30696c:	4041      	eors	r1, r0
  30696e:	7019      	strb	r1, [r3, #0]
  306970:	3301      	adds	r3, #1
  306972:	4293      	cmp	r3, r2
  306974:	d3f1      	bcc.n	30695a <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0x66>
  306976:	68e0      	ldr	r0, [r4, #12]
  306978:	2800      	cmp	r0, #0
  30697a:	d001      	beq.n	306980 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0x8c>
  30697c:	f77a fd4c 	bl	281418 <_ZdaPv>
  306980:	68a0      	ldr	r0, [r4, #8]
  306982:	490c      	ldr	r1, [pc, #48]	(3069b4 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0xc0>)
  306984:	4a0c      	ldr	r2, [pc, #48]	(3069b8 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0xc4>)
  306986:	2302      	movs	r3, #2
  306988:	1869      	adds	r1, r5, r1
  30698a:	3001      	adds	r0, #1
  30698c:	f77a fdc8 	bl	281520 <_Z11CustomAllocjPKcii>
  306990:	68a2      	ldr	r2, [r4, #8]
  306992:	1c01      	adds	r1, r0, #0
  306994:	60e0      	str	r0, [r4, #12]
  306996:	2300      	movs	r3, #0
  306998:	1c30      	adds	r0, r6, #0
  30699a:	f77a ff75 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30699e:	68e2      	ldr	r2, [r4, #12]
  3069a0:	68a3      	ldr	r3, [r4, #8]
  3069a2:	2100      	movs	r1, #0
  3069a4:	b002      	add	sp, #8
  3069a6:	54d1      	strb	r1, [r2, r3]
  3069a8:	bc04      	pop	{r2}
  3069aa:	4690      	mov	r8, r2
  3069ac:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3069ae:	46c0      	nop			(mov r8, r8)
  3069b0:	0036d26e 	.word	0x0036d26e
  3069b4:	fff48c6c 	.word	0xfff48c6c
  3069b8:	00000a63 	.word	0x00000a63
