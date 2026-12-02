/* _ZN4Data16ActorMeleeFlinch4readEP11IStreamBase
 * Data::ActorMeleeFlinch::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48365
 * Address: 0x00301d9d  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeFlinch
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48365
 * Status: analysis listing
 */

00301d9c <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase>:
  301d9c:	b5f0      	push	{r4, r5, r6, r7, lr}
  301d9e:	4647      	mov	r7, r8
  301da0:	b480      	push	{r7}
  301da2:	1d03      	adds	r3, r0, #4
  301da4:	b082      	sub	sp, #8
  301da6:	1c04      	adds	r4, r0, #0
  301da8:	1c0e      	adds	r6, r1, #0
  301daa:	1c08      	adds	r0, r1, #0
  301dac:	1c19      	adds	r1, r3, #0
  301dae:	4698      	mov	r8, r3
  301db0:	f7c7 f956 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301db4:	2301      	movs	r3, #1
  301db6:	9301      	str	r3, [sp, #4]
  301db8:	af01      	add	r7, sp, #4
  301dba:	4d27      	ldr	r5, [pc, #156]	(301e58 <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase+0xbc>)
  301dbc:	783b      	ldrb	r3, [r7, #0]
  301dbe:	447d      	add	r5, pc
  301dc0:	2b00      	cmp	r3, #0
  301dc2:	d10f      	bne.n	301de4 <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase+0x48>
  301dc4:	4643      	mov	r3, r8
  301dc6:	1de2      	adds	r2, r4, #7
  301dc8:	7810      	ldrb	r0, [r2, #0]
  301dca:	7819      	ldrb	r1, [r3, #0]
  301dcc:	4041      	eors	r1, r0
  301dce:	7019      	strb	r1, [r3, #0]
  301dd0:	7810      	ldrb	r0, [r2, #0]
  301dd2:	4041      	eors	r1, r0
  301dd4:	7011      	strb	r1, [r2, #0]
  301dd6:	7818      	ldrb	r0, [r3, #0]
  301dd8:	3a01      	subs	r2, #1
  301dda:	4041      	eors	r1, r0
  301ddc:	7019      	strb	r1, [r3, #0]
  301dde:	3301      	adds	r3, #1
  301de0:	4293      	cmp	r3, r2
  301de2:	d3f1      	bcc.n	301dc8 <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase+0x2c>
  301de4:	2308      	movs	r3, #8
  301de6:	191b      	adds	r3, r3, r4
  301de8:	1c19      	adds	r1, r3, #0
  301dea:	1c30      	adds	r0, r6, #0
  301dec:	4698      	mov	r8, r3
  301dee:	f7c7 f93f 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301df2:	2301      	movs	r3, #1
  301df4:	9301      	str	r3, [sp, #4]
  301df6:	783b      	ldrb	r3, [r7, #0]
  301df8:	2b00      	cmp	r3, #0
  301dfa:	d110      	bne.n	301e1e <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase+0x82>
  301dfc:	1c22      	adds	r2, r4, #0
  301dfe:	4643      	mov	r3, r8
  301e00:	320b      	adds	r2, #11
  301e02:	7810      	ldrb	r0, [r2, #0]
  301e04:	7819      	ldrb	r1, [r3, #0]
  301e06:	4041      	eors	r1, r0
  301e08:	7019      	strb	r1, [r3, #0]
  301e0a:	7810      	ldrb	r0, [r2, #0]
  301e0c:	4041      	eors	r1, r0
  301e0e:	7011      	strb	r1, [r2, #0]
  301e10:	7818      	ldrb	r0, [r3, #0]
  301e12:	3a01      	subs	r2, #1
  301e14:	4041      	eors	r1, r0
  301e16:	7019      	strb	r1, [r3, #0]
  301e18:	3301      	adds	r3, #1
  301e1a:	4293      	cmp	r3, r2
  301e1c:	d3f1      	bcc.n	301e02 <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase+0x66>
  301e1e:	68e0      	ldr	r0, [r4, #12]
  301e20:	2800      	cmp	r0, #0
  301e22:	d001      	beq.n	301e28 <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase+0x8c>
  301e24:	f77f faf8 	bl	281418 <_ZdaPv>
  301e28:	68a0      	ldr	r0, [r4, #8]
  301e2a:	490c      	ldr	r1, [pc, #48]	(301e5c <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase+0xc0>)
  301e2c:	4a0c      	ldr	r2, [pc, #48]	(301e60 <_ZN4Data16ActorMeleeFlinch4readEP11IStreamBase+0xc4>)
  301e2e:	2302      	movs	r3, #2
  301e30:	1869      	adds	r1, r5, r1
  301e32:	3001      	adds	r0, #1
  301e34:	f77f fb74 	bl	281520 <_Z11CustomAllocjPKcii>
  301e38:	68a2      	ldr	r2, [r4, #8]
  301e3a:	1c01      	adds	r1, r0, #0
  301e3c:	60e0      	str	r0, [r4, #12]
  301e3e:	2300      	movs	r3, #0
  301e40:	1c30      	adds	r0, r6, #0
  301e42:	f77f fd21 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301e46:	68e2      	ldr	r2, [r4, #12]
  301e48:	68a3      	ldr	r3, [r4, #8]
  301e4a:	2100      	movs	r1, #0
  301e4c:	b002      	add	sp, #8
  301e4e:	54d1      	strb	r1, [r2, r3]
  301e50:	bc04      	pop	{r2}
  301e52:	4690      	mov	r8, r2
  301e54:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301e56:	46c0      	nop			(mov r8, r8)
  301e58:	00371dc6 	.word	0x00371dc6
  301e5c:	fff48c6c 	.word	0xfff48c6c
  301e60:	00000289 	.word	0x00000289
