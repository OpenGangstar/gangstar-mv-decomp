/* _ZN4Data16ActorMeleeAttack4readEP11IStreamBase
 * Data::ActorMeleeAttack::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70062
 * Address: 0x00301e71  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70062
 * Status: analysis listing
 */

00301e70 <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase>:
  301e70:	b5f0      	push	{r4, r5, r6, r7, lr}
  301e72:	4647      	mov	r7, r8
  301e74:	b480      	push	{r7}
  301e76:	1d03      	adds	r3, r0, #4
  301e78:	b082      	sub	sp, #8
  301e7a:	1c04      	adds	r4, r0, #0
  301e7c:	1c0e      	adds	r6, r1, #0
  301e7e:	1c08      	adds	r0, r1, #0
  301e80:	1c19      	adds	r1, r3, #0
  301e82:	4698      	mov	r8, r3
  301e84:	f7c7 f8ec 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301e88:	2301      	movs	r3, #1
  301e8a:	9301      	str	r3, [sp, #4]
  301e8c:	af01      	add	r7, sp, #4
  301e8e:	4d27      	ldr	r5, [pc, #156]	(301f2c <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0xbc>)
  301e90:	783b      	ldrb	r3, [r7, #0]
  301e92:	447d      	add	r5, pc
  301e94:	2b00      	cmp	r3, #0
  301e96:	d10f      	bne.n	301eb8 <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0x48>
  301e98:	4643      	mov	r3, r8
  301e9a:	1de2      	adds	r2, r4, #7
  301e9c:	7810      	ldrb	r0, [r2, #0]
  301e9e:	7819      	ldrb	r1, [r3, #0]
  301ea0:	4041      	eors	r1, r0
  301ea2:	7019      	strb	r1, [r3, #0]
  301ea4:	7810      	ldrb	r0, [r2, #0]
  301ea6:	4041      	eors	r1, r0
  301ea8:	7011      	strb	r1, [r2, #0]
  301eaa:	7818      	ldrb	r0, [r3, #0]
  301eac:	3a01      	subs	r2, #1
  301eae:	4041      	eors	r1, r0
  301eb0:	7019      	strb	r1, [r3, #0]
  301eb2:	3301      	adds	r3, #1
  301eb4:	4293      	cmp	r3, r2
  301eb6:	d3f1      	bcc.n	301e9c <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0x2c>
  301eb8:	2308      	movs	r3, #8
  301eba:	191b      	adds	r3, r3, r4
  301ebc:	1c19      	adds	r1, r3, #0
  301ebe:	1c30      	adds	r0, r6, #0
  301ec0:	4698      	mov	r8, r3
  301ec2:	f7c7 f8d5 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301ec6:	2301      	movs	r3, #1
  301ec8:	9301      	str	r3, [sp, #4]
  301eca:	783b      	ldrb	r3, [r7, #0]
  301ecc:	2b00      	cmp	r3, #0
  301ece:	d110      	bne.n	301ef2 <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0x82>
  301ed0:	1c22      	adds	r2, r4, #0
  301ed2:	4643      	mov	r3, r8
  301ed4:	320b      	adds	r2, #11
  301ed6:	7810      	ldrb	r0, [r2, #0]
  301ed8:	7819      	ldrb	r1, [r3, #0]
  301eda:	4041      	eors	r1, r0
  301edc:	7019      	strb	r1, [r3, #0]
  301ede:	7810      	ldrb	r0, [r2, #0]
  301ee0:	4041      	eors	r1, r0
  301ee2:	7011      	strb	r1, [r2, #0]
  301ee4:	7818      	ldrb	r0, [r3, #0]
  301ee6:	3a01      	subs	r2, #1
  301ee8:	4041      	eors	r1, r0
  301eea:	7019      	strb	r1, [r3, #0]
  301eec:	3301      	adds	r3, #1
  301eee:	4293      	cmp	r3, r2
  301ef0:	d3f1      	bcc.n	301ed6 <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0x66>
  301ef2:	68e0      	ldr	r0, [r4, #12]
  301ef4:	2800      	cmp	r0, #0
  301ef6:	d001      	beq.n	301efc <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0x8c>
  301ef8:	f77f fa8e 	bl	281418 <_ZdaPv>
  301efc:	68a0      	ldr	r0, [r4, #8]
  301efe:	490c      	ldr	r1, [pc, #48]	(301f30 <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0xc0>)
  301f00:	229e      	movs	r2, #158
  301f02:	0092      	lsls	r2, r2, #2
  301f04:	1869      	adds	r1, r5, r1
  301f06:	2302      	movs	r3, #2
  301f08:	3001      	adds	r0, #1
  301f0a:	f77f fb09 	bl	281520 <_Z11CustomAllocjPKcii>
  301f0e:	68a2      	ldr	r2, [r4, #8]
  301f10:	1c01      	adds	r1, r0, #0
  301f12:	60e0      	str	r0, [r4, #12]
  301f14:	2300      	movs	r3, #0
  301f16:	1c30      	adds	r0, r6, #0
  301f18:	f77f fcb6 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301f1c:	68e2      	ldr	r2, [r4, #12]
  301f1e:	68a3      	ldr	r3, [r4, #8]
  301f20:	2100      	movs	r1, #0
  301f22:	b002      	add	sp, #8
  301f24:	54d1      	strb	r1, [r2, r3]
  301f26:	bc04      	pop	{r2}
  301f28:	4690      	mov	r8, r2
  301f2a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301f2c:	00371cf2 	.word	0x00371cf2
  301f30:	fff48c6c 	.word	0xfff48c6c
