/* _ZN4Data16ActorLowerWeapon4readEP11IStreamBase
 * Data::ActorLowerWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46520
 * Address: 0x00301b21  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorLowerWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46520
 * Status: analysis listing
 */

00301b20 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase>:
  301b20:	b5f0      	push	{r4, r5, r6, r7, lr}
  301b22:	4647      	mov	r7, r8
  301b24:	b480      	push	{r7}
  301b26:	1d03      	adds	r3, r0, #4
  301b28:	b082      	sub	sp, #8
  301b2a:	1c04      	adds	r4, r0, #0
  301b2c:	1c0e      	adds	r6, r1, #0
  301b2e:	1c08      	adds	r0, r1, #0
  301b30:	1c19      	adds	r1, r3, #0
  301b32:	4698      	mov	r8, r3
  301b34:	f7c7 fa94 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  301b38:	2301      	movs	r3, #1
  301b3a:	9301      	str	r3, [sp, #4]
  301b3c:	af01      	add	r7, sp, #4
  301b3e:	4d27      	ldr	r5, [pc, #156]	(301bdc <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0xbc>)
  301b40:	783b      	ldrb	r3, [r7, #0]
  301b42:	447d      	add	r5, pc
  301b44:	2b00      	cmp	r3, #0
  301b46:	d10f      	bne.n	301b68 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0x48>
  301b48:	4643      	mov	r3, r8
  301b4a:	1de2      	adds	r2, r4, #7
  301b4c:	7810      	ldrb	r0, [r2, #0]
  301b4e:	7819      	ldrb	r1, [r3, #0]
  301b50:	4041      	eors	r1, r0
  301b52:	7019      	strb	r1, [r3, #0]
  301b54:	7810      	ldrb	r0, [r2, #0]
  301b56:	4041      	eors	r1, r0
  301b58:	7011      	strb	r1, [r2, #0]
  301b5a:	7818      	ldrb	r0, [r3, #0]
  301b5c:	3a01      	subs	r2, #1
  301b5e:	4041      	eors	r1, r0
  301b60:	7019      	strb	r1, [r3, #0]
  301b62:	3301      	adds	r3, #1
  301b64:	4293      	cmp	r3, r2
  301b66:	d3f1      	bcc.n	301b4c <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0x2c>
  301b68:	2308      	movs	r3, #8
  301b6a:	191b      	adds	r3, r3, r4
  301b6c:	1c19      	adds	r1, r3, #0
  301b6e:	1c30      	adds	r0, r6, #0
  301b70:	4698      	mov	r8, r3
  301b72:	f7c7 fa7d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301b76:	2301      	movs	r3, #1
  301b78:	9301      	str	r3, [sp, #4]
  301b7a:	783b      	ldrb	r3, [r7, #0]
  301b7c:	2b00      	cmp	r3, #0
  301b7e:	d110      	bne.n	301ba2 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0x82>
  301b80:	1c22      	adds	r2, r4, #0
  301b82:	4643      	mov	r3, r8
  301b84:	320b      	adds	r2, #11
  301b86:	7810      	ldrb	r0, [r2, #0]
  301b88:	7819      	ldrb	r1, [r3, #0]
  301b8a:	4041      	eors	r1, r0
  301b8c:	7019      	strb	r1, [r3, #0]
  301b8e:	7810      	ldrb	r0, [r2, #0]
  301b90:	4041      	eors	r1, r0
  301b92:	7011      	strb	r1, [r2, #0]
  301b94:	7818      	ldrb	r0, [r3, #0]
  301b96:	3a01      	subs	r2, #1
  301b98:	4041      	eors	r1, r0
  301b9a:	7019      	strb	r1, [r3, #0]
  301b9c:	3301      	adds	r3, #1
  301b9e:	4293      	cmp	r3, r2
  301ba0:	d3f1      	bcc.n	301b86 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0x66>
  301ba2:	68e0      	ldr	r0, [r4, #12]
  301ba4:	2800      	cmp	r0, #0
  301ba6:	d001      	beq.n	301bac <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0x8c>
  301ba8:	f77f fc36 	bl	281418 <_ZdaPv>
  301bac:	68a0      	ldr	r0, [r4, #8]
  301bae:	490c      	ldr	r1, [pc, #48]	(301be0 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0xc0>)
  301bb0:	4a0c      	ldr	r2, [pc, #48]	(301be4 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0xc4>)
  301bb2:	2302      	movs	r3, #2
  301bb4:	1869      	adds	r1, r5, r1
  301bb6:	3001      	adds	r0, #1
  301bb8:	f77f fcb2 	bl	281520 <_Z11CustomAllocjPKcii>
  301bbc:	68a2      	ldr	r2, [r4, #8]
  301bbe:	1c01      	adds	r1, r0, #0
  301bc0:	60e0      	str	r0, [r4, #12]
  301bc2:	2300      	movs	r3, #0
  301bc4:	1c30      	adds	r0, r6, #0
  301bc6:	f77f fe5f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301bca:	68e2      	ldr	r2, [r4, #12]
  301bcc:	68a3      	ldr	r3, [r4, #8]
  301bce:	2100      	movs	r1, #0
  301bd0:	b002      	add	sp, #8
  301bd2:	54d1      	strb	r1, [r2, r3]
  301bd4:	bc04      	pop	{r2}
  301bd6:	4690      	mov	r8, r2
  301bd8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  301bda:	46c0      	nop			(mov r8, r8)
  301bdc:	00372042 	.word	0x00372042
  301be0:	fff48c6c 	.word	0xfff48c6c
  301be4:	00000267 	.word	0x00000267
