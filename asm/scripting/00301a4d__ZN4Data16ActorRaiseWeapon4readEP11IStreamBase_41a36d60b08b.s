/* _ZN4Data16ActorRaiseWeapon4readEP11IStreamBase
 * Data::ActorRaiseWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60122
 * Address: 0x00301a4d  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRaiseWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60122
 * Status: analysis listing
 */

00301a4c <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase>:
  301a4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  301a4e:	4647      	mov	r7, r8
  301a50:	b480      	push	{r7}
  301a52:	1d03      	adds	r3, r0, #4
  301a54:	b082      	sub	sp, #8
  301a56:	1c04      	adds	r4, r0, #0
  301a58:	1c0e      	adds	r6, r1, #0
  301a5a:	1c08      	adds	r0, r1, #0
  301a5c:	1c19      	adds	r1, r3, #0
  301a5e:	4698      	mov	r8, r3
  301a60:	f7c7 fafe 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301a64:	2301      	movs	r3, #1
  301a66:	9301      	str	r3, [sp, #4]
  301a68:	af01      	add	r7, sp, #4
  301a6a:	4d27      	ldr	r5, [pc, #156]	(301b08 <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0xbc>)
  301a6c:	783b      	ldrb	r3, [r7, #0]
  301a6e:	447d      	add	r5, pc
  301a70:	2b00      	cmp	r3, #0
  301a72:	d10f      	bne.n	301a94 <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0x48>
  301a74:	4643      	mov	r3, r8
  301a76:	1de2      	adds	r2, r4, #7
  301a78:	7810      	ldrb	r0, [r2, #0]
  301a7a:	7819      	ldrb	r1, [r3, #0]
  301a7c:	4041      	eors	r1, r0
  301a7e:	7019      	strb	r1, [r3, #0]
  301a80:	7810      	ldrb	r0, [r2, #0]
  301a82:	4041      	eors	r1, r0
  301a84:	7011      	strb	r1, [r2, #0]
  301a86:	7818      	ldrb	r0, [r3, #0]
  301a88:	3a01      	subs	r2, #1
  301a8a:	4041      	eors	r1, r0
  301a8c:	7019      	strb	r1, [r3, #0]
  301a8e:	3301      	adds	r3, #1
  301a90:	4293      	cmp	r3, r2
  301a92:	d3f1      	bcc.n	301a78 <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0x2c>
  301a94:	2308      	movs	r3, #8
  301a96:	191b      	adds	r3, r3, r4
  301a98:	1c19      	adds	r1, r3, #0
  301a9a:	1c30      	adds	r0, r6, #0
  301a9c:	4698      	mov	r8, r3
  301a9e:	f7c7 fae7 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301aa2:	2301      	movs	r3, #1
  301aa4:	9301      	str	r3, [sp, #4]
  301aa6:	783b      	ldrb	r3, [r7, #0]
  301aa8:	2b00      	cmp	r3, #0
  301aaa:	d110      	bne.n	301ace <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0x82>
  301aac:	1c22      	adds	r2, r4, #0
  301aae:	4643      	mov	r3, r8
  301ab0:	320b      	adds	r2, #11
  301ab2:	7810      	ldrb	r0, [r2, #0]
  301ab4:	7819      	ldrb	r1, [r3, #0]
  301ab6:	4041      	eors	r1, r0
  301ab8:	7019      	strb	r1, [r3, #0]
  301aba:	7810      	ldrb	r0, [r2, #0]
  301abc:	4041      	eors	r1, r0
  301abe:	7011      	strb	r1, [r2, #0]
  301ac0:	7818      	ldrb	r0, [r3, #0]
  301ac2:	3a01      	subs	r2, #1
  301ac4:	4041      	eors	r1, r0
  301ac6:	7019      	strb	r1, [r3, #0]
  301ac8:	3301      	adds	r3, #1
  301aca:	4293      	cmp	r3, r2
  301acc:	d3f1      	bcc.n	301ab2 <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0x66>
  301ace:	68e0      	ldr	r0, [r4, #12]
  301ad0:	2800      	cmp	r0, #0
  301ad2:	d001      	beq.n	301ad8 <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0x8c>
  301ad4:	f77f fca0 	bl	281418 <_ZdaPv>
  301ad8:	68a0      	ldr	r0, [r4, #8]
  301ada:	490c      	ldr	r1, [pc, #48]	(301b0c <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0xc0>)
  301adc:	4a0c      	ldr	r2, [pc, #48]	(301b10 <_ZN4Data16ActorRaiseWeapon4readEP11IStreamBase+0xc4>)
  301ade:	2302      	movs	r3, #2
  301ae0:	1869      	adds	r1, r5, r1
  301ae2:	3001      	adds	r0, #1
  301ae4:	f77f fd1c 	bl	281520 <_Z11CustomAllocjPKcii>
  301ae8:	68a2      	ldr	r2, [r4, #8]
  301aea:	1c01      	adds	r1, r0, #0
  301aec:	60e0      	str	r0, [r4, #12]
  301aee:	2300      	movs	r3, #0
  301af0:	1c30      	adds	r0, r6, #0
  301af2:	f77f fec9 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301af6:	68e2      	ldr	r2, [r4, #12]
  301af8:	68a3      	ldr	r3, [r4, #8]
  301afa:	2100      	movs	r1, #0
  301afc:	b002      	add	sp, #8
  301afe:	54d1      	strb	r1, [r2, r3]
  301b00:	bc04      	pop	{r2}
  301b02:	4690      	mov	r8, r2
  301b04:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301b06:	46c0      	nop			(mov r8, r8)
  301b08:	00372116 	.word	0x00372116
  301b0c:	fff48c6c 	.word	0xfff48c6c
  301b10:	000002e6 	.word	0x000002e6
