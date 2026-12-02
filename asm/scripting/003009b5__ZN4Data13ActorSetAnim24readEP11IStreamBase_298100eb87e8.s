/* _ZN4Data13ActorSetAnim24readEP11IStreamBase
 * Data::ActorSetAnim2::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53440
 * Address: 0x003009b5  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetAnim2
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53440
 * Status: analysis listing
 */

003009b4 <_ZN4Data13ActorSetAnim24readEP11IStreamBase>:
  3009b4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3009b6:	4647      	mov	r7, r8
  3009b8:	b480      	push	{r7}
  3009ba:	1d03      	adds	r3, r0, #4
  3009bc:	b082      	sub	sp, #8
  3009be:	1c04      	adds	r4, r0, #0
  3009c0:	1c0d      	adds	r5, r1, #0
  3009c2:	1c08      	adds	r0, r1, #0
  3009c4:	1c19      	adds	r1, r3, #0
  3009c6:	4698      	mov	r8, r3
  3009c8:	f7c8 fb4a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3009cc:	2301      	movs	r3, #1
  3009ce:	9301      	str	r3, [sp, #4]
  3009d0:	af01      	add	r7, sp, #4
  3009d2:	4e44      	ldr	r6, [pc, #272]	(300ae4 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x130>)
  3009d4:	783b      	ldrb	r3, [r7, #0]
  3009d6:	447e      	add	r6, pc
  3009d8:	2b00      	cmp	r3, #0
  3009da:	d10f      	bne.n	3009fc <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x48>
  3009dc:	4643      	mov	r3, r8
  3009de:	1de2      	adds	r2, r4, #7
  3009e0:	7810      	ldrb	r0, [r2, #0]
  3009e2:	7819      	ldrb	r1, [r3, #0]
  3009e4:	4041      	eors	r1, r0
  3009e6:	7019      	strb	r1, [r3, #0]
  3009e8:	7810      	ldrb	r0, [r2, #0]
  3009ea:	4041      	eors	r1, r0
  3009ec:	7011      	strb	r1, [r2, #0]
  3009ee:	7818      	ldrb	r0, [r3, #0]
  3009f0:	3a01      	subs	r2, #1
  3009f2:	4041      	eors	r1, r0
  3009f4:	7019      	strb	r1, [r3, #0]
  3009f6:	3301      	adds	r3, #1
  3009f8:	4293      	cmp	r3, r2
  3009fa:	d3f1      	bcc.n	3009e0 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x2c>
  3009fc:	2308      	movs	r3, #8
  3009fe:	191b      	adds	r3, r3, r4
  300a00:	1c19      	adds	r1, r3, #0
  300a02:	1c28      	adds	r0, r5, #0
  300a04:	4698      	mov	r8, r3
  300a06:	f7c8 fb2b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300a0a:	2301      	movs	r3, #1
  300a0c:	9301      	str	r3, [sp, #4]
  300a0e:	783b      	ldrb	r3, [r7, #0]
  300a10:	2b00      	cmp	r3, #0
  300a12:	d110      	bne.n	300a36 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x82>
  300a14:	1c22      	adds	r2, r4, #0
  300a16:	4643      	mov	r3, r8
  300a18:	320b      	adds	r2, #11
  300a1a:	7810      	ldrb	r0, [r2, #0]
  300a1c:	7819      	ldrb	r1, [r3, #0]
  300a1e:	4041      	eors	r1, r0
  300a20:	7019      	strb	r1, [r3, #0]
  300a22:	7810      	ldrb	r0, [r2, #0]
  300a24:	4041      	eors	r1, r0
  300a26:	7011      	strb	r1, [r2, #0]
  300a28:	7818      	ldrb	r0, [r3, #0]
  300a2a:	3a01      	subs	r2, #1
  300a2c:	4041      	eors	r1, r0
  300a2e:	7019      	strb	r1, [r3, #0]
  300a30:	3301      	adds	r3, #1
  300a32:	4293      	cmp	r3, r2
  300a34:	d3f1      	bcc.n	300a1a <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x66>
  300a36:	230c      	movs	r3, #12
  300a38:	191b      	adds	r3, r3, r4
  300a3a:	1c19      	adds	r1, r3, #0
  300a3c:	1c28      	adds	r0, r5, #0
  300a3e:	4698      	mov	r8, r3
  300a40:	f7c8 fb0e 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300a44:	2301      	movs	r3, #1
  300a46:	9301      	str	r3, [sp, #4]
  300a48:	783b      	ldrb	r3, [r7, #0]
  300a4a:	2b00      	cmp	r3, #0
  300a4c:	d110      	bne.n	300a70 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0xbc>
  300a4e:	1c22      	adds	r2, r4, #0
  300a50:	4643      	mov	r3, r8
  300a52:	320f      	adds	r2, #15
  300a54:	7810      	ldrb	r0, [r2, #0]
  300a56:	7819      	ldrb	r1, [r3, #0]
  300a58:	4041      	eors	r1, r0
  300a5a:	7019      	strb	r1, [r3, #0]
  300a5c:	7810      	ldrb	r0, [r2, #0]
  300a5e:	4041      	eors	r1, r0
  300a60:	7011      	strb	r1, [r2, #0]
  300a62:	7818      	ldrb	r0, [r3, #0]
  300a64:	3a01      	subs	r2, #1
  300a66:	4041      	eors	r1, r0
  300a68:	7019      	strb	r1, [r3, #0]
  300a6a:	3301      	adds	r3, #1
  300a6c:	4293      	cmp	r3, r2
  300a6e:	d3f1      	bcc.n	300a54 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0xa0>
  300a70:	2310      	movs	r3, #16
  300a72:	191b      	adds	r3, r3, r4
  300a74:	1c19      	adds	r1, r3, #0
  300a76:	1c28      	adds	r0, r5, #0
  300a78:	4698      	mov	r8, r3
  300a7a:	f7c8 faf9 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300a7e:	2301      	movs	r3, #1
  300a80:	9301      	str	r3, [sp, #4]
  300a82:	783b      	ldrb	r3, [r7, #0]
  300a84:	2b00      	cmp	r3, #0
  300a86:	d110      	bne.n	300aaa <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0xf6>
  300a88:	1c22      	adds	r2, r4, #0
  300a8a:	4643      	mov	r3, r8
  300a8c:	3213      	adds	r2, #19
  300a8e:	7810      	ldrb	r0, [r2, #0]
  300a90:	7819      	ldrb	r1, [r3, #0]
  300a92:	4041      	eors	r1, r0
  300a94:	7019      	strb	r1, [r3, #0]
  300a96:	7810      	ldrb	r0, [r2, #0]
  300a98:	4041      	eors	r1, r0
  300a9a:	7011      	strb	r1, [r2, #0]
  300a9c:	7818      	ldrb	r0, [r3, #0]
  300a9e:	3a01      	subs	r2, #1
  300aa0:	4041      	eors	r1, r0
  300aa2:	7019      	strb	r1, [r3, #0]
  300aa4:	3301      	adds	r3, #1
  300aa6:	4293      	cmp	r3, r2
  300aa8:	d3f1      	bcc.n	300a8e <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0xda>
  300aaa:	6960      	ldr	r0, [r4, #20]
  300aac:	2800      	cmp	r0, #0
  300aae:	d001      	beq.n	300ab4 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x100>
  300ab0:	f780 fcb2 	bl	281418 <_ZdaPv>
  300ab4:	6920      	ldr	r0, [r4, #16]
  300ab6:	490c      	ldr	r1, [pc, #48]	(300ae8 <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x134>)
  300ab8:	4a0c      	ldr	r2, [pc, #48]	(300aec <_ZN4Data13ActorSetAnim24readEP11IStreamBase+0x138>)
  300aba:	2302      	movs	r3, #2
  300abc:	1871      	adds	r1, r6, r1
  300abe:	3001      	adds	r0, #1
  300ac0:	f780 fd2e 	bl	281520 <_Z11CustomAllocjPKcii>
  300ac4:	6922      	ldr	r2, [r4, #16]
  300ac6:	1c01      	adds	r1, r0, #0
  300ac8:	6160      	str	r0, [r4, #20]
  300aca:	2300      	movs	r3, #0
  300acc:	1c28      	adds	r0, r5, #0
  300ace:	f780 fedb 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  300ad2:	6962      	ldr	r2, [r4, #20]
  300ad4:	6923      	ldr	r3, [r4, #16]
  300ad6:	2100      	movs	r1, #0
  300ad8:	b002      	add	sp, #8
  300ada:	54d1      	strb	r1, [r2, r3]
  300adc:	bc04      	pop	{r2}
  300ade:	4690      	mov	r8, r2
  300ae0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  300ae2:	46c0      	nop			(mov r8, r8)
  300ae4:	003731ae 	.word	0x003731ae
  300ae8:	fff48c6c 	.word	0xfff48c6c
  300aec:	000003a1 	.word	0x000003a1
