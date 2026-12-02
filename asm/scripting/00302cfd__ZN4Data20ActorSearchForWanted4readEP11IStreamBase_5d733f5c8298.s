/* _ZN4Data20ActorSearchForWanted4readEP11IStreamBase
 * Data::ActorSearchForWanted::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70518
 * Address: 0x00302cfd  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSearchForWanted
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70518
 * Status: analysis listing
 */

00302cfc <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase>:
  302cfc:	b5f0      	push	{r4, r5, r6, r7, lr}
  302cfe:	4647      	mov	r7, r8
  302d00:	b480      	push	{r7}
  302d02:	1d03      	adds	r3, r0, #4
  302d04:	b082      	sub	sp, #8
  302d06:	1c04      	adds	r4, r0, #0
  302d08:	1c0e      	adds	r6, r1, #0
  302d0a:	1c08      	adds	r0, r1, #0
  302d0c:	1c19      	adds	r1, r3, #0
  302d0e:	4698      	mov	r8, r3
  302d10:	f7c6 f9a6 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302d14:	2301      	movs	r3, #1
  302d16:	9301      	str	r3, [sp, #4]
  302d18:	af01      	add	r7, sp, #4
  302d1a:	4d27      	ldr	r5, [pc, #156]	(302db8 <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase+0xbc>)
  302d1c:	783b      	ldrb	r3, [r7, #0]
  302d1e:	447d      	add	r5, pc
  302d20:	2b00      	cmp	r3, #0
  302d22:	d10f      	bne.n	302d44 <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase+0x48>
  302d24:	4643      	mov	r3, r8
  302d26:	1de2      	adds	r2, r4, #7
  302d28:	7810      	ldrb	r0, [r2, #0]
  302d2a:	7819      	ldrb	r1, [r3, #0]
  302d2c:	4041      	eors	r1, r0
  302d2e:	7019      	strb	r1, [r3, #0]
  302d30:	7810      	ldrb	r0, [r2, #0]
  302d32:	4041      	eors	r1, r0
  302d34:	7011      	strb	r1, [r2, #0]
  302d36:	7818      	ldrb	r0, [r3, #0]
  302d38:	3a01      	subs	r2, #1
  302d3a:	4041      	eors	r1, r0
  302d3c:	7019      	strb	r1, [r3, #0]
  302d3e:	3301      	adds	r3, #1
  302d40:	4293      	cmp	r3, r2
  302d42:	d3f1      	bcc.n	302d28 <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase+0x2c>
  302d44:	2308      	movs	r3, #8
  302d46:	191b      	adds	r3, r3, r4
  302d48:	1c19      	adds	r1, r3, #0
  302d4a:	1c30      	adds	r0, r6, #0
  302d4c:	4698      	mov	r8, r3
  302d4e:	f7c6 f98f 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302d52:	2301      	movs	r3, #1
  302d54:	9301      	str	r3, [sp, #4]
  302d56:	783b      	ldrb	r3, [r7, #0]
  302d58:	2b00      	cmp	r3, #0
  302d5a:	d110      	bne.n	302d7e <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase+0x82>
  302d5c:	1c22      	adds	r2, r4, #0
  302d5e:	4643      	mov	r3, r8
  302d60:	320b      	adds	r2, #11
  302d62:	7810      	ldrb	r0, [r2, #0]
  302d64:	7819      	ldrb	r1, [r3, #0]
  302d66:	4041      	eors	r1, r0
  302d68:	7019      	strb	r1, [r3, #0]
  302d6a:	7810      	ldrb	r0, [r2, #0]
  302d6c:	4041      	eors	r1, r0
  302d6e:	7011      	strb	r1, [r2, #0]
  302d70:	7818      	ldrb	r0, [r3, #0]
  302d72:	3a01      	subs	r2, #1
  302d74:	4041      	eors	r1, r0
  302d76:	7019      	strb	r1, [r3, #0]
  302d78:	3301      	adds	r3, #1
  302d7a:	4293      	cmp	r3, r2
  302d7c:	d3f1      	bcc.n	302d62 <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase+0x66>
  302d7e:	68e0      	ldr	r0, [r4, #12]
  302d80:	2800      	cmp	r0, #0
  302d82:	d001      	beq.n	302d88 <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase+0x8c>
  302d84:	f77e fb48 	bl	281418 <_ZdaPv>
  302d88:	68a0      	ldr	r0, [r4, #8]
  302d8a:	490c      	ldr	r1, [pc, #48]	(302dbc <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase+0xc0>)
  302d8c:	4a0c      	ldr	r2, [pc, #48]	(302dc0 <_ZN4Data20ActorSearchForWanted4readEP11IStreamBase+0xc4>)
  302d8e:	2302      	movs	r3, #2
  302d90:	1869      	adds	r1, r5, r1
  302d92:	3001      	adds	r0, #1
  302d94:	f77e fbc4 	bl	281520 <_Z11CustomAllocjPKcii>
  302d98:	68a2      	ldr	r2, [r4, #8]
  302d9a:	1c01      	adds	r1, r0, #0
  302d9c:	60e0      	str	r0, [r4, #12]
  302d9e:	2300      	movs	r3, #0
  302da0:	1c30      	adds	r0, r6, #0
  302da2:	f77e fd71 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302da6:	68e2      	ldr	r2, [r4, #12]
  302da8:	68a3      	ldr	r3, [r4, #8]
  302daa:	2100      	movs	r1, #0
  302dac:	b002      	add	sp, #8
  302dae:	54d1      	strb	r1, [r2, r3]
  302db0:	bc04      	pop	{r2}
  302db2:	4690      	mov	r8, r2
  302db4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302db6:	46c0      	nop			(mov r8, r8)
  302db8:	00370e66 	.word	0x00370e66
  302dbc:	fff48c6c 	.word	0xfff48c6c
  302dc0:	0000036b 	.word	0x0000036b
