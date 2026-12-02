/* _ZN4Data14ActorWaitGetIn4readEP11IStreamBase
 * Data::ActorWaitGetIn::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52292
 * Address: 0x00302ea1  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52292
 * Status: analysis listing
 */

00302ea0 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase>:
  302ea0:	b5f0      	push	{r4, r5, r6, r7, lr}
  302ea2:	4657      	mov	r7, sl
  302ea4:	4646      	mov	r6, r8
  302ea6:	b4c0      	push	{r6, r7}
  302ea8:	1d03      	adds	r3, r0, #4
  302eaa:	b083      	sub	sp, #12
  302eac:	1c04      	adds	r4, r0, #0
  302eae:	1c0d      	adds	r5, r1, #0
  302eb0:	1c08      	adds	r0, r1, #0
  302eb2:	1c19      	adds	r1, r3, #0
  302eb4:	4698      	mov	r8, r3
  302eb6:	f7c6 f8d3 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302eba:	2301      	movs	r3, #1
  302ebc:	9301      	str	r3, [sp, #4]
  302ebe:	af01      	add	r7, sp, #4
  302ec0:	4e42      	ldr	r6, [pc, #264]	(302fcc <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x12c>)
  302ec2:	783b      	ldrb	r3, [r7, #0]
  302ec4:	447e      	add	r6, pc
  302ec6:	2b00      	cmp	r3, #0
  302ec8:	d10f      	bne.n	302eea <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x4a>
  302eca:	4643      	mov	r3, r8
  302ecc:	1de2      	adds	r2, r4, #7
  302ece:	7810      	ldrb	r0, [r2, #0]
  302ed0:	7819      	ldrb	r1, [r3, #0]
  302ed2:	4041      	eors	r1, r0
  302ed4:	7019      	strb	r1, [r3, #0]
  302ed6:	7810      	ldrb	r0, [r2, #0]
  302ed8:	4041      	eors	r1, r0
  302eda:	7011      	strb	r1, [r2, #0]
  302edc:	7818      	ldrb	r0, [r3, #0]
  302ede:	3a01      	subs	r2, #1
  302ee0:	4041      	eors	r1, r0
  302ee2:	7019      	strb	r1, [r3, #0]
  302ee4:	3301      	adds	r3, #1
  302ee6:	4293      	cmp	r3, r2
  302ee8:	d3f1      	bcc.n	302ece <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x2e>
  302eea:	2308      	movs	r3, #8
  302eec:	191b      	adds	r3, r3, r4
  302eee:	1c19      	adds	r1, r3, #0
  302ef0:	1c28      	adds	r0, r5, #0
  302ef2:	4698      	mov	r8, r3
  302ef4:	f7c6 f8bc 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302ef8:	2301      	movs	r3, #1
  302efa:	9301      	str	r3, [sp, #4]
  302efc:	783b      	ldrb	r3, [r7, #0]
  302efe:	2b00      	cmp	r3, #0
  302f00:	d110      	bne.n	302f24 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x84>
  302f02:	1c22      	adds	r2, r4, #0
  302f04:	4643      	mov	r3, r8
  302f06:	320b      	adds	r2, #11
  302f08:	7810      	ldrb	r0, [r2, #0]
  302f0a:	7819      	ldrb	r1, [r3, #0]
  302f0c:	4041      	eors	r1, r0
  302f0e:	7019      	strb	r1, [r3, #0]
  302f10:	7810      	ldrb	r0, [r2, #0]
  302f12:	4041      	eors	r1, r0
  302f14:	7011      	strb	r1, [r2, #0]
  302f16:	7818      	ldrb	r0, [r3, #0]
  302f18:	3a01      	subs	r2, #1
  302f1a:	4041      	eors	r1, r0
  302f1c:	7019      	strb	r1, [r3, #0]
  302f1e:	3301      	adds	r3, #1
  302f20:	4293      	cmp	r3, r2
  302f22:	d3f1      	bcc.n	302f08 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x68>
  302f24:	68e0      	ldr	r0, [r4, #12]
  302f26:	2800      	cmp	r0, #0
  302f28:	d001      	beq.n	302f2e <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x8e>
  302f2a:	f77e fa75 	bl	281418 <_ZdaPv>
  302f2e:	4b28      	ldr	r3, [pc, #160]	(302fd0 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x130>)
  302f30:	68a0      	ldr	r0, [r4, #8]
  302f32:	4a28      	ldr	r2, [pc, #160]	(302fd4 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x134>)
  302f34:	18f1      	adds	r1, r6, r3
  302f36:	3001      	adds	r0, #1
  302f38:	4698      	mov	r8, r3
  302f3a:	2302      	movs	r3, #2
  302f3c:	f77e faf0 	bl	281520 <_Z11CustomAllocjPKcii>
  302f40:	68a2      	ldr	r2, [r4, #8]
  302f42:	1c01      	adds	r1, r0, #0
  302f44:	60e0      	str	r0, [r4, #12]
  302f46:	2300      	movs	r3, #0
  302f48:	1c28      	adds	r0, r5, #0
  302f4a:	f77e fc9d 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302f4e:	68a3      	ldr	r3, [r4, #8]
  302f50:	68e2      	ldr	r2, [r4, #12]
  302f52:	2100      	movs	r1, #0
  302f54:	1c28      	adds	r0, r5, #0
  302f56:	54d1      	strb	r1, [r2, r3]
  302f58:	2310      	movs	r3, #16
  302f5a:	191b      	adds	r3, r3, r4
  302f5c:	1c19      	adds	r1, r3, #0
  302f5e:	469a      	mov	sl, r3
  302f60:	f7c6 f886 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302f64:	2301      	movs	r3, #1
  302f66:	9301      	str	r3, [sp, #4]
  302f68:	783b      	ldrb	r3, [r7, #0]
  302f6a:	2b00      	cmp	r3, #0
  302f6c:	d110      	bne.n	302f90 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0xf0>
  302f6e:	1c22      	adds	r2, r4, #0
  302f70:	4653      	mov	r3, sl
  302f72:	3213      	adds	r2, #19
  302f74:	7810      	ldrb	r0, [r2, #0]
  302f76:	7819      	ldrb	r1, [r3, #0]
  302f78:	4041      	eors	r1, r0
  302f7a:	7019      	strb	r1, [r3, #0]
  302f7c:	7810      	ldrb	r0, [r2, #0]
  302f7e:	4041      	eors	r1, r0
  302f80:	7011      	strb	r1, [r2, #0]
  302f82:	7818      	ldrb	r0, [r3, #0]
  302f84:	3a01      	subs	r2, #1
  302f86:	4041      	eors	r1, r0
  302f88:	7019      	strb	r1, [r3, #0]
  302f8a:	3301      	adds	r3, #1
  302f8c:	4293      	cmp	r3, r2
  302f8e:	d3f1      	bcc.n	302f74 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0xd4>
  302f90:	6960      	ldr	r0, [r4, #20]
  302f92:	2800      	cmp	r0, #0
  302f94:	d001      	beq.n	302f9a <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0xfa>
  302f96:	f77e fa3f 	bl	281418 <_ZdaPv>
  302f9a:	6920      	ldr	r0, [r4, #16]
  302f9c:	4643      	mov	r3, r8
  302f9e:	18f1      	adds	r1, r6, r3
  302fa0:	4a0d      	ldr	r2, [pc, #52]	(302fd8 <_ZN4Data14ActorWaitGetIn4readEP11IStreamBase+0x138>)
  302fa2:	2302      	movs	r3, #2
  302fa4:	3001      	adds	r0, #1
  302fa6:	f77e fabb 	bl	281520 <_Z11CustomAllocjPKcii>
  302faa:	6922      	ldr	r2, [r4, #16]
  302fac:	1c01      	adds	r1, r0, #0
  302fae:	6160      	str	r0, [r4, #20]
  302fb0:	2300      	movs	r3, #0
  302fb2:	1c28      	adds	r0, r5, #0
  302fb4:	f77e fc68 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302fb8:	6962      	ldr	r2, [r4, #20]
  302fba:	6923      	ldr	r3, [r4, #16]
  302fbc:	2100      	movs	r1, #0
  302fbe:	b003      	add	sp, #12
  302fc0:	54d1      	strb	r1, [r2, r3]
  302fc2:	bc0c      	pop	{r2, r3}
  302fc4:	4690      	mov	r8, r2
  302fc6:	469a      	mov	sl, r3
  302fc8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302fca:	46c0      	nop			(mov r8, r8)
  302fcc:	00370cc0 	.word	0x00370cc0
  302fd0:	fff48c6c 	.word	0xfff48c6c
  302fd4:	0000058d 	.word	0x0000058d
  302fd8:	00000597 	.word	0x00000597
