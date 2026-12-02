/* _ZN4Data14ActorSpyTarget4readEP11IStreamBase
 * Data::ActorSpyTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49853
 * Address: 0x00300e1d  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSpyTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49853
 * Status: analysis listing
 */

00300e1c <_ZN4Data14ActorSpyTarget4readEP11IStreamBase>:
  300e1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  300e1e:	4647      	mov	r7, r8
  300e20:	b480      	push	{r7}
  300e22:	1d03      	adds	r3, r0, #4
  300e24:	b082      	sub	sp, #8
  300e26:	1c04      	adds	r4, r0, #0
  300e28:	1c0d      	adds	r5, r1, #0
  300e2a:	1c08      	adds	r0, r1, #0
  300e2c:	1c19      	adds	r1, r3, #0
  300e2e:	4698      	mov	r8, r3
  300e30:	f7c8 f916 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300e34:	2301      	movs	r3, #1
  300e36:	9301      	str	r3, [sp, #4]
  300e38:	af01      	add	r7, sp, #4
  300e3a:	4e44      	ldr	r6, [pc, #272]	(300f4c <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x130>)
  300e3c:	783b      	ldrb	r3, [r7, #0]
  300e3e:	447e      	add	r6, pc
  300e40:	2b00      	cmp	r3, #0
  300e42:	d10f      	bne.n	300e64 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x48>
  300e44:	4643      	mov	r3, r8
  300e46:	1de2      	adds	r2, r4, #7
  300e48:	7810      	ldrb	r0, [r2, #0]
  300e4a:	7819      	ldrb	r1, [r3, #0]
  300e4c:	4041      	eors	r1, r0
  300e4e:	7019      	strb	r1, [r3, #0]
  300e50:	7810      	ldrb	r0, [r2, #0]
  300e52:	4041      	eors	r1, r0
  300e54:	7011      	strb	r1, [r2, #0]
  300e56:	7818      	ldrb	r0, [r3, #0]
  300e58:	3a01      	subs	r2, #1
  300e5a:	4041      	eors	r1, r0
  300e5c:	7019      	strb	r1, [r3, #0]
  300e5e:	3301      	adds	r3, #1
  300e60:	4293      	cmp	r3, r2
  300e62:	d3f1      	bcc.n	300e48 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x2c>
  300e64:	2308      	movs	r3, #8
  300e66:	191b      	adds	r3, r3, r4
  300e68:	1c19      	adds	r1, r3, #0
  300e6a:	1c28      	adds	r0, r5, #0
  300e6c:	4698      	mov	r8, r3
  300e6e:	f7c8 f8f7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300e72:	2301      	movs	r3, #1
  300e74:	9301      	str	r3, [sp, #4]
  300e76:	783b      	ldrb	r3, [r7, #0]
  300e78:	2b00      	cmp	r3, #0
  300e7a:	d110      	bne.n	300e9e <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x82>
  300e7c:	1c22      	adds	r2, r4, #0
  300e7e:	4643      	mov	r3, r8
  300e80:	320b      	adds	r2, #11
  300e82:	7810      	ldrb	r0, [r2, #0]
  300e84:	7819      	ldrb	r1, [r3, #0]
  300e86:	4041      	eors	r1, r0
  300e88:	7019      	strb	r1, [r3, #0]
  300e8a:	7810      	ldrb	r0, [r2, #0]
  300e8c:	4041      	eors	r1, r0
  300e8e:	7011      	strb	r1, [r2, #0]
  300e90:	7818      	ldrb	r0, [r3, #0]
  300e92:	3a01      	subs	r2, #1
  300e94:	4041      	eors	r1, r0
  300e96:	7019      	strb	r1, [r3, #0]
  300e98:	3301      	adds	r3, #1
  300e9a:	4293      	cmp	r3, r2
  300e9c:	d3f1      	bcc.n	300e82 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x66>
  300e9e:	230c      	movs	r3, #12
  300ea0:	191b      	adds	r3, r3, r4
  300ea2:	1c19      	adds	r1, r3, #0
  300ea4:	1c28      	adds	r0, r5, #0
  300ea6:	4698      	mov	r8, r3
  300ea8:	f7c8 f8da 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300eac:	2301      	movs	r3, #1
  300eae:	9301      	str	r3, [sp, #4]
  300eb0:	783b      	ldrb	r3, [r7, #0]
  300eb2:	2b00      	cmp	r3, #0
  300eb4:	d110      	bne.n	300ed8 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0xbc>
  300eb6:	1c22      	adds	r2, r4, #0
  300eb8:	4643      	mov	r3, r8
  300eba:	320f      	adds	r2, #15
  300ebc:	7810      	ldrb	r0, [r2, #0]
  300ebe:	7819      	ldrb	r1, [r3, #0]
  300ec0:	4041      	eors	r1, r0
  300ec2:	7019      	strb	r1, [r3, #0]
  300ec4:	7810      	ldrb	r0, [r2, #0]
  300ec6:	4041      	eors	r1, r0
  300ec8:	7011      	strb	r1, [r2, #0]
  300eca:	7818      	ldrb	r0, [r3, #0]
  300ecc:	3a01      	subs	r2, #1
  300ece:	4041      	eors	r1, r0
  300ed0:	7019      	strb	r1, [r3, #0]
  300ed2:	3301      	adds	r3, #1
  300ed4:	4293      	cmp	r3, r2
  300ed6:	d3f1      	bcc.n	300ebc <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0xa0>
  300ed8:	2310      	movs	r3, #16
  300eda:	191b      	adds	r3, r3, r4
  300edc:	1c19      	adds	r1, r3, #0
  300ede:	1c28      	adds	r0, r5, #0
  300ee0:	4698      	mov	r8, r3
  300ee2:	f7c8 f8c5 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300ee6:	2301      	movs	r3, #1
  300ee8:	9301      	str	r3, [sp, #4]
  300eea:	783b      	ldrb	r3, [r7, #0]
  300eec:	2b00      	cmp	r3, #0
  300eee:	d110      	bne.n	300f12 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0xf6>
  300ef0:	1c22      	adds	r2, r4, #0
  300ef2:	4643      	mov	r3, r8
  300ef4:	3213      	adds	r2, #19
  300ef6:	7810      	ldrb	r0, [r2, #0]
  300ef8:	7819      	ldrb	r1, [r3, #0]
  300efa:	4041      	eors	r1, r0
  300efc:	7019      	strb	r1, [r3, #0]
  300efe:	7810      	ldrb	r0, [r2, #0]
  300f00:	4041      	eors	r1, r0
  300f02:	7011      	strb	r1, [r2, #0]
  300f04:	7818      	ldrb	r0, [r3, #0]
  300f06:	3a01      	subs	r2, #1
  300f08:	4041      	eors	r1, r0
  300f0a:	7019      	strb	r1, [r3, #0]
  300f0c:	3301      	adds	r3, #1
  300f0e:	4293      	cmp	r3, r2
  300f10:	d3f1      	bcc.n	300ef6 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0xda>
  300f12:	6960      	ldr	r0, [r4, #20]
  300f14:	2800      	cmp	r0, #0
  300f16:	d001      	beq.n	300f1c <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x100>
  300f18:	f780 fa7e 	bl	281418 <_ZdaPv>
  300f1c:	6920      	ldr	r0, [r4, #16]
  300f1e:	490c      	ldr	r1, [pc, #48]	(300f50 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x134>)
  300f20:	2286      	movs	r2, #134
  300f22:	00d2      	lsls	r2, r2, #3
  300f24:	1871      	adds	r1, r6, r1
  300f26:	2302      	movs	r3, #2
  300f28:	3001      	adds	r0, #1
  300f2a:	f780 faf9 	bl	281520 <_Z11CustomAllocjPKcii>
  300f2e:	6922      	ldr	r2, [r4, #16]
  300f30:	1c01      	adds	r1, r0, #0
  300f32:	6160      	str	r0, [r4, #20]
  300f34:	2300      	movs	r3, #0
  300f36:	1c28      	adds	r0, r5, #0
  300f38:	f780 fca6 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  300f3c:	6962      	ldr	r2, [r4, #20]
  300f3e:	6923      	ldr	r3, [r4, #16]
  300f40:	2100      	movs	r1, #0
  300f42:	b002      	add	sp, #8
  300f44:	54d1      	strb	r1, [r2, r3]
  300f46:	bc04      	pop	{r2}
  300f48:	4690      	mov	r8, r2
  300f4a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  300f4c:	00372d46 	.word	0x00372d46
  300f50:	fff48c6c 	.word	0xfff48c6c
