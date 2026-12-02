/* _ZN4Data14ActorMeleeKick4readEP11IStreamBase
 * Data::ActorMeleeKick::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66358
 * Address: 0x00301cc9  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeKick
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66358
 * Status: analysis listing
 */

00301cc8 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase>:
  301cc8:	b5f0      	push	{r4, r5, r6, r7, lr}
  301cca:	4647      	mov	r7, r8
  301ccc:	b480      	push	{r7}
  301cce:	1d03      	adds	r3, r0, #4
  301cd0:	b082      	sub	sp, #8
  301cd2:	1c04      	adds	r4, r0, #0
  301cd4:	1c0e      	adds	r6, r1, #0
  301cd6:	1c08      	adds	r0, r1, #0
  301cd8:	1c19      	adds	r1, r3, #0
  301cda:	4698      	mov	r8, r3
  301cdc:	f7c7 f9c0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301ce0:	2301      	movs	r3, #1
  301ce2:	9301      	str	r3, [sp, #4]
  301ce4:	af01      	add	r7, sp, #4
  301ce6:	4d27      	ldr	r5, [pc, #156]	(301d84 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0xbc>)
  301ce8:	783b      	ldrb	r3, [r7, #0]
  301cea:	447d      	add	r5, pc
  301cec:	2b00      	cmp	r3, #0
  301cee:	d10f      	bne.n	301d10 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0x48>
  301cf0:	4643      	mov	r3, r8
  301cf2:	1de2      	adds	r2, r4, #7
  301cf4:	7810      	ldrb	r0, [r2, #0]
  301cf6:	7819      	ldrb	r1, [r3, #0]
  301cf8:	4041      	eors	r1, r0
  301cfa:	7019      	strb	r1, [r3, #0]
  301cfc:	7810      	ldrb	r0, [r2, #0]
  301cfe:	4041      	eors	r1, r0
  301d00:	7011      	strb	r1, [r2, #0]
  301d02:	7818      	ldrb	r0, [r3, #0]
  301d04:	3a01      	subs	r2, #1
  301d06:	4041      	eors	r1, r0
  301d08:	7019      	strb	r1, [r3, #0]
  301d0a:	3301      	adds	r3, #1
  301d0c:	4293      	cmp	r3, r2
  301d0e:	d3f1      	bcc.n	301cf4 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0x2c>
  301d10:	2308      	movs	r3, #8
  301d12:	191b      	adds	r3, r3, r4
  301d14:	1c19      	adds	r1, r3, #0
  301d16:	1c30      	adds	r0, r6, #0
  301d18:	4698      	mov	r8, r3
  301d1a:	f7c7 f9a9 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301d1e:	2301      	movs	r3, #1
  301d20:	9301      	str	r3, [sp, #4]
  301d22:	783b      	ldrb	r3, [r7, #0]
  301d24:	2b00      	cmp	r3, #0
  301d26:	d110      	bne.n	301d4a <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0x82>
  301d28:	1c22      	adds	r2, r4, #0
  301d2a:	4643      	mov	r3, r8
  301d2c:	320b      	adds	r2, #11
  301d2e:	7810      	ldrb	r0, [r2, #0]
  301d30:	7819      	ldrb	r1, [r3, #0]
  301d32:	4041      	eors	r1, r0
  301d34:	7019      	strb	r1, [r3, #0]
  301d36:	7810      	ldrb	r0, [r2, #0]
  301d38:	4041      	eors	r1, r0
  301d3a:	7011      	strb	r1, [r2, #0]
  301d3c:	7818      	ldrb	r0, [r3, #0]
  301d3e:	3a01      	subs	r2, #1
  301d40:	4041      	eors	r1, r0
  301d42:	7019      	strb	r1, [r3, #0]
  301d44:	3301      	adds	r3, #1
  301d46:	4293      	cmp	r3, r2
  301d48:	d3f1      	bcc.n	301d2e <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0x66>
  301d4a:	68e0      	ldr	r0, [r4, #12]
  301d4c:	2800      	cmp	r0, #0
  301d4e:	d001      	beq.n	301d54 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0x8c>
  301d50:	f77f fb62 	bl	281418 <_ZdaPv>
  301d54:	68a0      	ldr	r0, [r4, #8]
  301d56:	490c      	ldr	r1, [pc, #48]	(301d88 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0xc0>)
  301d58:	4a0c      	ldr	r2, [pc, #48]	(301d8c <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0xc4>)
  301d5a:	2302      	movs	r3, #2
  301d5c:	1869      	adds	r1, r5, r1
  301d5e:	3001      	adds	r0, #1
  301d60:	f77f fbde 	bl	281520 <_Z11CustomAllocjPKcii>
  301d64:	68a2      	ldr	r2, [r4, #8]
  301d66:	1c01      	adds	r1, r0, #0
  301d68:	60e0      	str	r0, [r4, #12]
  301d6a:	2300      	movs	r3, #0
  301d6c:	1c30      	adds	r0, r6, #0
  301d6e:	f77f fd8b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301d72:	68e2      	ldr	r2, [r4, #12]
  301d74:	68a3      	ldr	r3, [r4, #8]
  301d76:	2100      	movs	r1, #0
  301d78:	b002      	add	sp, #8
  301d7a:	54d1      	strb	r1, [r2, r3]
  301d7c:	bc04      	pop	{r2}
  301d7e:	4690      	mov	r8, r2
  301d80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301d82:	46c0      	nop			(mov r8, r8)
  301d84:	00371e9a 	.word	0x00371e9a
  301d88:	fff48c6c 	.word	0xfff48c6c
  301d8c:	000002ab 	.word	0x000002ab
