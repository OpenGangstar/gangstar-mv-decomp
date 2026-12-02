/* _ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase
 * Data::ActorSteerTowardDeepWater::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68895
 * Address: 0x002ffcb5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSteerTowardDeepWater
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68895
 * Status: analysis listing
 */

002ffcb4 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase>:
  2ffcb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ffcb6:	4647      	mov	r7, r8
  2ffcb8:	b480      	push	{r7}
  2ffcba:	1d03      	adds	r3, r0, #4
  2ffcbc:	b082      	sub	sp, #8
  2ffcbe:	1c04      	adds	r4, r0, #0
  2ffcc0:	1c0e      	adds	r6, r1, #0
  2ffcc2:	1c08      	adds	r0, r1, #0
  2ffcc4:	1c19      	adds	r1, r3, #0
  2ffcc6:	4698      	mov	r8, r3
  2ffcc8:	f7c9 f9ca 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ffccc:	2301      	movs	r3, #1
  2ffcce:	9301      	str	r3, [sp, #4]
  2ffcd0:	af01      	add	r7, sp, #4
  2ffcd2:	4d27      	ldr	r5, [pc, #156]	(2ffd70 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0xbc>)
  2ffcd4:	783b      	ldrb	r3, [r7, #0]
  2ffcd6:	447d      	add	r5, pc
  2ffcd8:	2b00      	cmp	r3, #0
  2ffcda:	d10f      	bne.n	2ffcfc <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0x48>
  2ffcdc:	4643      	mov	r3, r8
  2ffcde:	1de2      	adds	r2, r4, #7
  2ffce0:	7810      	ldrb	r0, [r2, #0]
  2ffce2:	7819      	ldrb	r1, [r3, #0]
  2ffce4:	4041      	eors	r1, r0
  2ffce6:	7019      	strb	r1, [r3, #0]
  2ffce8:	7810      	ldrb	r0, [r2, #0]
  2ffcea:	4041      	eors	r1, r0
  2ffcec:	7011      	strb	r1, [r2, #0]
  2ffcee:	7818      	ldrb	r0, [r3, #0]
  2ffcf0:	3a01      	subs	r2, #1
  2ffcf2:	4041      	eors	r1, r0
  2ffcf4:	7019      	strb	r1, [r3, #0]
  2ffcf6:	3301      	adds	r3, #1
  2ffcf8:	4293      	cmp	r3, r2
  2ffcfa:	d3f1      	bcc.n	2ffce0 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0x2c>
  2ffcfc:	2308      	movs	r3, #8
  2ffcfe:	191b      	adds	r3, r3, r4
  2ffd00:	1c19      	adds	r1, r3, #0
  2ffd02:	1c30      	adds	r0, r6, #0
  2ffd04:	4698      	mov	r8, r3
  2ffd06:	f7c9 f9b3 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ffd0a:	2301      	movs	r3, #1
  2ffd0c:	9301      	str	r3, [sp, #4]
  2ffd0e:	783b      	ldrb	r3, [r7, #0]
  2ffd10:	2b00      	cmp	r3, #0
  2ffd12:	d110      	bne.n	2ffd36 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0x82>
  2ffd14:	1c22      	adds	r2, r4, #0
  2ffd16:	4643      	mov	r3, r8
  2ffd18:	320b      	adds	r2, #11
  2ffd1a:	7810      	ldrb	r0, [r2, #0]
  2ffd1c:	7819      	ldrb	r1, [r3, #0]
  2ffd1e:	4041      	eors	r1, r0
  2ffd20:	7019      	strb	r1, [r3, #0]
  2ffd22:	7810      	ldrb	r0, [r2, #0]
  2ffd24:	4041      	eors	r1, r0
  2ffd26:	7011      	strb	r1, [r2, #0]
  2ffd28:	7818      	ldrb	r0, [r3, #0]
  2ffd2a:	3a01      	subs	r2, #1
  2ffd2c:	4041      	eors	r1, r0
  2ffd2e:	7019      	strb	r1, [r3, #0]
  2ffd30:	3301      	adds	r3, #1
  2ffd32:	4293      	cmp	r3, r2
  2ffd34:	d3f1      	bcc.n	2ffd1a <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0x66>
  2ffd36:	68e0      	ldr	r0, [r4, #12]
  2ffd38:	2800      	cmp	r0, #0
  2ffd3a:	d001      	beq.n	2ffd40 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0x8c>
  2ffd3c:	f781 fb6c 	bl	281418 <_ZdaPv>
  2ffd40:	68a0      	ldr	r0, [r4, #8]
  2ffd42:	490c      	ldr	r1, [pc, #48]	(2ffd74 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0xc0>)
  2ffd44:	4a0c      	ldr	r2, [pc, #48]	(2ffd78 <_ZN4Data25ActorSteerTowardDeepWater4readEP11IStreamBase+0xc4>)
  2ffd46:	2302      	movs	r3, #2
  2ffd48:	1869      	adds	r1, r5, r1
  2ffd4a:	3001      	adds	r0, #1
  2ffd4c:	f781 fbe8 	bl	281520 <_Z11CustomAllocjPKcii>
  2ffd50:	68a2      	ldr	r2, [r4, #8]
  2ffd52:	1c01      	adds	r1, r0, #0
  2ffd54:	60e0      	str	r0, [r4, #12]
  2ffd56:	2300      	movs	r3, #0
  2ffd58:	1c30      	adds	r0, r6, #0
  2ffd5a:	f781 fd95 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ffd5e:	68e2      	ldr	r2, [r4, #12]
  2ffd60:	68a3      	ldr	r3, [r4, #8]
  2ffd62:	2100      	movs	r1, #0
  2ffd64:	b002      	add	sp, #8
  2ffd66:	54d1      	strb	r1, [r2, r3]
  2ffd68:	bc04      	pop	{r2}
  2ffd6a:	4690      	mov	r8, r2
  2ffd6c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ffd6e:	46c0      	nop			(mov r8, r8)
  2ffd70:	00373eae 	.word	0x00373eae
  2ffd74:	fff48c6c 	.word	0xfff48c6c
  2ffd78:	0000048d 	.word	0x0000048d
