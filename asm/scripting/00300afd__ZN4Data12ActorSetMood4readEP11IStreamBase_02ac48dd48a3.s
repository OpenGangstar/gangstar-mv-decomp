/* _ZN4Data12ActorSetMood4readEP11IStreamBase
 * Data::ActorSetMood::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51659
 * Address: 0x00300afd  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetMood
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51659
 * Status: analysis listing
 */

00300afc <_ZN4Data12ActorSetMood4readEP11IStreamBase>:
  300afc:	b5f0      	push	{r4, r5, r6, r7, lr}
  300afe:	4647      	mov	r7, r8
  300b00:	b480      	push	{r7}
  300b02:	1d03      	adds	r3, r0, #4
  300b04:	b082      	sub	sp, #8
  300b06:	1c04      	adds	r4, r0, #0
  300b08:	1c0d      	adds	r5, r1, #0
  300b0a:	1c08      	adds	r0, r1, #0
  300b0c:	1c19      	adds	r1, r3, #0
  300b0e:	4698      	mov	r8, r3
  300b10:	f7c8 faa6 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300b14:	2301      	movs	r3, #1
  300b16:	9301      	str	r3, [sp, #4]
  300b18:	af01      	add	r7, sp, #4
  300b1a:	4e35      	ldr	r6, [pc, #212]	(300bf0 <_ZN4Data12ActorSetMood4readEP11IStreamBase+0xf4>)
  300b1c:	783b      	ldrb	r3, [r7, #0]
  300b1e:	447e      	add	r6, pc
  300b20:	2b00      	cmp	r3, #0
  300b22:	d10f      	bne.n	300b44 <_ZN4Data12ActorSetMood4readEP11IStreamBase+0x48>
  300b24:	4643      	mov	r3, r8
  300b26:	1de2      	adds	r2, r4, #7
  300b28:	7810      	ldrb	r0, [r2, #0]
  300b2a:	7819      	ldrb	r1, [r3, #0]
  300b2c:	4041      	eors	r1, r0
  300b2e:	7019      	strb	r1, [r3, #0]
  300b30:	7810      	ldrb	r0, [r2, #0]
  300b32:	4041      	eors	r1, r0
  300b34:	7011      	strb	r1, [r2, #0]
  300b36:	7818      	ldrb	r0, [r3, #0]
  300b38:	3a01      	subs	r2, #1
  300b3a:	4041      	eors	r1, r0
  300b3c:	7019      	strb	r1, [r3, #0]
  300b3e:	3301      	adds	r3, #1
  300b40:	4293      	cmp	r3, r2
  300b42:	d3f1      	bcc.n	300b28 <_ZN4Data12ActorSetMood4readEP11IStreamBase+0x2c>
  300b44:	2308      	movs	r3, #8
  300b46:	191b      	adds	r3, r3, r4
  300b48:	1c19      	adds	r1, r3, #0
  300b4a:	1c28      	adds	r0, r5, #0
  300b4c:	4698      	mov	r8, r3
  300b4e:	f7c8 fa87 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300b52:	2301      	movs	r3, #1
  300b54:	9301      	str	r3, [sp, #4]
  300b56:	783b      	ldrb	r3, [r7, #0]
  300b58:	2b00      	cmp	r3, #0
  300b5a:	d110      	bne.n	300b7e <_ZN4Data12ActorSetMood4readEP11IStreamBase+0x82>
  300b5c:	1c22      	adds	r2, r4, #0
  300b5e:	4643      	mov	r3, r8
  300b60:	320b      	adds	r2, #11
  300b62:	7810      	ldrb	r0, [r2, #0]
  300b64:	7819      	ldrb	r1, [r3, #0]
  300b66:	4041      	eors	r1, r0
  300b68:	7019      	strb	r1, [r3, #0]
  300b6a:	7810      	ldrb	r0, [r2, #0]
  300b6c:	4041      	eors	r1, r0
  300b6e:	7011      	strb	r1, [r2, #0]
  300b70:	7818      	ldrb	r0, [r3, #0]
  300b72:	3a01      	subs	r2, #1
  300b74:	4041      	eors	r1, r0
  300b76:	7019      	strb	r1, [r3, #0]
  300b78:	3301      	adds	r3, #1
  300b7a:	4293      	cmp	r3, r2
  300b7c:	d3f1      	bcc.n	300b62 <_ZN4Data12ActorSetMood4readEP11IStreamBase+0x66>
  300b7e:	230c      	movs	r3, #12
  300b80:	191b      	adds	r3, r3, r4
  300b82:	1c19      	adds	r1, r3, #0
  300b84:	1c28      	adds	r0, r5, #0
  300b86:	4698      	mov	r8, r3
  300b88:	f7c8 fa72 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300b8c:	2301      	movs	r3, #1
  300b8e:	9301      	str	r3, [sp, #4]
  300b90:	783b      	ldrb	r3, [r7, #0]
  300b92:	2b00      	cmp	r3, #0
  300b94:	d110      	bne.n	300bb8 <_ZN4Data12ActorSetMood4readEP11IStreamBase+0xbc>
  300b96:	1c22      	adds	r2, r4, #0
  300b98:	4643      	mov	r3, r8
  300b9a:	320f      	adds	r2, #15
  300b9c:	7810      	ldrb	r0, [r2, #0]
  300b9e:	7819      	ldrb	r1, [r3, #0]
  300ba0:	4041      	eors	r1, r0
  300ba2:	7019      	strb	r1, [r3, #0]
  300ba4:	7810      	ldrb	r0, [r2, #0]
  300ba6:	4041      	eors	r1, r0
  300ba8:	7011      	strb	r1, [r2, #0]
  300baa:	7818      	ldrb	r0, [r3, #0]
  300bac:	3a01      	subs	r2, #1
  300bae:	4041      	eors	r1, r0
  300bb0:	7019      	strb	r1, [r3, #0]
  300bb2:	3301      	adds	r3, #1
  300bb4:	4293      	cmp	r3, r2
  300bb6:	d3f1      	bcc.n	300b9c <_ZN4Data12ActorSetMood4readEP11IStreamBase+0xa0>
  300bb8:	6920      	ldr	r0, [r4, #16]
  300bba:	2800      	cmp	r0, #0
  300bbc:	d001      	beq.n	300bc2 <_ZN4Data12ActorSetMood4readEP11IStreamBase+0xc6>
  300bbe:	f780 fc2b 	bl	281418 <_ZdaPv>
  300bc2:	68e0      	ldr	r0, [r4, #12]
  300bc4:	490b      	ldr	r1, [pc, #44]	(300bf4 <_ZN4Data12ActorSetMood4readEP11IStreamBase+0xf8>)
  300bc6:	4a0c      	ldr	r2, [pc, #48]	(300bf8 <_ZN4Data12ActorSetMood4readEP11IStreamBase+0xfc>)
  300bc8:	2302      	movs	r3, #2
  300bca:	1871      	adds	r1, r6, r1
  300bcc:	3001      	adds	r0, #1
  300bce:	f780 fca7 	bl	281520 <_Z11CustomAllocjPKcii>
  300bd2:	68e2      	ldr	r2, [r4, #12]
  300bd4:	1c01      	adds	r1, r0, #0
  300bd6:	6120      	str	r0, [r4, #16]
  300bd8:	2300      	movs	r3, #0
  300bda:	1c28      	adds	r0, r5, #0
  300bdc:	f780 fe54 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  300be0:	6922      	ldr	r2, [r4, #16]
  300be2:	68e3      	ldr	r3, [r4, #12]
  300be4:	2100      	movs	r1, #0
  300be6:	b002      	add	sp, #8
  300be8:	54d1      	strb	r1, [r2, r3]
  300bea:	bc04      	pop	{r2}
  300bec:	4690      	mov	r8, r2
  300bee:	bdf0      	pop	{r4, r5, r6, r7, pc}
  300bf0:	00373066 	.word	0x00373066
  300bf4:	fff48c6c 	.word	0xfff48c6c
  300bf8:	000003b6 	.word	0x000003b6
