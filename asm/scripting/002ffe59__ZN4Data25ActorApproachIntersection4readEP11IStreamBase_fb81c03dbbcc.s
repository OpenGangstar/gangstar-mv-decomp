/* _ZN4Data25ActorApproachIntersection4readEP11IStreamBase
 * Data::ActorApproachIntersection::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51666
 * Address: 0x002ffe59  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorApproachIntersection
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51666
 * Status: analysis listing
 */

002ffe58 <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase>:
  2ffe58:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ffe5a:	4647      	mov	r7, r8
  2ffe5c:	b480      	push	{r7}
  2ffe5e:	1d03      	adds	r3, r0, #4
  2ffe60:	b082      	sub	sp, #8
  2ffe62:	1c04      	adds	r4, r0, #0
  2ffe64:	1c0e      	adds	r6, r1, #0
  2ffe66:	1c08      	adds	r0, r1, #0
  2ffe68:	1c19      	adds	r1, r3, #0
  2ffe6a:	4698      	mov	r8, r3
  2ffe6c:	f7c9 f8f8 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ffe70:	2301      	movs	r3, #1
  2ffe72:	9301      	str	r3, [sp, #4]
  2ffe74:	af01      	add	r7, sp, #4
  2ffe76:	4d27      	ldr	r5, [pc, #156]	(2fff14 <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase+0xbc>)
  2ffe78:	783b      	ldrb	r3, [r7, #0]
  2ffe7a:	447d      	add	r5, pc
  2ffe7c:	2b00      	cmp	r3, #0
  2ffe7e:	d10f      	bne.n	2ffea0 <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase+0x48>
  2ffe80:	4643      	mov	r3, r8
  2ffe82:	1de2      	adds	r2, r4, #7
  2ffe84:	7810      	ldrb	r0, [r2, #0]
  2ffe86:	7819      	ldrb	r1, [r3, #0]
  2ffe88:	4041      	eors	r1, r0
  2ffe8a:	7019      	strb	r1, [r3, #0]
  2ffe8c:	7810      	ldrb	r0, [r2, #0]
  2ffe8e:	4041      	eors	r1, r0
  2ffe90:	7011      	strb	r1, [r2, #0]
  2ffe92:	7818      	ldrb	r0, [r3, #0]
  2ffe94:	3a01      	subs	r2, #1
  2ffe96:	4041      	eors	r1, r0
  2ffe98:	7019      	strb	r1, [r3, #0]
  2ffe9a:	3301      	adds	r3, #1
  2ffe9c:	4293      	cmp	r3, r2
  2ffe9e:	d3f1      	bcc.n	2ffe84 <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase+0x2c>
  2ffea0:	2308      	movs	r3, #8
  2ffea2:	191b      	adds	r3, r3, r4
  2ffea4:	1c19      	adds	r1, r3, #0
  2ffea6:	1c30      	adds	r0, r6, #0
  2ffea8:	4698      	mov	r8, r3
  2ffeaa:	f7c9 f8e1 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ffeae:	2301      	movs	r3, #1
  2ffeb0:	9301      	str	r3, [sp, #4]
  2ffeb2:	783b      	ldrb	r3, [r7, #0]
  2ffeb4:	2b00      	cmp	r3, #0
  2ffeb6:	d110      	bne.n	2ffeda <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase+0x82>
  2ffeb8:	1c22      	adds	r2, r4, #0
  2ffeba:	4643      	mov	r3, r8
  2ffebc:	320b      	adds	r2, #11
  2ffebe:	7810      	ldrb	r0, [r2, #0]
  2ffec0:	7819      	ldrb	r1, [r3, #0]
  2ffec2:	4041      	eors	r1, r0
  2ffec4:	7019      	strb	r1, [r3, #0]
  2ffec6:	7810      	ldrb	r0, [r2, #0]
  2ffec8:	4041      	eors	r1, r0
  2ffeca:	7011      	strb	r1, [r2, #0]
  2ffecc:	7818      	ldrb	r0, [r3, #0]
  2ffece:	3a01      	subs	r2, #1
  2ffed0:	4041      	eors	r1, r0
  2ffed2:	7019      	strb	r1, [r3, #0]
  2ffed4:	3301      	adds	r3, #1
  2ffed6:	4293      	cmp	r3, r2
  2ffed8:	d3f1      	bcc.n	2ffebe <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase+0x66>
  2ffeda:	68e0      	ldr	r0, [r4, #12]
  2ffedc:	2800      	cmp	r0, #0
  2ffede:	d001      	beq.n	2ffee4 <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase+0x8c>
  2ffee0:	f781 fa9a 	bl	281418 <_ZdaPv>
  2ffee4:	68a0      	ldr	r0, [r4, #8]
  2ffee6:	490c      	ldr	r1, [pc, #48]	(2fff18 <_ZN4Data25ActorApproachIntersection4readEP11IStreamBase+0xc0>)
  2ffee8:	223e      	movs	r2, #62
  2ffeea:	2302      	movs	r3, #2
  2ffeec:	1869      	adds	r1, r5, r1
  2ffeee:	3001      	adds	r0, #1
  2ffef0:	f781 fb16 	bl	281520 <_Z11CustomAllocjPKcii>
  2ffef4:	68a2      	ldr	r2, [r4, #8]
  2ffef6:	1c01      	adds	r1, r0, #0
  2ffef8:	60e0      	str	r0, [r4, #12]
  2ffefa:	2300      	movs	r3, #0
  2ffefc:	1c30      	adds	r0, r6, #0
  2ffefe:	f781 fcc3 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2fff02:	68e2      	ldr	r2, [r4, #12]
  2fff04:	68a3      	ldr	r3, [r4, #8]
  2fff06:	2100      	movs	r1, #0
  2fff08:	b002      	add	sp, #8
  2fff0a:	54d1      	strb	r1, [r2, r3]
  2fff0c:	bc04      	pop	{r2}
  2fff0e:	4690      	mov	r8, r2
  2fff10:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fff12:	46c0      	nop			(mov r8, r8)
  2fff14:	00373d0a 	.word	0x00373d0a
  2fff18:	fff48c6c 	.word	0xfff48c6c
