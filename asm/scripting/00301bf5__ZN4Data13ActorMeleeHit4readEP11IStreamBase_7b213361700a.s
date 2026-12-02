/* _ZN4Data13ActorMeleeHit4readEP11IStreamBase
 * Data::ActorMeleeHit::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54876
 * Address: 0x00301bf5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeHit
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54876
 * Status: analysis listing
 */

00301bf4 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase>:
  301bf4:	b5f0      	push	{r4, r5, r6, r7, lr}
  301bf6:	4647      	mov	r7, r8
  301bf8:	b480      	push	{r7}
  301bfa:	1d03      	adds	r3, r0, #4
  301bfc:	b082      	sub	sp, #8
  301bfe:	1c04      	adds	r4, r0, #0
  301c00:	1c0e      	adds	r6, r1, #0
  301c02:	1c08      	adds	r0, r1, #0
  301c04:	1c19      	adds	r1, r3, #0
  301c06:	4698      	mov	r8, r3
  301c08:	f7c7 fa2a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301c0c:	2301      	movs	r3, #1
  301c0e:	9301      	str	r3, [sp, #4]
  301c10:	af01      	add	r7, sp, #4
  301c12:	4d27      	ldr	r5, [pc, #156]	(301cb0 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0xbc>)
  301c14:	783b      	ldrb	r3, [r7, #0]
  301c16:	447d      	add	r5, pc
  301c18:	2b00      	cmp	r3, #0
  301c1a:	d10f      	bne.n	301c3c <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0x48>
  301c1c:	4643      	mov	r3, r8
  301c1e:	1de2      	adds	r2, r4, #7
  301c20:	7810      	ldrb	r0, [r2, #0]
  301c22:	7819      	ldrb	r1, [r3, #0]
  301c24:	4041      	eors	r1, r0
  301c26:	7019      	strb	r1, [r3, #0]
  301c28:	7810      	ldrb	r0, [r2, #0]
  301c2a:	4041      	eors	r1, r0
  301c2c:	7011      	strb	r1, [r2, #0]
  301c2e:	7818      	ldrb	r0, [r3, #0]
  301c30:	3a01      	subs	r2, #1
  301c32:	4041      	eors	r1, r0
  301c34:	7019      	strb	r1, [r3, #0]
  301c36:	3301      	adds	r3, #1
  301c38:	4293      	cmp	r3, r2
  301c3a:	d3f1      	bcc.n	301c20 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0x2c>
  301c3c:	2308      	movs	r3, #8
  301c3e:	191b      	adds	r3, r3, r4
  301c40:	1c19      	adds	r1, r3, #0
  301c42:	1c30      	adds	r0, r6, #0
  301c44:	4698      	mov	r8, r3
  301c46:	f7c7 fa13 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301c4a:	2301      	movs	r3, #1
  301c4c:	9301      	str	r3, [sp, #4]
  301c4e:	783b      	ldrb	r3, [r7, #0]
  301c50:	2b00      	cmp	r3, #0
  301c52:	d110      	bne.n	301c76 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0x82>
  301c54:	1c22      	adds	r2, r4, #0
  301c56:	4643      	mov	r3, r8
  301c58:	320b      	adds	r2, #11
  301c5a:	7810      	ldrb	r0, [r2, #0]
  301c5c:	7819      	ldrb	r1, [r3, #0]
  301c5e:	4041      	eors	r1, r0
  301c60:	7019      	strb	r1, [r3, #0]
  301c62:	7810      	ldrb	r0, [r2, #0]
  301c64:	4041      	eors	r1, r0
  301c66:	7011      	strb	r1, [r2, #0]
  301c68:	7818      	ldrb	r0, [r3, #0]
  301c6a:	3a01      	subs	r2, #1
  301c6c:	4041      	eors	r1, r0
  301c6e:	7019      	strb	r1, [r3, #0]
  301c70:	3301      	adds	r3, #1
  301c72:	4293      	cmp	r3, r2
  301c74:	d3f1      	bcc.n	301c5a <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0x66>
  301c76:	68e0      	ldr	r0, [r4, #12]
  301c78:	2800      	cmp	r0, #0
  301c7a:	d001      	beq.n	301c80 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0x8c>
  301c7c:	f77f fbcc 	bl	281418 <_ZdaPv>
  301c80:	68a0      	ldr	r0, [r4, #8]
  301c82:	490c      	ldr	r1, [pc, #48]	(301cb4 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0xc0>)
  301c84:	4a0c      	ldr	r2, [pc, #48]	(301cb8 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0xc4>)
  301c86:	2302      	movs	r3, #2
  301c88:	1869      	adds	r1, r5, r1
  301c8a:	3001      	adds	r0, #1
  301c8c:	f77f fc48 	bl	281520 <_Z11CustomAllocjPKcii>
  301c90:	68a2      	ldr	r2, [r4, #8]
  301c92:	1c01      	adds	r1, r0, #0
  301c94:	60e0      	str	r0, [r4, #12]
  301c96:	2300      	movs	r3, #0
  301c98:	1c30      	adds	r0, r6, #0
  301c9a:	f77f fdf5 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301c9e:	68e2      	ldr	r2, [r4, #12]
  301ca0:	68a3      	ldr	r3, [r4, #8]
  301ca2:	2100      	movs	r1, #0
  301ca4:	b002      	add	sp, #8
  301ca6:	54d1      	strb	r1, [r2, r3]
  301ca8:	bc04      	pop	{r2}
  301caa:	4690      	mov	r8, r2
  301cac:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301cae:	46c0      	nop			(mov r8, r8)
  301cb0:	00371f6e 	.word	0x00371f6e
  301cb4:	fff48c6c 	.word	0xfff48c6c
  301cb8:	0000029a 	.word	0x0000029a
