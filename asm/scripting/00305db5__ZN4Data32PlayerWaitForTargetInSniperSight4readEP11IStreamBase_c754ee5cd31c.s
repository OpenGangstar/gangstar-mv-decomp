/* _ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase
 * Data::PlayerWaitForTargetInSniperSight::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48691
 * Address: 0x00305db5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerWaitForTargetInSniperSight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48691
 * Status: analysis listing
 */

00305db4 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase>:
  305db4:	b5f0      	push	{r4, r5, r6, r7, lr}
  305db6:	4647      	mov	r7, r8
  305db8:	b480      	push	{r7}
  305dba:	1d03      	adds	r3, r0, #4
  305dbc:	b082      	sub	sp, #8
  305dbe:	1c04      	adds	r4, r0, #0
  305dc0:	1c0e      	adds	r6, r1, #0
  305dc2:	1c08      	adds	r0, r1, #0
  305dc4:	1c19      	adds	r1, r3, #0
  305dc6:	4698      	mov	r8, r3
  305dc8:	f7c3 f94a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305dcc:	2301      	movs	r3, #1
  305dce:	9301      	str	r3, [sp, #4]
  305dd0:	af01      	add	r7, sp, #4
  305dd2:	4d27      	ldr	r5, [pc, #156]	(305e70 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0xbc>)
  305dd4:	783b      	ldrb	r3, [r7, #0]
  305dd6:	447d      	add	r5, pc
  305dd8:	2b00      	cmp	r3, #0
  305dda:	d10f      	bne.n	305dfc <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0x48>
  305ddc:	4643      	mov	r3, r8
  305dde:	1de2      	adds	r2, r4, #7
  305de0:	7810      	ldrb	r0, [r2, #0]
  305de2:	7819      	ldrb	r1, [r3, #0]
  305de4:	4041      	eors	r1, r0
  305de6:	7019      	strb	r1, [r3, #0]
  305de8:	7810      	ldrb	r0, [r2, #0]
  305dea:	4041      	eors	r1, r0
  305dec:	7011      	strb	r1, [r2, #0]
  305dee:	7818      	ldrb	r0, [r3, #0]
  305df0:	3a01      	subs	r2, #1
  305df2:	4041      	eors	r1, r0
  305df4:	7019      	strb	r1, [r3, #0]
  305df6:	3301      	adds	r3, #1
  305df8:	4293      	cmp	r3, r2
  305dfa:	d3f1      	bcc.n	305de0 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0x2c>
  305dfc:	2308      	movs	r3, #8
  305dfe:	191b      	adds	r3, r3, r4
  305e00:	1c19      	adds	r1, r3, #0
  305e02:	1c30      	adds	r0, r6, #0
  305e04:	4698      	mov	r8, r3
  305e06:	f7c3 f933 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  305e0a:	2301      	movs	r3, #1
  305e0c:	9301      	str	r3, [sp, #4]
  305e0e:	783b      	ldrb	r3, [r7, #0]
  305e10:	2b00      	cmp	r3, #0
  305e12:	d110      	bne.n	305e36 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0x82>
  305e14:	1c22      	adds	r2, r4, #0
  305e16:	4643      	mov	r3, r8
  305e18:	320b      	adds	r2, #11
  305e1a:	7810      	ldrb	r0, [r2, #0]
  305e1c:	7819      	ldrb	r1, [r3, #0]
  305e1e:	4041      	eors	r1, r0
  305e20:	7019      	strb	r1, [r3, #0]
  305e22:	7810      	ldrb	r0, [r2, #0]
  305e24:	4041      	eors	r1, r0
  305e26:	7011      	strb	r1, [r2, #0]
  305e28:	7818      	ldrb	r0, [r3, #0]
  305e2a:	3a01      	subs	r2, #1
  305e2c:	4041      	eors	r1, r0
  305e2e:	7019      	strb	r1, [r3, #0]
  305e30:	3301      	adds	r3, #1
  305e32:	4293      	cmp	r3, r2
  305e34:	d3f1      	bcc.n	305e1a <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0x66>
  305e36:	68e0      	ldr	r0, [r4, #12]
  305e38:	2800      	cmp	r0, #0
  305e3a:	d001      	beq.n	305e40 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0x8c>
  305e3c:	f77b faec 	bl	281418 <_ZdaPv>
  305e40:	68a0      	ldr	r0, [r4, #8]
  305e42:	490c      	ldr	r1, [pc, #48]	(305e74 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0xc0>)
  305e44:	4a0c      	ldr	r2, [pc, #48]	(305e78 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0xc4>)
  305e46:	2302      	movs	r3, #2
  305e48:	1869      	adds	r1, r5, r1
  305e4a:	3001      	adds	r0, #1
  305e4c:	f77b fb68 	bl	281520 <_Z11CustomAllocjPKcii>
  305e50:	68a2      	ldr	r2, [r4, #8]
  305e52:	1c01      	adds	r1, r0, #0
  305e54:	60e0      	str	r0, [r4, #12]
  305e56:	2300      	movs	r3, #0
  305e58:	1c30      	adds	r0, r6, #0
  305e5a:	f77b fd15 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  305e5e:	68e2      	ldr	r2, [r4, #12]
  305e60:	68a3      	ldr	r3, [r4, #8]
  305e62:	2100      	movs	r1, #0
  305e64:	b002      	add	sp, #8
  305e66:	54d1      	strb	r1, [r2, r3]
  305e68:	bc04      	pop	{r2}
  305e6a:	4690      	mov	r8, r2
  305e6c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  305e6e:	46c0      	nop			(mov r8, r8)
  305e70:	0036ddae 	.word	0x0036ddae
  305e74:	fff48c6c 	.word	0xfff48c6c
  305e78:	0000089a 	.word	0x0000089a
