/* _ZN4Data13ActorShutdown4readEP11IStreamBase
 * Data::ActorShutdown::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49935
 * Address: 0x00300d49  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorShutdown
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49935
 * Status: analysis listing
 */

00300d48 <_ZN4Data13ActorShutdown4readEP11IStreamBase>:
  300d48:	b5f0      	push	{r4, r5, r6, r7, lr}
  300d4a:	4647      	mov	r7, r8
  300d4c:	b480      	push	{r7}
  300d4e:	1d03      	adds	r3, r0, #4
  300d50:	b082      	sub	sp, #8
  300d52:	1c04      	adds	r4, r0, #0
  300d54:	1c0e      	adds	r6, r1, #0
  300d56:	1c08      	adds	r0, r1, #0
  300d58:	1c19      	adds	r1, r3, #0
  300d5a:	4698      	mov	r8, r3
  300d5c:	f7c8 f980 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300d60:	2301      	movs	r3, #1
  300d62:	9301      	str	r3, [sp, #4]
  300d64:	af01      	add	r7, sp, #4
  300d66:	4d27      	ldr	r5, [pc, #156]	(300e04 <_ZN4Data13ActorShutdown4readEP11IStreamBase+0xbc>)
  300d68:	783b      	ldrb	r3, [r7, #0]
  300d6a:	447d      	add	r5, pc
  300d6c:	2b00      	cmp	r3, #0
  300d6e:	d10f      	bne.n	300d90 <_ZN4Data13ActorShutdown4readEP11IStreamBase+0x48>
  300d70:	4643      	mov	r3, r8
  300d72:	1de2      	adds	r2, r4, #7
  300d74:	7810      	ldrb	r0, [r2, #0]
  300d76:	7819      	ldrb	r1, [r3, #0]
  300d78:	4041      	eors	r1, r0
  300d7a:	7019      	strb	r1, [r3, #0]
  300d7c:	7810      	ldrb	r0, [r2, #0]
  300d7e:	4041      	eors	r1, r0
  300d80:	7011      	strb	r1, [r2, #0]
  300d82:	7818      	ldrb	r0, [r3, #0]
  300d84:	3a01      	subs	r2, #1
  300d86:	4041      	eors	r1, r0
  300d88:	7019      	strb	r1, [r3, #0]
  300d8a:	3301      	adds	r3, #1
  300d8c:	4293      	cmp	r3, r2
  300d8e:	d3f1      	bcc.n	300d74 <_ZN4Data13ActorShutdown4readEP11IStreamBase+0x2c>
  300d90:	2308      	movs	r3, #8
  300d92:	191b      	adds	r3, r3, r4
  300d94:	1c19      	adds	r1, r3, #0
  300d96:	1c30      	adds	r0, r6, #0
  300d98:	4698      	mov	r8, r3
  300d9a:	f7c8 f969 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300d9e:	2301      	movs	r3, #1
  300da0:	9301      	str	r3, [sp, #4]
  300da2:	783b      	ldrb	r3, [r7, #0]
  300da4:	2b00      	cmp	r3, #0
  300da6:	d110      	bne.n	300dca <_ZN4Data13ActorShutdown4readEP11IStreamBase+0x82>
  300da8:	1c22      	adds	r2, r4, #0
  300daa:	4643      	mov	r3, r8
  300dac:	320b      	adds	r2, #11
  300dae:	7810      	ldrb	r0, [r2, #0]
  300db0:	7819      	ldrb	r1, [r3, #0]
  300db2:	4041      	eors	r1, r0
  300db4:	7019      	strb	r1, [r3, #0]
  300db6:	7810      	ldrb	r0, [r2, #0]
  300db8:	4041      	eors	r1, r0
  300dba:	7011      	strb	r1, [r2, #0]
  300dbc:	7818      	ldrb	r0, [r3, #0]
  300dbe:	3a01      	subs	r2, #1
  300dc0:	4041      	eors	r1, r0
  300dc2:	7019      	strb	r1, [r3, #0]
  300dc4:	3301      	adds	r3, #1
  300dc6:	4293      	cmp	r3, r2
  300dc8:	d3f1      	bcc.n	300dae <_ZN4Data13ActorShutdown4readEP11IStreamBase+0x66>
  300dca:	68e0      	ldr	r0, [r4, #12]
  300dcc:	2800      	cmp	r0, #0
  300dce:	d001      	beq.n	300dd4 <_ZN4Data13ActorShutdown4readEP11IStreamBase+0x8c>
  300dd0:	f780 fb22 	bl	281418 <_ZdaPv>
  300dd4:	68a0      	ldr	r0, [r4, #8]
  300dd6:	490c      	ldr	r1, [pc, #48]	(300e08 <_ZN4Data13ActorShutdown4readEP11IStreamBase+0xc0>)
  300dd8:	4a0c      	ldr	r2, [pc, #48]	(300e0c <_ZN4Data13ActorShutdown4readEP11IStreamBase+0xc4>)
  300dda:	2302      	movs	r3, #2
  300ddc:	1869      	adds	r1, r5, r1
  300dde:	3001      	adds	r0, #1
  300de0:	f780 fb9e 	bl	281520 <_Z11CustomAllocjPKcii>
  300de4:	68a2      	ldr	r2, [r4, #8]
  300de6:	1c01      	adds	r1, r0, #0
  300de8:	60e0      	str	r0, [r4, #12]
  300dea:	2300      	movs	r3, #0
  300dec:	1c30      	adds	r0, r6, #0
  300dee:	f780 fd4b 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  300df2:	68e2      	ldr	r2, [r4, #12]
  300df4:	68a3      	ldr	r3, [r4, #8]
  300df6:	2100      	movs	r1, #0
  300df8:	b002      	add	sp, #8
  300dfa:	54d1      	strb	r1, [r2, r3]
  300dfc:	bc04      	pop	{r2}
  300dfe:	4690      	mov	r8, r2
  300e00:	bdf0      	pop	{r4, r5, r6, r7, pc}
  300e02:	46c0      	nop			(mov r8, r8)
  300e04:	00372e1a 	.word	0x00372e1a
  300e08:	fff48c6c 	.word	0xfff48c6c
  300e0c:	00000402 	.word	0x00000402
