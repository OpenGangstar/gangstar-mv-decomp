/* _ZN4Data14ActorSetWeapon4readEP11IStreamBase
 * Data::ActorSetWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56533
 * Address: 0x00300c09  Size: 0x134
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56533
 * Status: analysis listing
 */

00300c08 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase>:
  300c08:	b5f0      	push	{r4, r5, r6, r7, lr}
  300c0a:	4647      	mov	r7, r8
  300c0c:	b480      	push	{r7}
  300c0e:	1d03      	adds	r3, r0, #4
  300c10:	b082      	sub	sp, #8
  300c12:	1c04      	adds	r4, r0, #0
  300c14:	1c0d      	adds	r5, r1, #0
  300c16:	1c08      	adds	r0, r1, #0
  300c18:	1c19      	adds	r1, r3, #0
  300c1a:	4698      	mov	r8, r3
  300c1c:	f7c8 fa20 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300c20:	2301      	movs	r3, #1
  300c22:	9301      	str	r3, [sp, #4]
  300c24:	af01      	add	r7, sp, #4
  300c26:	4e43      	ldr	r6, [pc, #268]	(300d34 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x12c>)
  300c28:	783b      	ldrb	r3, [r7, #0]
  300c2a:	447e      	add	r6, pc
  300c2c:	2b00      	cmp	r3, #0
  300c2e:	d10f      	bne.n	300c50 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x48>
  300c30:	4643      	mov	r3, r8
  300c32:	1de2      	adds	r2, r4, #7
  300c34:	7810      	ldrb	r0, [r2, #0]
  300c36:	7819      	ldrb	r1, [r3, #0]
  300c38:	4041      	eors	r1, r0
  300c3a:	7019      	strb	r1, [r3, #0]
  300c3c:	7810      	ldrb	r0, [r2, #0]
  300c3e:	4041      	eors	r1, r0
  300c40:	7011      	strb	r1, [r2, #0]
  300c42:	7818      	ldrb	r0, [r3, #0]
  300c44:	3a01      	subs	r2, #1
  300c46:	4041      	eors	r1, r0
  300c48:	7019      	strb	r1, [r3, #0]
  300c4a:	3301      	adds	r3, #1
  300c4c:	4293      	cmp	r3, r2
  300c4e:	d3f1      	bcc.n	300c34 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x2c>
  300c50:	2308      	movs	r3, #8
  300c52:	191b      	adds	r3, r3, r4
  300c54:	1c19      	adds	r1, r3, #0
  300c56:	1c28      	adds	r0, r5, #0
  300c58:	4698      	mov	r8, r3
  300c5a:	f7c8 fa01 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300c5e:	2301      	movs	r3, #1
  300c60:	9301      	str	r3, [sp, #4]
  300c62:	783b      	ldrb	r3, [r7, #0]
  300c64:	2b00      	cmp	r3, #0
  300c66:	d110      	bne.n	300c8a <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x82>
  300c68:	1c22      	adds	r2, r4, #0
  300c6a:	4643      	mov	r3, r8
  300c6c:	320b      	adds	r2, #11
  300c6e:	7810      	ldrb	r0, [r2, #0]
  300c70:	7819      	ldrb	r1, [r3, #0]
  300c72:	4041      	eors	r1, r0
  300c74:	7019      	strb	r1, [r3, #0]
  300c76:	7810      	ldrb	r0, [r2, #0]
  300c78:	4041      	eors	r1, r0
  300c7a:	7011      	strb	r1, [r2, #0]
  300c7c:	7818      	ldrb	r0, [r3, #0]
  300c7e:	3a01      	subs	r2, #1
  300c80:	4041      	eors	r1, r0
  300c82:	7019      	strb	r1, [r3, #0]
  300c84:	3301      	adds	r3, #1
  300c86:	4293      	cmp	r3, r2
  300c88:	d3f1      	bcc.n	300c6e <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x66>
  300c8a:	230c      	movs	r3, #12
  300c8c:	191b      	adds	r3, r3, r4
  300c8e:	1c19      	adds	r1, r3, #0
  300c90:	1c28      	adds	r0, r5, #0
  300c92:	4698      	mov	r8, r3
  300c94:	f7c8 f9ec 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300c98:	2301      	movs	r3, #1
  300c9a:	9301      	str	r3, [sp, #4]
  300c9c:	783b      	ldrb	r3, [r7, #0]
  300c9e:	2b00      	cmp	r3, #0
  300ca0:	d110      	bne.n	300cc4 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0xbc>
  300ca2:	1c22      	adds	r2, r4, #0
  300ca4:	4643      	mov	r3, r8
  300ca6:	320f      	adds	r2, #15
  300ca8:	7810      	ldrb	r0, [r2, #0]
  300caa:	7819      	ldrb	r1, [r3, #0]
  300cac:	4041      	eors	r1, r0
  300cae:	7019      	strb	r1, [r3, #0]
  300cb0:	7810      	ldrb	r0, [r2, #0]
  300cb2:	4041      	eors	r1, r0
  300cb4:	7011      	strb	r1, [r2, #0]
  300cb6:	7818      	ldrb	r0, [r3, #0]
  300cb8:	3a01      	subs	r2, #1
  300cba:	4041      	eors	r1, r0
  300cbc:	7019      	strb	r1, [r3, #0]
  300cbe:	3301      	adds	r3, #1
  300cc0:	4293      	cmp	r3, r2
  300cc2:	d3f1      	bcc.n	300ca8 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0xa0>
  300cc4:	6920      	ldr	r0, [r4, #16]
  300cc6:	2800      	cmp	r0, #0
  300cc8:	d001      	beq.n	300cce <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0xc6>
  300cca:	f780 fba5 	bl	281418 <_ZdaPv>
  300cce:	68e0      	ldr	r0, [r4, #12]
  300cd0:	4919      	ldr	r1, [pc, #100]	(300d38 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x130>)
  300cd2:	22f7      	movs	r2, #247
  300cd4:	0092      	lsls	r2, r2, #2
  300cd6:	1871      	adds	r1, r6, r1
  300cd8:	2302      	movs	r3, #2
  300cda:	3001      	adds	r0, #1
  300cdc:	f780 fc20 	bl	281520 <_Z11CustomAllocjPKcii>
  300ce0:	68e2      	ldr	r2, [r4, #12]
  300ce2:	1c01      	adds	r1, r0, #0
  300ce4:	6120      	str	r0, [r4, #16]
  300ce6:	2300      	movs	r3, #0
  300ce8:	1c28      	adds	r0, r5, #0
  300cea:	f780 fdcd 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  300cee:	68e3      	ldr	r3, [r4, #12]
  300cf0:	6922      	ldr	r2, [r4, #16]
  300cf2:	1c26      	adds	r6, r4, #0
  300cf4:	2100      	movs	r1, #0
  300cf6:	3614      	adds	r6, #20
  300cf8:	54d1      	strb	r1, [r2, r3]
  300cfa:	1c28      	adds	r0, r5, #0
  300cfc:	1c31      	adds	r1, r6, #0
  300cfe:	f7c8 f9af 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300d02:	2301      	movs	r3, #1
  300d04:	9301      	str	r3, [sp, #4]
  300d06:	783b      	ldrb	r3, [r7, #0]
  300d08:	2b00      	cmp	r3, #0
  300d0a:	d10e      	bne.n	300d2a <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x122>
  300d0c:	3417      	adds	r4, #23
  300d0e:	7822      	ldrb	r2, [r4, #0]
  300d10:	7833      	ldrb	r3, [r6, #0]
  300d12:	4053      	eors	r3, r2
  300d14:	7033      	strb	r3, [r6, #0]
  300d16:	7822      	ldrb	r2, [r4, #0]
  300d18:	4053      	eors	r3, r2
  300d1a:	7023      	strb	r3, [r4, #0]
  300d1c:	7832      	ldrb	r2, [r6, #0]
  300d1e:	3c01      	subs	r4, #1
  300d20:	4053      	eors	r3, r2
  300d22:	7033      	strb	r3, [r6, #0]
  300d24:	3601      	adds	r6, #1
  300d26:	42a6      	cmp	r6, r4
  300d28:	d3f1      	bcc.n	300d0e <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x106>
  300d2a:	b002      	add	sp, #8
  300d2c:	bc04      	pop	{r2}
  300d2e:	4690      	mov	r8, r2
  300d30:	bdf0      	pop	{r4, r5, r6, r7, pc}
  300d32:	46c0      	nop			(mov r8, r8)
  300d34:	00372f5a 	.word	0x00372f5a
  300d38:	fff48c6c 	.word	0xfff48c6c
