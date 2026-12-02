/* _ZN4Data12ActorDriveTo4readEP11IStreamBase
 * Data::ActorDriveTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61464
 * Address: 0x002ffa9d  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61464
 * Status: analysis listing
 */

002ffa9c <_ZN4Data12ActorDriveTo4readEP11IStreamBase>:
  2ffa9c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ffa9e:	4657      	mov	r7, sl
  2ffaa0:	4646      	mov	r6, r8
  2ffaa2:	b4c0      	push	{r6, r7}
  2ffaa4:	1d03      	adds	r3, r0, #4
  2ffaa6:	b083      	sub	sp, #12
  2ffaa8:	1c04      	adds	r4, r0, #0
  2ffaaa:	1c0d      	adds	r5, r1, #0
  2ffaac:	1c08      	adds	r0, r1, #0
  2ffaae:	1c19      	adds	r1, r3, #0
  2ffab0:	4698      	mov	r8, r3
  2ffab2:	f7c9 fad5 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ffab6:	2301      	movs	r3, #1
  2ffab8:	9301      	str	r3, [sp, #4]
  2ffaba:	af01      	add	r7, sp, #4
  2ffabc:	4e43      	ldr	r6, [pc, #268]	(2ffbcc <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x130>)
  2ffabe:	783b      	ldrb	r3, [r7, #0]
  2ffac0:	447e      	add	r6, pc
  2ffac2:	2b00      	cmp	r3, #0
  2ffac4:	d10f      	bne.n	2ffae6 <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x4a>
  2ffac6:	4643      	mov	r3, r8
  2ffac8:	1de2      	adds	r2, r4, #7
  2ffaca:	7810      	ldrb	r0, [r2, #0]
  2ffacc:	7819      	ldrb	r1, [r3, #0]
  2fface:	4041      	eors	r1, r0
  2ffad0:	7019      	strb	r1, [r3, #0]
  2ffad2:	7810      	ldrb	r0, [r2, #0]
  2ffad4:	4041      	eors	r1, r0
  2ffad6:	7011      	strb	r1, [r2, #0]
  2ffad8:	7818      	ldrb	r0, [r3, #0]
  2ffada:	3a01      	subs	r2, #1
  2ffadc:	4041      	eors	r1, r0
  2ffade:	7019      	strb	r1, [r3, #0]
  2ffae0:	3301      	adds	r3, #1
  2ffae2:	4293      	cmp	r3, r2
  2ffae4:	d3f1      	bcc.n	2ffaca <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x2e>
  2ffae6:	2308      	movs	r3, #8
  2ffae8:	191b      	adds	r3, r3, r4
  2ffaea:	1c19      	adds	r1, r3, #0
  2ffaec:	1c28      	adds	r0, r5, #0
  2ffaee:	4698      	mov	r8, r3
  2ffaf0:	f7c9 fabe 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ffaf4:	2301      	movs	r3, #1
  2ffaf6:	9301      	str	r3, [sp, #4]
  2ffaf8:	783b      	ldrb	r3, [r7, #0]
  2ffafa:	2b00      	cmp	r3, #0
  2ffafc:	d110      	bne.n	2ffb20 <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x84>
  2ffafe:	1c22      	adds	r2, r4, #0
  2ffb00:	4643      	mov	r3, r8
  2ffb02:	320b      	adds	r2, #11
  2ffb04:	7810      	ldrb	r0, [r2, #0]
  2ffb06:	7819      	ldrb	r1, [r3, #0]
  2ffb08:	4041      	eors	r1, r0
  2ffb0a:	7019      	strb	r1, [r3, #0]
  2ffb0c:	7810      	ldrb	r0, [r2, #0]
  2ffb0e:	4041      	eors	r1, r0
  2ffb10:	7011      	strb	r1, [r2, #0]
  2ffb12:	7818      	ldrb	r0, [r3, #0]
  2ffb14:	3a01      	subs	r2, #1
  2ffb16:	4041      	eors	r1, r0
  2ffb18:	7019      	strb	r1, [r3, #0]
  2ffb1a:	3301      	adds	r3, #1
  2ffb1c:	4293      	cmp	r3, r2
  2ffb1e:	d3f1      	bcc.n	2ffb04 <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x68>
  2ffb20:	68e0      	ldr	r0, [r4, #12]
  2ffb22:	2800      	cmp	r0, #0
  2ffb24:	d001      	beq.n	2ffb2a <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x8e>
  2ffb26:	f781 fc77 	bl	281418 <_ZdaPv>
  2ffb2a:	4b29      	ldr	r3, [pc, #164]	(2ffbd0 <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x134>)
  2ffb2c:	68a0      	ldr	r0, [r4, #8]
  2ffb2e:	22a2      	movs	r2, #162
  2ffb30:	18f1      	adds	r1, r6, r3
  2ffb32:	0052      	lsls	r2, r2, #1
  2ffb34:	3001      	adds	r0, #1
  2ffb36:	4698      	mov	r8, r3
  2ffb38:	2302      	movs	r3, #2
  2ffb3a:	f781 fcf1 	bl	281520 <_Z11CustomAllocjPKcii>
  2ffb3e:	68a2      	ldr	r2, [r4, #8]
  2ffb40:	1c01      	adds	r1, r0, #0
  2ffb42:	60e0      	str	r0, [r4, #12]
  2ffb44:	2300      	movs	r3, #0
  2ffb46:	1c28      	adds	r0, r5, #0
  2ffb48:	f781 fe9e 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ffb4c:	68a3      	ldr	r3, [r4, #8]
  2ffb4e:	68e2      	ldr	r2, [r4, #12]
  2ffb50:	2100      	movs	r1, #0
  2ffb52:	1c28      	adds	r0, r5, #0
  2ffb54:	54d1      	strb	r1, [r2, r3]
  2ffb56:	2310      	movs	r3, #16
  2ffb58:	191b      	adds	r3, r3, r4
  2ffb5a:	1c19      	adds	r1, r3, #0
  2ffb5c:	469a      	mov	sl, r3
  2ffb5e:	f7c9 fa87 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ffb62:	2301      	movs	r3, #1
  2ffb64:	9301      	str	r3, [sp, #4]
  2ffb66:	783b      	ldrb	r3, [r7, #0]
  2ffb68:	2b00      	cmp	r3, #0
  2ffb6a:	d110      	bne.n	2ffb8e <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0xf2>
  2ffb6c:	1c22      	adds	r2, r4, #0
  2ffb6e:	4653      	mov	r3, sl
  2ffb70:	3213      	adds	r2, #19
  2ffb72:	7810      	ldrb	r0, [r2, #0]
  2ffb74:	7819      	ldrb	r1, [r3, #0]
  2ffb76:	4041      	eors	r1, r0
  2ffb78:	7019      	strb	r1, [r3, #0]
  2ffb7a:	7810      	ldrb	r0, [r2, #0]
  2ffb7c:	4041      	eors	r1, r0
  2ffb7e:	7011      	strb	r1, [r2, #0]
  2ffb80:	7818      	ldrb	r0, [r3, #0]
  2ffb82:	3a01      	subs	r2, #1
  2ffb84:	4041      	eors	r1, r0
  2ffb86:	7019      	strb	r1, [r3, #0]
  2ffb88:	3301      	adds	r3, #1
  2ffb8a:	4293      	cmp	r3, r2
  2ffb8c:	d3f1      	bcc.n	2ffb72 <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0xd6>
  2ffb8e:	6960      	ldr	r0, [r4, #20]
  2ffb90:	2800      	cmp	r0, #0
  2ffb92:	d001      	beq.n	2ffb98 <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0xfc>
  2ffb94:	f781 fc40 	bl	281418 <_ZdaPv>
  2ffb98:	6920      	ldr	r0, [r4, #16]
  2ffb9a:	4643      	mov	r3, r8
  2ffb9c:	22a7      	movs	r2, #167
  2ffb9e:	18f1      	adds	r1, r6, r3
  2ffba0:	0052      	lsls	r2, r2, #1
  2ffba2:	2302      	movs	r3, #2
  2ffba4:	3001      	adds	r0, #1
  2ffba6:	f781 fcbb 	bl	281520 <_Z11CustomAllocjPKcii>
  2ffbaa:	6922      	ldr	r2, [r4, #16]
  2ffbac:	1c01      	adds	r1, r0, #0
  2ffbae:	6160      	str	r0, [r4, #20]
  2ffbb0:	2300      	movs	r3, #0
  2ffbb2:	1c28      	adds	r0, r5, #0
  2ffbb4:	f781 fe68 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ffbb8:	6962      	ldr	r2, [r4, #20]
  2ffbba:	6923      	ldr	r3, [r4, #16]
  2ffbbc:	2100      	movs	r1, #0
  2ffbbe:	b003      	add	sp, #12
  2ffbc0:	54d1      	strb	r1, [r2, r3]
  2ffbc2:	bc0c      	pop	{r2, r3}
  2ffbc4:	4690      	mov	r8, r2
  2ffbc6:	469a      	mov	sl, r3
  2ffbc8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ffbca:	46c0      	nop			(mov r8, r8)
  2ffbcc:	003740c4 	.word	0x003740c4
  2ffbd0:	fff48c6c 	.word	0xfff48c6c
