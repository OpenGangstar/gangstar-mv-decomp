/* _ZN4Data15ActorStayWithin4readEP11IStreamBase
 * Data::ActorStayWithin::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50508
 * Address: 0x00300f61  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStayWithin
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50508
 * Status: analysis listing
 */

00300f60 <_ZN4Data15ActorStayWithin4readEP11IStreamBase>:
  300f60:	b5f0      	push	{r4, r5, r6, r7, lr}
  300f62:	4647      	mov	r7, r8
  300f64:	b480      	push	{r7}
  300f66:	1d03      	adds	r3, r0, #4
  300f68:	b082      	sub	sp, #8
  300f6a:	1c04      	adds	r4, r0, #0
  300f6c:	1c0d      	adds	r5, r1, #0
  300f6e:	1c08      	adds	r0, r1, #0
  300f70:	1c19      	adds	r1, r3, #0
  300f72:	4698      	mov	r8, r3
  300f74:	f7c8 f874 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300f78:	2301      	movs	r3, #1
  300f7a:	9301      	str	r3, [sp, #4]
  300f7c:	af01      	add	r7, sp, #4
  300f7e:	4e44      	ldr	r6, [pc, #272]	(301090 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x130>)
  300f80:	783b      	ldrb	r3, [r7, #0]
  300f82:	447e      	add	r6, pc
  300f84:	2b00      	cmp	r3, #0
  300f86:	d10f      	bne.n	300fa8 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x48>
  300f88:	4643      	mov	r3, r8
  300f8a:	1de2      	adds	r2, r4, #7
  300f8c:	7810      	ldrb	r0, [r2, #0]
  300f8e:	7819      	ldrb	r1, [r3, #0]
  300f90:	4041      	eors	r1, r0
  300f92:	7019      	strb	r1, [r3, #0]
  300f94:	7810      	ldrb	r0, [r2, #0]
  300f96:	4041      	eors	r1, r0
  300f98:	7011      	strb	r1, [r2, #0]
  300f9a:	7818      	ldrb	r0, [r3, #0]
  300f9c:	3a01      	subs	r2, #1
  300f9e:	4041      	eors	r1, r0
  300fa0:	7019      	strb	r1, [r3, #0]
  300fa2:	3301      	adds	r3, #1
  300fa4:	4293      	cmp	r3, r2
  300fa6:	d3f1      	bcc.n	300f8c <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x2c>
  300fa8:	2308      	movs	r3, #8
  300faa:	191b      	adds	r3, r3, r4
  300fac:	1c19      	adds	r1, r3, #0
  300fae:	1c28      	adds	r0, r5, #0
  300fb0:	4698      	mov	r8, r3
  300fb2:	f7c8 f855 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300fb6:	2301      	movs	r3, #1
  300fb8:	9301      	str	r3, [sp, #4]
  300fba:	783b      	ldrb	r3, [r7, #0]
  300fbc:	2b00      	cmp	r3, #0
  300fbe:	d110      	bne.n	300fe2 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x82>
  300fc0:	1c22      	adds	r2, r4, #0
  300fc2:	4643      	mov	r3, r8
  300fc4:	320b      	adds	r2, #11
  300fc6:	7810      	ldrb	r0, [r2, #0]
  300fc8:	7819      	ldrb	r1, [r3, #0]
  300fca:	4041      	eors	r1, r0
  300fcc:	7019      	strb	r1, [r3, #0]
  300fce:	7810      	ldrb	r0, [r2, #0]
  300fd0:	4041      	eors	r1, r0
  300fd2:	7011      	strb	r1, [r2, #0]
  300fd4:	7818      	ldrb	r0, [r3, #0]
  300fd6:	3a01      	subs	r2, #1
  300fd8:	4041      	eors	r1, r0
  300fda:	7019      	strb	r1, [r3, #0]
  300fdc:	3301      	adds	r3, #1
  300fde:	4293      	cmp	r3, r2
  300fe0:	d3f1      	bcc.n	300fc6 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x66>
  300fe2:	230c      	movs	r3, #12
  300fe4:	191b      	adds	r3, r3, r4
  300fe6:	1c19      	adds	r1, r3, #0
  300fe8:	1c28      	adds	r0, r5, #0
  300fea:	4698      	mov	r8, r3
  300fec:	f7c8 f838 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300ff0:	2301      	movs	r3, #1
  300ff2:	9301      	str	r3, [sp, #4]
  300ff4:	783b      	ldrb	r3, [r7, #0]
  300ff6:	2b00      	cmp	r3, #0
  300ff8:	d110      	bne.n	30101c <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0xbc>
  300ffa:	1c22      	adds	r2, r4, #0
  300ffc:	4643      	mov	r3, r8
  300ffe:	320f      	adds	r2, #15
  301000:	7810      	ldrb	r0, [r2, #0]
  301002:	7819      	ldrb	r1, [r3, #0]
  301004:	4041      	eors	r1, r0
  301006:	7019      	strb	r1, [r3, #0]
  301008:	7810      	ldrb	r0, [r2, #0]
  30100a:	4041      	eors	r1, r0
  30100c:	7011      	strb	r1, [r2, #0]
  30100e:	7818      	ldrb	r0, [r3, #0]
  301010:	3a01      	subs	r2, #1
  301012:	4041      	eors	r1, r0
  301014:	7019      	strb	r1, [r3, #0]
  301016:	3301      	adds	r3, #1
  301018:	4293      	cmp	r3, r2
  30101a:	d3f1      	bcc.n	301000 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0xa0>
  30101c:	2310      	movs	r3, #16
  30101e:	191b      	adds	r3, r3, r4
  301020:	1c19      	adds	r1, r3, #0
  301022:	1c28      	adds	r0, r5, #0
  301024:	4698      	mov	r8, r3
  301026:	f7c8 f823 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30102a:	2301      	movs	r3, #1
  30102c:	9301      	str	r3, [sp, #4]
  30102e:	783b      	ldrb	r3, [r7, #0]
  301030:	2b00      	cmp	r3, #0
  301032:	d110      	bne.n	301056 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0xf6>
  301034:	1c22      	adds	r2, r4, #0
  301036:	4643      	mov	r3, r8
  301038:	3213      	adds	r2, #19
  30103a:	7810      	ldrb	r0, [r2, #0]
  30103c:	7819      	ldrb	r1, [r3, #0]
  30103e:	4041      	eors	r1, r0
  301040:	7019      	strb	r1, [r3, #0]
  301042:	7810      	ldrb	r0, [r2, #0]
  301044:	4041      	eors	r1, r0
  301046:	7011      	strb	r1, [r2, #0]
  301048:	7818      	ldrb	r0, [r3, #0]
  30104a:	3a01      	subs	r2, #1
  30104c:	4041      	eors	r1, r0
  30104e:	7019      	strb	r1, [r3, #0]
  301050:	3301      	adds	r3, #1
  301052:	4293      	cmp	r3, r2
  301054:	d3f1      	bcc.n	30103a <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0xda>
  301056:	6960      	ldr	r0, [r4, #20]
  301058:	2800      	cmp	r0, #0
  30105a:	d001      	beq.n	301060 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x100>
  30105c:	f780 f9dc 	bl	281418 <_ZdaPv>
  301060:	6920      	ldr	r0, [r4, #16]
  301062:	490c      	ldr	r1, [pc, #48]	(301094 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x134>)
  301064:	4a0c      	ldr	r2, [pc, #48]	(301098 <_ZN4Data15ActorStayWithin4readEP11IStreamBase+0x138>)
  301066:	2302      	movs	r3, #2
  301068:	1871      	adds	r1, r6, r1
  30106a:	3001      	adds	r0, #1
  30106c:	f780 fa58 	bl	281520 <_Z11CustomAllocjPKcii>
  301070:	6922      	ldr	r2, [r4, #16]
  301072:	1c01      	adds	r1, r0, #0
  301074:	6160      	str	r0, [r4, #20]
  301076:	2300      	movs	r3, #0
  301078:	1c28      	adds	r0, r5, #0
  30107a:	f780 fc05 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30107e:	6962      	ldr	r2, [r4, #20]
  301080:	6923      	ldr	r3, [r4, #16]
  301082:	2100      	movs	r1, #0
  301084:	b002      	add	sp, #8
  301086:	54d1      	strb	r1, [r2, r3]
  301088:	bc04      	pop	{r2}
  30108a:	4690      	mov	r8, r2
  30108c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30108e:	46c0      	nop			(mov r8, r8)
  301090:	00372c02 	.word	0x00372c02
  301094:	fff48c6c 	.word	0xfff48c6c
  301098:	0000047c 	.word	0x0000047c
