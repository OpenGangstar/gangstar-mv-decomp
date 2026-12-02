/* _ZN4Data15ActorFaceTarget4readEP11IStreamBase
 * Data::ActorFaceTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63894
 * Address: 0x00302c21  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFaceTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63894
 * Status: analysis listing
 */

00302c20 <_ZN4Data15ActorFaceTarget4readEP11IStreamBase>:
  302c20:	b5f0      	push	{r4, r5, r6, r7, lr}
  302c22:	4647      	mov	r7, r8
  302c24:	b480      	push	{r7}
  302c26:	1d03      	adds	r3, r0, #4
  302c28:	b082      	sub	sp, #8
  302c2a:	1c04      	adds	r4, r0, #0
  302c2c:	1c0d      	adds	r5, r1, #0
  302c2e:	1c08      	adds	r0, r1, #0
  302c30:	1c19      	adds	r1, r3, #0
  302c32:	4698      	mov	r8, r3
  302c34:	f7c6 fa14 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  302c38:	2301      	movs	r3, #1
  302c3a:	9301      	str	r3, [sp, #4]
  302c3c:	af01      	add	r7, sp, #4
  302c3e:	4e29      	ldr	r6, [pc, #164]	(302ce4 <_ZN4Data15ActorFaceTarget4readEP11IStreamBase+0xc4>)
  302c40:	783b      	ldrb	r3, [r7, #0]
  302c42:	447e      	add	r6, pc
  302c44:	2b00      	cmp	r3, #0
  302c46:	d10f      	bne.n	302c68 <_ZN4Data15ActorFaceTarget4readEP11IStreamBase+0x48>
  302c48:	4643      	mov	r3, r8
  302c4a:	1de2      	adds	r2, r4, #7
  302c4c:	7810      	ldrb	r0, [r2, #0]
  302c4e:	7819      	ldrb	r1, [r3, #0]
  302c50:	4041      	eors	r1, r0
  302c52:	7019      	strb	r1, [r3, #0]
  302c54:	7810      	ldrb	r0, [r2, #0]
  302c56:	4041      	eors	r1, r0
  302c58:	7011      	strb	r1, [r2, #0]
  302c5a:	7818      	ldrb	r0, [r3, #0]
  302c5c:	3a01      	subs	r2, #1
  302c5e:	4041      	eors	r1, r0
  302c60:	7019      	strb	r1, [r3, #0]
  302c62:	3301      	adds	r3, #1
  302c64:	4293      	cmp	r3, r2
  302c66:	d3f1      	bcc.n	302c4c <_ZN4Data15ActorFaceTarget4readEP11IStreamBase+0x2c>
  302c68:	1c21      	adds	r1, r4, #0
  302c6a:	3108      	adds	r1, #8
  302c6c:	1c28      	adds	r0, r5, #0
  302c6e:	f7e8 fb07 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  302c72:	230c      	movs	r3, #12
  302c74:	191b      	adds	r3, r3, r4
  302c76:	1c19      	adds	r1, r3, #0
  302c78:	1c28      	adds	r0, r5, #0
  302c7a:	4698      	mov	r8, r3
  302c7c:	f7c6 f9f8 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  302c80:	2301      	movs	r3, #1
  302c82:	9301      	str	r3, [sp, #4]
  302c84:	783b      	ldrb	r3, [r7, #0]
  302c86:	2b00      	cmp	r3, #0
  302c88:	d110      	bne.n	302cac <_ZN4Data15ActorFaceTarget4readEP11IStreamBase+0x8c>
  302c8a:	1c22      	adds	r2, r4, #0
  302c8c:	4643      	mov	r3, r8
  302c8e:	320f      	adds	r2, #15
  302c90:	7810      	ldrb	r0, [r2, #0]
  302c92:	7819      	ldrb	r1, [r3, #0]
  302c94:	4041      	eors	r1, r0
  302c96:	7019      	strb	r1, [r3, #0]
  302c98:	7810      	ldrb	r0, [r2, #0]
  302c9a:	4041      	eors	r1, r0
  302c9c:	7011      	strb	r1, [r2, #0]
  302c9e:	7818      	ldrb	r0, [r3, #0]
  302ca0:	3a01      	subs	r2, #1
  302ca2:	4041      	eors	r1, r0
  302ca4:	7019      	strb	r1, [r3, #0]
  302ca6:	3301      	adds	r3, #1
  302ca8:	4293      	cmp	r3, r2
  302caa:	d3f1      	bcc.n	302c90 <_ZN4Data15ActorFaceTarget4readEP11IStreamBase+0x70>
  302cac:	6920      	ldr	r0, [r4, #16]
  302cae:	2800      	cmp	r0, #0
  302cb0:	d001      	beq.n	302cb6 <_ZN4Data15ActorFaceTarget4readEP11IStreamBase+0x96>
  302cb2:	f77e fbb1 	bl	281418 <_ZdaPv>
  302cb6:	68e0      	ldr	r0, [r4, #12]
  302cb8:	490b      	ldr	r1, [pc, #44]	(302ce8 <_ZN4Data15ActorFaceTarget4readEP11IStreamBase+0xc8>)
  302cba:	4a0c      	ldr	r2, [pc, #48]	(302cec <_ZN4Data15ActorFaceTarget4readEP11IStreamBase+0xcc>)
  302cbc:	2302      	movs	r3, #2
  302cbe:	1871      	adds	r1, r6, r1
  302cc0:	3001      	adds	r0, #1
  302cc2:	f77e fc2d 	bl	281520 <_Z11CustomAllocjPKcii>
  302cc6:	68e2      	ldr	r2, [r4, #12]
  302cc8:	1c01      	adds	r1, r0, #0
  302cca:	6120      	str	r0, [r4, #16]
  302ccc:	2300      	movs	r3, #0
  302cce:	1c28      	adds	r0, r5, #0
  302cd0:	f77e fdda 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  302cd4:	6922      	ldr	r2, [r4, #16]
  302cd6:	68e3      	ldr	r3, [r4, #12]
  302cd8:	2100      	movs	r1, #0
  302cda:	b002      	add	sp, #8
  302cdc:	54d1      	strb	r1, [r2, r3]
  302cde:	bc04      	pop	{r2}
  302ce0:	4690      	mov	r8, r2
  302ce2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  302ce4:	00370f42 	.word	0x00370f42
  302ce8:	fff48c6c 	.word	0xfff48c6c
  302cec:	0000019d 	.word	0x0000019d
