/* _ZN4Data12ScriptAssign4readEP11IStreamBase
 * Data::ScriptAssign::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58302
 * Address: 0x00305f95  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptAssign
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58302
 * Status: analysis listing
 */

00305f94 <_ZN4Data12ScriptAssign4readEP11IStreamBase>:
  305f94:	b5f0      	push	{r4, r5, r6, r7, lr}
  305f96:	4657      	mov	r7, sl
  305f98:	4646      	mov	r6, r8
  305f9a:	b4c0      	push	{r6, r7}
  305f9c:	1d03      	adds	r3, r0, #4
  305f9e:	b083      	sub	sp, #12
  305fa0:	1c04      	adds	r4, r0, #0
  305fa2:	1c0d      	adds	r5, r1, #0
  305fa4:	1c08      	adds	r0, r1, #0
  305fa6:	1c19      	adds	r1, r3, #0
  305fa8:	4698      	mov	r8, r3
  305faa:	f7c3 f859 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305fae:	2301      	movs	r3, #1
  305fb0:	9301      	str	r3, [sp, #4]
  305fb2:	af01      	add	r7, sp, #4
  305fb4:	4e42      	ldr	r6, [pc, #264]	(3060c0 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x12c>)
  305fb6:	783b      	ldrb	r3, [r7, #0]
  305fb8:	447e      	add	r6, pc
  305fba:	2b00      	cmp	r3, #0
  305fbc:	d10f      	bne.n	305fde <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x4a>
  305fbe:	4643      	mov	r3, r8
  305fc0:	1de2      	adds	r2, r4, #7
  305fc2:	7810      	ldrb	r0, [r2, #0]
  305fc4:	7819      	ldrb	r1, [r3, #0]
  305fc6:	4041      	eors	r1, r0
  305fc8:	7019      	strb	r1, [r3, #0]
  305fca:	7810      	ldrb	r0, [r2, #0]
  305fcc:	4041      	eors	r1, r0
  305fce:	7011      	strb	r1, [r2, #0]
  305fd0:	7818      	ldrb	r0, [r3, #0]
  305fd2:	3a01      	subs	r2, #1
  305fd4:	4041      	eors	r1, r0
  305fd6:	7019      	strb	r1, [r3, #0]
  305fd8:	3301      	adds	r3, #1
  305fda:	4293      	cmp	r3, r2
  305fdc:	d3f1      	bcc.n	305fc2 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x2e>
  305fde:	2308      	movs	r3, #8
  305fe0:	191b      	adds	r3, r3, r4
  305fe2:	1c19      	adds	r1, r3, #0
  305fe4:	1c28      	adds	r0, r5, #0
  305fe6:	4698      	mov	r8, r3
  305fe8:	f7c3 f842 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  305fec:	2301      	movs	r3, #1
  305fee:	9301      	str	r3, [sp, #4]
  305ff0:	783b      	ldrb	r3, [r7, #0]
  305ff2:	2b00      	cmp	r3, #0
  305ff4:	d110      	bne.n	306018 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x84>
  305ff6:	1c22      	adds	r2, r4, #0
  305ff8:	4643      	mov	r3, r8
  305ffa:	320b      	adds	r2, #11
  305ffc:	7810      	ldrb	r0, [r2, #0]
  305ffe:	7819      	ldrb	r1, [r3, #0]
  306000:	4041      	eors	r1, r0
  306002:	7019      	strb	r1, [r3, #0]
  306004:	7810      	ldrb	r0, [r2, #0]
  306006:	4041      	eors	r1, r0
  306008:	7011      	strb	r1, [r2, #0]
  30600a:	7818      	ldrb	r0, [r3, #0]
  30600c:	3a01      	subs	r2, #1
  30600e:	4041      	eors	r1, r0
  306010:	7019      	strb	r1, [r3, #0]
  306012:	3301      	adds	r3, #1
  306014:	4293      	cmp	r3, r2
  306016:	d3f1      	bcc.n	305ffc <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x68>
  306018:	68e0      	ldr	r0, [r4, #12]
  30601a:	2800      	cmp	r0, #0
  30601c:	d001      	beq.n	306022 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x8e>
  30601e:	f77b f9fb 	bl	281418 <_ZdaPv>
  306022:	4b28      	ldr	r3, [pc, #160]	(3060c4 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x130>)
  306024:	68a0      	ldr	r0, [r4, #8]
  306026:	4a28      	ldr	r2, [pc, #160]	(3060c8 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x134>)
  306028:	18f1      	adds	r1, r6, r3
  30602a:	3001      	adds	r0, #1
  30602c:	4698      	mov	r8, r3
  30602e:	2302      	movs	r3, #2
  306030:	f77b fa76 	bl	281520 <_Z11CustomAllocjPKcii>
  306034:	68a2      	ldr	r2, [r4, #8]
  306036:	1c01      	adds	r1, r0, #0
  306038:	60e0      	str	r0, [r4, #12]
  30603a:	2300      	movs	r3, #0
  30603c:	1c28      	adds	r0, r5, #0
  30603e:	f77b fc23 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  306042:	68a3      	ldr	r3, [r4, #8]
  306044:	68e2      	ldr	r2, [r4, #12]
  306046:	2100      	movs	r1, #0
  306048:	1c28      	adds	r0, r5, #0
  30604a:	54d1      	strb	r1, [r2, r3]
  30604c:	2310      	movs	r3, #16
  30604e:	191b      	adds	r3, r3, r4
  306050:	1c19      	adds	r1, r3, #0
  306052:	469a      	mov	sl, r3
  306054:	f7c3 f80c 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  306058:	2301      	movs	r3, #1
  30605a:	9301      	str	r3, [sp, #4]
  30605c:	783b      	ldrb	r3, [r7, #0]
  30605e:	2b00      	cmp	r3, #0
  306060:	d110      	bne.n	306084 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0xf0>
  306062:	1c22      	adds	r2, r4, #0
  306064:	4653      	mov	r3, sl
  306066:	3213      	adds	r2, #19
  306068:	7810      	ldrb	r0, [r2, #0]
  30606a:	7819      	ldrb	r1, [r3, #0]
  30606c:	4041      	eors	r1, r0
  30606e:	7019      	strb	r1, [r3, #0]
  306070:	7810      	ldrb	r0, [r2, #0]
  306072:	4041      	eors	r1, r0
  306074:	7011      	strb	r1, [r2, #0]
  306076:	7818      	ldrb	r0, [r3, #0]
  306078:	3a01      	subs	r2, #1
  30607a:	4041      	eors	r1, r0
  30607c:	7019      	strb	r1, [r3, #0]
  30607e:	3301      	adds	r3, #1
  306080:	4293      	cmp	r3, r2
  306082:	d3f1      	bcc.n	306068 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0xd4>
  306084:	6960      	ldr	r0, [r4, #20]
  306086:	2800      	cmp	r0, #0
  306088:	d001      	beq.n	30608e <_ZN4Data12ScriptAssign4readEP11IStreamBase+0xfa>
  30608a:	f77b f9c5 	bl	281418 <_ZdaPv>
  30608e:	6920      	ldr	r0, [r4, #16]
  306090:	4643      	mov	r3, r8
  306092:	18f1      	adds	r1, r6, r3
  306094:	4a0d      	ldr	r2, [pc, #52]	(3060cc <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x138>)
  306096:	2302      	movs	r3, #2
  306098:	3001      	adds	r0, #1
  30609a:	f77b fa41 	bl	281520 <_Z11CustomAllocjPKcii>
  30609e:	6922      	ldr	r2, [r4, #16]
  3060a0:	1c01      	adds	r1, r0, #0
  3060a2:	6160      	str	r0, [r4, #20]
  3060a4:	2300      	movs	r3, #0
  3060a6:	1c28      	adds	r0, r5, #0
  3060a8:	f77b fbee 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3060ac:	6962      	ldr	r2, [r4, #20]
  3060ae:	6923      	ldr	r3, [r4, #16]
  3060b0:	2100      	movs	r1, #0
  3060b2:	b003      	add	sp, #12
  3060b4:	54d1      	strb	r1, [r2, r3]
  3060b6:	bc0c      	pop	{r2, r3}
  3060b8:	4690      	mov	r8, r2
  3060ba:	469a      	mov	sl, r3
  3060bc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3060be:	46c0      	nop			(mov r8, r8)
  3060c0:	0036dbcc 	.word	0x0036dbcc
  3060c4:	fff48c6c 	.word	0xfff48c6c
  3060c8:	000008f7 	.word	0x000008f7
  3060cc:	00000901 	.word	0x00000901
