/* _ZN4Data12ActorSetAnim4readEP11IStreamBase
 * Data::ActorSetAnim::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53510
 * Address: 0x00300841  Size: 0x168
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetAnim
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53510
 * Status: analysis listing
 */

00300840 <_ZN4Data12ActorSetAnim4readEP11IStreamBase>:
  300840:	b5f0      	push	{r4, r5, r6, r7, lr}
  300842:	4647      	mov	r7, r8
  300844:	b480      	push	{r7}
  300846:	4b56      	ldr	r3, [pc, #344]	(3009a0 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x160>)
  300848:	1d04      	adds	r4, r0, #4
  30084a:	b082      	sub	sp, #8
  30084c:	1c05      	adds	r5, r0, #0
  30084e:	1c0e      	adds	r6, r1, #0
  300850:	1c08      	adds	r0, r1, #0
  300852:	1c21      	adds	r1, r4, #0
  300854:	4698      	mov	r8, r3
  300856:	f7c8 fc03 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30085a:	2301      	movs	r3, #1
  30085c:	9301      	str	r3, [sp, #4]
  30085e:	af01      	add	r7, sp, #4
  300860:	783b      	ldrb	r3, [r7, #0]
  300862:	44f8      	add	r8, pc
  300864:	2b00      	cmp	r3, #0
  300866:	d10e      	bne.n	300886 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x46>
  300868:	1deb      	adds	r3, r5, #7
  30086a:	7819      	ldrb	r1, [r3, #0]
  30086c:	7822      	ldrb	r2, [r4, #0]
  30086e:	404a      	eors	r2, r1
  300870:	7022      	strb	r2, [r4, #0]
  300872:	7819      	ldrb	r1, [r3, #0]
  300874:	404a      	eors	r2, r1
  300876:	701a      	strb	r2, [r3, #0]
  300878:	7821      	ldrb	r1, [r4, #0]
  30087a:	3b01      	subs	r3, #1
  30087c:	404a      	eors	r2, r1
  30087e:	7022      	strb	r2, [r4, #0]
  300880:	3401      	adds	r4, #1
  300882:	429c      	cmp	r4, r3
  300884:	d3f1      	bcc.n	30086a <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x2a>
  300886:	1c2c      	adds	r4, r5, #0
  300888:	3408      	adds	r4, #8
  30088a:	1c30      	adds	r0, r6, #0
  30088c:	1c21      	adds	r1, r4, #0
  30088e:	f7c8 fbe7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300892:	2301      	movs	r3, #1
  300894:	9301      	str	r3, [sp, #4]
  300896:	783b      	ldrb	r3, [r7, #0]
  300898:	2b00      	cmp	r3, #0
  30089a:	d10f      	bne.n	3008bc <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x7c>
  30089c:	1c2b      	adds	r3, r5, #0
  30089e:	330b      	adds	r3, #11
  3008a0:	7819      	ldrb	r1, [r3, #0]
  3008a2:	7822      	ldrb	r2, [r4, #0]
  3008a4:	404a      	eors	r2, r1
  3008a6:	7022      	strb	r2, [r4, #0]
  3008a8:	7819      	ldrb	r1, [r3, #0]
  3008aa:	404a      	eors	r2, r1
  3008ac:	701a      	strb	r2, [r3, #0]
  3008ae:	7821      	ldrb	r1, [r4, #0]
  3008b0:	3b01      	subs	r3, #1
  3008b2:	404a      	eors	r2, r1
  3008b4:	7022      	strb	r2, [r4, #0]
  3008b6:	3401      	adds	r4, #1
  3008b8:	429c      	cmp	r4, r3
  3008ba:	d3f1      	bcc.n	3008a0 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x60>
  3008bc:	1c2c      	adds	r4, r5, #0
  3008be:	340c      	adds	r4, #12
  3008c0:	1c30      	adds	r0, r6, #0
  3008c2:	1c21      	adds	r1, r4, #0
  3008c4:	f7c8 fbcc 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3008c8:	2301      	movs	r3, #1
  3008ca:	9301      	str	r3, [sp, #4]
  3008cc:	783b      	ldrb	r3, [r7, #0]
  3008ce:	2b00      	cmp	r3, #0
  3008d0:	d10f      	bne.n	3008f2 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0xb2>
  3008d2:	1c2b      	adds	r3, r5, #0
  3008d4:	330f      	adds	r3, #15
  3008d6:	7819      	ldrb	r1, [r3, #0]
  3008d8:	7822      	ldrb	r2, [r4, #0]
  3008da:	404a      	eors	r2, r1
  3008dc:	7022      	strb	r2, [r4, #0]
  3008de:	7819      	ldrb	r1, [r3, #0]
  3008e0:	404a      	eors	r2, r1
  3008e2:	701a      	strb	r2, [r3, #0]
  3008e4:	7821      	ldrb	r1, [r4, #0]
  3008e6:	3b01      	subs	r3, #1
  3008e8:	404a      	eors	r2, r1
  3008ea:	7022      	strb	r2, [r4, #0]
  3008ec:	3401      	adds	r4, #1
  3008ee:	429c      	cmp	r4, r3
  3008f0:	d3f1      	bcc.n	3008d6 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x96>
  3008f2:	6833      	ldr	r3, [r6, #0]
  3008f4:	1c2c      	adds	r4, r5, #0
  3008f6:	3410      	adds	r4, #16
  3008f8:	695b      	ldr	r3, [r3, #20]
  3008fa:	1c30      	adds	r0, r6, #0
  3008fc:	1c21      	adds	r1, r4, #0
  3008fe:	469c      	mov	ip, r3
  300900:	2204      	movs	r2, #4
  300902:	2300      	movs	r3, #0
  300904:	47e0      	blx	ip
  300906:	2301      	movs	r3, #1
  300908:	9301      	str	r3, [sp, #4]
  30090a:	783b      	ldrb	r3, [r7, #0]
  30090c:	2b00      	cmp	r3, #0
  30090e:	d10f      	bne.n	300930 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0xf0>
  300910:	1c2b      	adds	r3, r5, #0
  300912:	3313      	adds	r3, #19
  300914:	7819      	ldrb	r1, [r3, #0]
  300916:	7822      	ldrb	r2, [r4, #0]
  300918:	404a      	eors	r2, r1
  30091a:	7022      	strb	r2, [r4, #0]
  30091c:	7819      	ldrb	r1, [r3, #0]
  30091e:	404a      	eors	r2, r1
  300920:	701a      	strb	r2, [r3, #0]
  300922:	7821      	ldrb	r1, [r4, #0]
  300924:	3b01      	subs	r3, #1
  300926:	404a      	eors	r2, r1
  300928:	7022      	strb	r2, [r4, #0]
  30092a:	3401      	adds	r4, #1
  30092c:	429c      	cmp	r4, r3
  30092e:	d3f1      	bcc.n	300914 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0xd4>
  300930:	1c2c      	adds	r4, r5, #0
  300932:	3414      	adds	r4, #20
  300934:	1c30      	adds	r0, r6, #0
  300936:	1c21      	adds	r1, r4, #0
  300938:	f7c8 fb9a 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30093c:	2301      	movs	r3, #1
  30093e:	9301      	str	r3, [sp, #4]
  300940:	783b      	ldrb	r3, [r7, #0]
  300942:	2b00      	cmp	r3, #0
  300944:	d10f      	bne.n	300966 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x126>
  300946:	1c2b      	adds	r3, r5, #0
  300948:	3317      	adds	r3, #23
  30094a:	7819      	ldrb	r1, [r3, #0]
  30094c:	7822      	ldrb	r2, [r4, #0]
  30094e:	404a      	eors	r2, r1
  300950:	7022      	strb	r2, [r4, #0]
  300952:	7819      	ldrb	r1, [r3, #0]
  300954:	404a      	eors	r2, r1
  300956:	701a      	strb	r2, [r3, #0]
  300958:	7821      	ldrb	r1, [r4, #0]
  30095a:	3b01      	subs	r3, #1
  30095c:	404a      	eors	r2, r1
  30095e:	7022      	strb	r2, [r4, #0]
  300960:	3401      	adds	r4, #1
  300962:	429c      	cmp	r4, r3
  300964:	d3f1      	bcc.n	30094a <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x10a>
  300966:	69a8      	ldr	r0, [r5, #24]
  300968:	2800      	cmp	r0, #0
  30096a:	d001      	beq.n	300970 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x130>
  30096c:	f780 fd54 	bl	281418 <_ZdaPv>
  300970:	6968      	ldr	r0, [r5, #20]
  300972:	490c      	ldr	r1, [pc, #48]	(3009a4 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0x164>)
  300974:	22e2      	movs	r2, #226
  300976:	0092      	lsls	r2, r2, #2
  300978:	4441      	add	r1, r8
  30097a:	2302      	movs	r3, #2
  30097c:	3001      	adds	r0, #1
  30097e:	f780 fdcf 	bl	281520 <_Z11CustomAllocjPKcii>
  300982:	696a      	ldr	r2, [r5, #20]
  300984:	61a8      	str	r0, [r5, #24]
  300986:	1c01      	adds	r1, r0, #0
  300988:	2300      	movs	r3, #0
  30098a:	1c30      	adds	r0, r6, #0
  30098c:	f780 ff7c 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  300990:	69aa      	ldr	r2, [r5, #24]
  300992:	696b      	ldr	r3, [r5, #20]
  300994:	2100      	movs	r1, #0
  300996:	b002      	add	sp, #8
  300998:	54d1      	strb	r1, [r2, r3]
  30099a:	bc04      	pop	{r2}
  30099c:	4690      	mov	r8, r2
  30099e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3009a0:	00373322 	.word	0x00373322
  3009a4:	fff48c6c 	.word	0xfff48c6c
