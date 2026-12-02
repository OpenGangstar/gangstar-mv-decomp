/* _ZN4Data10ActorGuard4readEP11IStreamBase
 * Data::ActorGuard::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54022
 * Address: 0x00302dd1  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGuard
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54022
 * Status: analysis listing
 */

00302dd0 <_ZN4Data10ActorGuard4readEP11IStreamBase>:
  302dd0:	b5f0      	push	{r4, r5, r6, r7, lr}
  302dd2:	4647      	mov	r7, r8
  302dd4:	b480      	push	{r7}
  302dd6:	1d03      	adds	r3, r0, #4
  302dd8:	b082      	sub	sp, #8
  302dda:	1c04      	adds	r4, r0, #0
  302ddc:	1c0e      	adds	r6, r1, #0
  302dde:	1c08      	adds	r0, r1, #0
  302de0:	1c19      	adds	r1, r3, #0
  302de2:	4698      	mov	r8, r3
  302de4:	f7c6 f93c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302de8:	2301      	movs	r3, #1
  302dea:	9301      	str	r3, [sp, #4]
  302dec:	af01      	add	r7, sp, #4
  302dee:	4d27      	ldr	r5, [pc, #156]	(302e8c <_ZN4Data10ActorGuard4readEP11IStreamBase+0xbc>)
  302df0:	783b      	ldrb	r3, [r7, #0]
  302df2:	447d      	add	r5, pc
  302df4:	2b00      	cmp	r3, #0
  302df6:	d10f      	bne.n	302e18 <_ZN4Data10ActorGuard4readEP11IStreamBase+0x48>
  302df8:	4643      	mov	r3, r8
  302dfa:	1de2      	adds	r2, r4, #7
  302dfc:	7810      	ldrb	r0, [r2, #0]
  302dfe:	7819      	ldrb	r1, [r3, #0]
  302e00:	4041      	eors	r1, r0
  302e02:	7019      	strb	r1, [r3, #0]
  302e04:	7810      	ldrb	r0, [r2, #0]
  302e06:	4041      	eors	r1, r0
  302e08:	7011      	strb	r1, [r2, #0]
  302e0a:	7818      	ldrb	r0, [r3, #0]
  302e0c:	3a01      	subs	r2, #1
  302e0e:	4041      	eors	r1, r0
  302e10:	7019      	strb	r1, [r3, #0]
  302e12:	3301      	adds	r3, #1
  302e14:	4293      	cmp	r3, r2
  302e16:	d3f1      	bcc.n	302dfc <_ZN4Data10ActorGuard4readEP11IStreamBase+0x2c>
  302e18:	2308      	movs	r3, #8
  302e1a:	191b      	adds	r3, r3, r4
  302e1c:	1c19      	adds	r1, r3, #0
  302e1e:	1c30      	adds	r0, r6, #0
  302e20:	4698      	mov	r8, r3
  302e22:	f7c6 f925 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302e26:	2301      	movs	r3, #1
  302e28:	9301      	str	r3, [sp, #4]
  302e2a:	783b      	ldrb	r3, [r7, #0]
  302e2c:	2b00      	cmp	r3, #0
  302e2e:	d110      	bne.n	302e52 <_ZN4Data10ActorGuard4readEP11IStreamBase+0x82>
  302e30:	1c22      	adds	r2, r4, #0
  302e32:	4643      	mov	r3, r8
  302e34:	320b      	adds	r2, #11
  302e36:	7810      	ldrb	r0, [r2, #0]
  302e38:	7819      	ldrb	r1, [r3, #0]
  302e3a:	4041      	eors	r1, r0
  302e3c:	7019      	strb	r1, [r3, #0]
  302e3e:	7810      	ldrb	r0, [r2, #0]
  302e40:	4041      	eors	r1, r0
  302e42:	7011      	strb	r1, [r2, #0]
  302e44:	7818      	ldrb	r0, [r3, #0]
  302e46:	3a01      	subs	r2, #1
  302e48:	4041      	eors	r1, r0
  302e4a:	7019      	strb	r1, [r3, #0]
  302e4c:	3301      	adds	r3, #1
  302e4e:	4293      	cmp	r3, r2
  302e50:	d3f1      	bcc.n	302e36 <_ZN4Data10ActorGuard4readEP11IStreamBase+0x66>
  302e52:	68e0      	ldr	r0, [r4, #12]
  302e54:	2800      	cmp	r0, #0
  302e56:	d001      	beq.n	302e5c <_ZN4Data10ActorGuard4readEP11IStreamBase+0x8c>
  302e58:	f77e fade 	bl	281418 <_ZdaPv>
  302e5c:	68a0      	ldr	r0, [r4, #8]
  302e5e:	490c      	ldr	r1, [pc, #48]	(302e90 <_ZN4Data10ActorGuard4readEP11IStreamBase+0xc0>)
  302e60:	228d      	movs	r2, #141
  302e62:	0092      	lsls	r2, r2, #2
  302e64:	1869      	adds	r1, r5, r1
  302e66:	2302      	movs	r3, #2
  302e68:	3001      	adds	r0, #1
  302e6a:	f77e fb59 	bl	281520 <_Z11CustomAllocjPKcii>
  302e6e:	68a2      	ldr	r2, [r4, #8]
  302e70:	1c01      	adds	r1, r0, #0
  302e72:	60e0      	str	r0, [r4, #12]
  302e74:	2300      	movs	r3, #0
  302e76:	1c30      	adds	r0, r6, #0
  302e78:	f77e fd06 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302e7c:	68e2      	ldr	r2, [r4, #12]
  302e7e:	68a3      	ldr	r3, [r4, #8]
  302e80:	2100      	movs	r1, #0
  302e82:	b002      	add	sp, #8
  302e84:	54d1      	strb	r1, [r2, r3]
  302e86:	bc04      	pop	{r2}
  302e88:	4690      	mov	r8, r2
  302e8a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302e8c:	00370d92 	.word	0x00370d92
  302e90:	fff48c6c 	.word	0xfff48c6c
