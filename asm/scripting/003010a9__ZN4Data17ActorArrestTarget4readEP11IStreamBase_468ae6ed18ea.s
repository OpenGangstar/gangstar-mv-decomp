/* _ZN4Data17ActorArrestTarget4readEP11IStreamBase
 * Data::ActorArrestTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70835
 * Address: 0x003010a9  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorArrestTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70835
 * Status: analysis listing
 */

003010a8 <_ZN4Data17ActorArrestTarget4readEP11IStreamBase>:
  3010a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3010aa:	4647      	mov	r7, r8
  3010ac:	b480      	push	{r7}
  3010ae:	1d03      	adds	r3, r0, #4
  3010b0:	b082      	sub	sp, #8
  3010b2:	1c04      	adds	r4, r0, #0
  3010b4:	1c0e      	adds	r6, r1, #0
  3010b6:	1c08      	adds	r0, r1, #0
  3010b8:	1c19      	adds	r1, r3, #0
  3010ba:	4698      	mov	r8, r3
  3010bc:	f7c7 ffd0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3010c0:	2301      	movs	r3, #1
  3010c2:	9301      	str	r3, [sp, #4]
  3010c4:	af01      	add	r7, sp, #4
  3010c6:	4d27      	ldr	r5, [pc, #156]	(301164 <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0xbc>)
  3010c8:	783b      	ldrb	r3, [r7, #0]
  3010ca:	447d      	add	r5, pc
  3010cc:	2b00      	cmp	r3, #0
  3010ce:	d10f      	bne.n	3010f0 <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0x48>
  3010d0:	4643      	mov	r3, r8
  3010d2:	1de2      	adds	r2, r4, #7
  3010d4:	7810      	ldrb	r0, [r2, #0]
  3010d6:	7819      	ldrb	r1, [r3, #0]
  3010d8:	4041      	eors	r1, r0
  3010da:	7019      	strb	r1, [r3, #0]
  3010dc:	7810      	ldrb	r0, [r2, #0]
  3010de:	4041      	eors	r1, r0
  3010e0:	7011      	strb	r1, [r2, #0]
  3010e2:	7818      	ldrb	r0, [r3, #0]
  3010e4:	3a01      	subs	r2, #1
  3010e6:	4041      	eors	r1, r0
  3010e8:	7019      	strb	r1, [r3, #0]
  3010ea:	3301      	adds	r3, #1
  3010ec:	4293      	cmp	r3, r2
  3010ee:	d3f1      	bcc.n	3010d4 <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0x2c>
  3010f0:	2308      	movs	r3, #8
  3010f2:	191b      	adds	r3, r3, r4
  3010f4:	1c19      	adds	r1, r3, #0
  3010f6:	1c30      	adds	r0, r6, #0
  3010f8:	4698      	mov	r8, r3
  3010fa:	f7c7 ffb9 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3010fe:	2301      	movs	r3, #1
  301100:	9301      	str	r3, [sp, #4]
  301102:	783b      	ldrb	r3, [r7, #0]
  301104:	2b00      	cmp	r3, #0
  301106:	d110      	bne.n	30112a <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0x82>
  301108:	1c22      	adds	r2, r4, #0
  30110a:	4643      	mov	r3, r8
  30110c:	320b      	adds	r2, #11
  30110e:	7810      	ldrb	r0, [r2, #0]
  301110:	7819      	ldrb	r1, [r3, #0]
  301112:	4041      	eors	r1, r0
  301114:	7019      	strb	r1, [r3, #0]
  301116:	7810      	ldrb	r0, [r2, #0]
  301118:	4041      	eors	r1, r0
  30111a:	7011      	strb	r1, [r2, #0]
  30111c:	7818      	ldrb	r0, [r3, #0]
  30111e:	3a01      	subs	r2, #1
  301120:	4041      	eors	r1, r0
  301122:	7019      	strb	r1, [r3, #0]
  301124:	3301      	adds	r3, #1
  301126:	4293      	cmp	r3, r2
  301128:	d3f1      	bcc.n	30110e <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0x66>
  30112a:	68e0      	ldr	r0, [r4, #12]
  30112c:	2800      	cmp	r0, #0
  30112e:	d001      	beq.n	301134 <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0x8c>
  301130:	f780 f972 	bl	281418 <_ZdaPv>
  301134:	68a0      	ldr	r0, [r4, #8]
  301136:	490c      	ldr	r1, [pc, #48]	(301168 <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0xc0>)
  301138:	224f      	movs	r2, #79
  30113a:	2302      	movs	r3, #2
  30113c:	1869      	adds	r1, r5, r1
  30113e:	3001      	adds	r0, #1
  301140:	f780 f9ee 	bl	281520 <_Z11CustomAllocjPKcii>
  301144:	68a2      	ldr	r2, [r4, #8]
  301146:	1c01      	adds	r1, r0, #0
  301148:	60e0      	str	r0, [r4, #12]
  30114a:	2300      	movs	r3, #0
  30114c:	1c30      	adds	r0, r6, #0
  30114e:	f780 fb9b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301152:	68e2      	ldr	r2, [r4, #12]
  301154:	68a3      	ldr	r3, [r4, #8]
  301156:	2100      	movs	r1, #0
  301158:	b002      	add	sp, #8
  30115a:	54d1      	strb	r1, [r2, r3]
  30115c:	bc04      	pop	{r2}
  30115e:	4690      	mov	r8, r2
  301160:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301162:	46c0      	nop			(mov r8, r8)
  301164:	00372aba 	.word	0x00372aba
  301168:	fff48c6c 	.word	0xfff48c6c
