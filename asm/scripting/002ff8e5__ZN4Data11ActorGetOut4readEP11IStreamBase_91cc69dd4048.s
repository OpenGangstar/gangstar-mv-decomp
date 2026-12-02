/* _ZN4Data11ActorGetOut4readEP11IStreamBase
 * Data::ActorGetOut::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59490
 * Address: 0x002ff8e5  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59490
 * Status: analysis listing
 */

002ff8e4 <_ZN4Data11ActorGetOut4readEP11IStreamBase>:
  2ff8e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff8e6:	4647      	mov	r7, r8
  2ff8e8:	b480      	push	{r7}
  2ff8ea:	1d03      	adds	r3, r0, #4
  2ff8ec:	b082      	sub	sp, #8
  2ff8ee:	1c04      	adds	r4, r0, #0
  2ff8f0:	1c0d      	adds	r5, r1, #0
  2ff8f2:	1c08      	adds	r0, r1, #0
  2ff8f4:	1c19      	adds	r1, r3, #0
  2ff8f6:	4698      	mov	r8, r3
  2ff8f8:	f7c9 fbb2 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff8fc:	2301      	movs	r3, #1
  2ff8fe:	9301      	str	r3, [sp, #4]
  2ff900:	af01      	add	r7, sp, #4
  2ff902:	4e29      	ldr	r6, [pc, #164]	(2ff9a8 <_ZN4Data11ActorGetOut4readEP11IStreamBase+0xc4>)
  2ff904:	783b      	ldrb	r3, [r7, #0]
  2ff906:	447e      	add	r6, pc
  2ff908:	2b00      	cmp	r3, #0
  2ff90a:	d10f      	bne.n	2ff92c <_ZN4Data11ActorGetOut4readEP11IStreamBase+0x48>
  2ff90c:	4643      	mov	r3, r8
  2ff90e:	1de2      	adds	r2, r4, #7
  2ff910:	7810      	ldrb	r0, [r2, #0]
  2ff912:	7819      	ldrb	r1, [r3, #0]
  2ff914:	4041      	eors	r1, r0
  2ff916:	7019      	strb	r1, [r3, #0]
  2ff918:	7810      	ldrb	r0, [r2, #0]
  2ff91a:	4041      	eors	r1, r0
  2ff91c:	7011      	strb	r1, [r2, #0]
  2ff91e:	7818      	ldrb	r0, [r3, #0]
  2ff920:	3a01      	subs	r2, #1
  2ff922:	4041      	eors	r1, r0
  2ff924:	7019      	strb	r1, [r3, #0]
  2ff926:	3301      	adds	r3, #1
  2ff928:	4293      	cmp	r3, r2
  2ff92a:	d3f1      	bcc.n	2ff910 <_ZN4Data11ActorGetOut4readEP11IStreamBase+0x2c>
  2ff92c:	1c21      	adds	r1, r4, #0
  2ff92e:	3108      	adds	r1, #8
  2ff930:	1c28      	adds	r0, r5, #0
  2ff932:	f7eb fca5 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2ff936:	230c      	movs	r3, #12
  2ff938:	191b      	adds	r3, r3, r4
  2ff93a:	1c19      	adds	r1, r3, #0
  2ff93c:	1c28      	adds	r0, r5, #0
  2ff93e:	4698      	mov	r8, r3
  2ff940:	f7c9 fb96 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff944:	2301      	movs	r3, #1
  2ff946:	9301      	str	r3, [sp, #4]
  2ff948:	783b      	ldrb	r3, [r7, #0]
  2ff94a:	2b00      	cmp	r3, #0
  2ff94c:	d110      	bne.n	2ff970 <_ZN4Data11ActorGetOut4readEP11IStreamBase+0x8c>
  2ff94e:	1c22      	adds	r2, r4, #0
  2ff950:	4643      	mov	r3, r8
  2ff952:	320f      	adds	r2, #15
  2ff954:	7810      	ldrb	r0, [r2, #0]
  2ff956:	7819      	ldrb	r1, [r3, #0]
  2ff958:	4041      	eors	r1, r0
  2ff95a:	7019      	strb	r1, [r3, #0]
  2ff95c:	7810      	ldrb	r0, [r2, #0]
  2ff95e:	4041      	eors	r1, r0
  2ff960:	7011      	strb	r1, [r2, #0]
  2ff962:	7818      	ldrb	r0, [r3, #0]
  2ff964:	3a01      	subs	r2, #1
  2ff966:	4041      	eors	r1, r0
  2ff968:	7019      	strb	r1, [r3, #0]
  2ff96a:	3301      	adds	r3, #1
  2ff96c:	4293      	cmp	r3, r2
  2ff96e:	d3f1      	bcc.n	2ff954 <_ZN4Data11ActorGetOut4readEP11IStreamBase+0x70>
  2ff970:	6920      	ldr	r0, [r4, #16]
  2ff972:	2800      	cmp	r0, #0
  2ff974:	d001      	beq.n	2ff97a <_ZN4Data11ActorGetOut4readEP11IStreamBase+0x96>
  2ff976:	f781 fd4f 	bl	281418 <_ZdaPv>
  2ff97a:	68e0      	ldr	r0, [r4, #12]
  2ff97c:	490b      	ldr	r1, [pc, #44]	(2ff9ac <_ZN4Data11ActorGetOut4readEP11IStreamBase+0xc8>)
  2ff97e:	4a0c      	ldr	r2, [pc, #48]	(2ff9b0 <_ZN4Data11ActorGetOut4readEP11IStreamBase+0xcc>)
  2ff980:	2302      	movs	r3, #2
  2ff982:	1871      	adds	r1, r6, r1
  2ff984:	3001      	adds	r0, #1
  2ff986:	f781 fdcb 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff98a:	68e2      	ldr	r2, [r4, #12]
  2ff98c:	1c01      	adds	r1, r0, #0
  2ff98e:	6120      	str	r0, [r4, #16]
  2ff990:	2300      	movs	r3, #0
  2ff992:	1c28      	adds	r0, r5, #0
  2ff994:	f781 ff78 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff998:	6922      	ldr	r2, [r4, #16]
  2ff99a:	68e3      	ldr	r3, [r4, #12]
  2ff99c:	2100      	movs	r1, #0
  2ff99e:	b002      	add	sp, #8
  2ff9a0:	54d1      	strb	r1, [r2, r3]
  2ff9a2:	bc04      	pop	{r2}
  2ff9a4:	4690      	mov	r8, r2
  2ff9a6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff9a8:	0037427e 	.word	0x0037427e
  2ff9ac:	fff48c6c 	.word	0xfff48c6c
  2ff9b0:	00000212 	.word	0x00000212
