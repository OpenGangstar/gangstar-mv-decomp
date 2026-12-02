/* _ZN4Data12PlayerSwitch4readEP11IStreamBase
 * Data::PlayerSwitch::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60861
 * Address: 0x00305ce1  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerSwitch
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60861
 * Status: analysis listing
 */

00305ce0 <_ZN4Data12PlayerSwitch4readEP11IStreamBase>:
  305ce0:	b5f0      	push	{r4, r5, r6, r7, lr}
  305ce2:	4647      	mov	r7, r8
  305ce4:	b480      	push	{r7}
  305ce6:	1d03      	adds	r3, r0, #4
  305ce8:	b082      	sub	sp, #8
  305cea:	1c04      	adds	r4, r0, #0
  305cec:	1c0e      	adds	r6, r1, #0
  305cee:	1c08      	adds	r0, r1, #0
  305cf0:	1c19      	adds	r1, r3, #0
  305cf2:	4698      	mov	r8, r3
  305cf4:	f7c3 f9b4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305cf8:	2301      	movs	r3, #1
  305cfa:	9301      	str	r3, [sp, #4]
  305cfc:	af01      	add	r7, sp, #4
  305cfe:	4d27      	ldr	r5, [pc, #156]	(305d9c <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0xbc>)
  305d00:	783b      	ldrb	r3, [r7, #0]
  305d02:	447d      	add	r5, pc
  305d04:	2b00      	cmp	r3, #0
  305d06:	d10f      	bne.n	305d28 <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0x48>
  305d08:	4643      	mov	r3, r8
  305d0a:	1de2      	adds	r2, r4, #7
  305d0c:	7810      	ldrb	r0, [r2, #0]
  305d0e:	7819      	ldrb	r1, [r3, #0]
  305d10:	4041      	eors	r1, r0
  305d12:	7019      	strb	r1, [r3, #0]
  305d14:	7810      	ldrb	r0, [r2, #0]
  305d16:	4041      	eors	r1, r0
  305d18:	7011      	strb	r1, [r2, #0]
  305d1a:	7818      	ldrb	r0, [r3, #0]
  305d1c:	3a01      	subs	r2, #1
  305d1e:	4041      	eors	r1, r0
  305d20:	7019      	strb	r1, [r3, #0]
  305d22:	3301      	adds	r3, #1
  305d24:	4293      	cmp	r3, r2
  305d26:	d3f1      	bcc.n	305d0c <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0x2c>
  305d28:	2308      	movs	r3, #8
  305d2a:	191b      	adds	r3, r3, r4
  305d2c:	1c19      	adds	r1, r3, #0
  305d2e:	1c30      	adds	r0, r6, #0
  305d30:	4698      	mov	r8, r3
  305d32:	f7c3 f99d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  305d36:	2301      	movs	r3, #1
  305d38:	9301      	str	r3, [sp, #4]
  305d3a:	783b      	ldrb	r3, [r7, #0]
  305d3c:	2b00      	cmp	r3, #0
  305d3e:	d110      	bne.n	305d62 <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0x82>
  305d40:	1c22      	adds	r2, r4, #0
  305d42:	4643      	mov	r3, r8
  305d44:	320b      	adds	r2, #11
  305d46:	7810      	ldrb	r0, [r2, #0]
  305d48:	7819      	ldrb	r1, [r3, #0]
  305d4a:	4041      	eors	r1, r0
  305d4c:	7019      	strb	r1, [r3, #0]
  305d4e:	7810      	ldrb	r0, [r2, #0]
  305d50:	4041      	eors	r1, r0
  305d52:	7011      	strb	r1, [r2, #0]
  305d54:	7818      	ldrb	r0, [r3, #0]
  305d56:	3a01      	subs	r2, #1
  305d58:	4041      	eors	r1, r0
  305d5a:	7019      	strb	r1, [r3, #0]
  305d5c:	3301      	adds	r3, #1
  305d5e:	4293      	cmp	r3, r2
  305d60:	d3f1      	bcc.n	305d46 <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0x66>
  305d62:	68e0      	ldr	r0, [r4, #12]
  305d64:	2800      	cmp	r0, #0
  305d66:	d001      	beq.n	305d6c <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0x8c>
  305d68:	f77b fb56 	bl	281418 <_ZdaPv>
  305d6c:	68a0      	ldr	r0, [r4, #8]
  305d6e:	490c      	ldr	r1, [pc, #48]	(305da0 <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0xc0>)
  305d70:	4a0c      	ldr	r2, [pc, #48]	(305da4 <_ZN4Data12PlayerSwitch4readEP11IStreamBase+0xc4>)
  305d72:	2302      	movs	r3, #2
  305d74:	1869      	adds	r1, r5, r1
  305d76:	3001      	adds	r0, #1
  305d78:	f77b fbd2 	bl	281520 <_Z11CustomAllocjPKcii>
  305d7c:	68a2      	ldr	r2, [r4, #8]
  305d7e:	1c01      	adds	r1, r0, #0
  305d80:	60e0      	str	r0, [r4, #12]
  305d82:	2300      	movs	r3, #0
  305d84:	1c30      	adds	r0, r6, #0
  305d86:	f77b fd7f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  305d8a:	68e2      	ldr	r2, [r4, #12]
  305d8c:	68a3      	ldr	r3, [r4, #8]
  305d8e:	2100      	movs	r1, #0
  305d90:	b002      	add	sp, #8
  305d92:	54d1      	strb	r1, [r2, r3]
  305d94:	bc04      	pop	{r2}
  305d96:	4690      	mov	r8, r2
  305d98:	bdf0      	pop	{r4, r5, r6, r7, pc}
  305d9a:	46c0      	nop			(mov r8, r8)
  305d9c:	0036de82 	.word	0x0036de82
  305da0:	fff48c6c 	.word	0xfff48c6c
  305da4:	00000889 	.word	0x00000889
