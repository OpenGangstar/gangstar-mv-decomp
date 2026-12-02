/* appResume
 * appResume
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58294
 * Address: 0x00372c85  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58294
 * Status: analysis listing
 */

00372c84 <appResume>:
  372c84:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  372c86:	4c33      	ldr	r4, [pc, #204]	(372d54 <appResume+0xd0>)
  372c88:	1c0e      	adds	r6, r1, #0
  372c8a:	4f33      	ldr	r7, [pc, #204]	(372d58 <appResume+0xd4>)
  372c8c:	4933      	ldr	r1, [pc, #204]	(372d5c <appResume+0xd8>)
  372c8e:	447c      	add	r4, pc
  372c90:	1c05      	adds	r5, r0, #0
  372c92:	1861      	adds	r1, r4, r1
  372c94:	19e0      	adds	r0, r4, r7
  372c96:	f000 fdc3 	bl	373820 <appDebugLog>
  372c9a:	f001 fb55 	bl	374348 <nativeGetDeviceSoundType>
  372c9e:	2800      	cmp	r0, #0
  372ca0:	d118      	bne.n	372cd4 <appResume+0x50>
  372ca2:	4b2f      	ldr	r3, [pc, #188]	(372d60 <appResume+0xdc>)
  372ca4:	2200      	movs	r2, #0
  372ca6:	58e3      	ldr	r3, [r4, r3]
  372ca8:	701a      	strb	r2, [r3, #0]
  372caa:	1eab      	subs	r3, r5, #2
  372cac:	425a      	negs	r2, r3
  372cae:	4153      	adcs	r3, r2
  372cb0:	2e01      	cmp	r6, #1
  372cb2:	d004      	beq.n	372cbe <appResume+0x3a>
  372cb4:	2d01      	cmp	r5, #1
  372cb6:	d016      	beq.n	372ce6 <appResume+0x62>
  372cb8:	2b00      	cmp	r3, #0
  372cba:	d12e      	bne.n	372d1a <appResume+0x96>
  372cbc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  372cbe:	2b00      	cmp	r3, #0
  372cc0:	d0f8      	beq.n	372cb4 <appResume+0x30>
  372cc2:	4b28      	ldr	r3, [pc, #160]	(372d64 <appResume+0xe0>)
  372cc4:	58e3      	ldr	r3, [r4, r3]
  372cc6:	681b      	ldr	r3, [r3, #0]
  372cc8:	2b00      	cmp	r3, #0
  372cca:	ddf7      	ble.n	372cbc <appResume+0x38>
  372ccc:	2001      	movs	r0, #1
  372cce:	f1a2 f9df 	bl	515090 <_Z19OnInternalInterruptb>
  372cd2:	e7f3      	b.n	372cbc <appResume+0x38>
  372cd4:	f001 fb38 	bl	374348 <nativeGetDeviceSoundType>
  372cd8:	2801      	cmp	r0, #1
  372cda:	d0e2      	beq.n	372ca2 <appResume+0x1e>
  372cdc:	4b20      	ldr	r3, [pc, #128]	(372d60 <appResume+0xdc>)
  372cde:	2201      	movs	r2, #1
  372ce0:	58e3      	ldr	r3, [r4, r3]
  372ce2:	701a      	strb	r2, [r3, #0]
  372ce4:	e7e1      	b.n	372caa <appResume+0x26>
  372ce6:	4d1f      	ldr	r5, [pc, #124]	(372d64 <appResume+0xe0>)
  372ce8:	5963      	ldr	r3, [r4, r5]
  372cea:	681b      	ldr	r3, [r3, #0]
  372cec:	2e01      	cmp	r6, #1
  372cee:	dd2e      	ble.n	372d4e <appResume+0xca>
  372cf0:	491d      	ldr	r1, [pc, #116]	(372d68 <appResume+0xe4>)
  372cf2:	19e0      	adds	r0, r4, r7
  372cf4:	1861      	adds	r1, r4, r1
  372cf6:	f000 fd93 	bl	373820 <appDebugLog>
  372cfa:	f1a2 f9bb 	bl	515074 <_Z13ResumeFromIntv>
  372cfe:	5963      	ldr	r3, [r4, r5]
  372d00:	681b      	ldr	r3, [r3, #0]
  372d02:	5962      	ldr	r2, [r4, r5]
  372d04:	3301      	adds	r3, #1
  372d06:	6013      	str	r3, [r2, #0]
  372d08:	4b18      	ldr	r3, [pc, #96]	(372d6c <appResume+0xe8>)
  372d0a:	2200      	movs	r2, #0
  372d0c:	58e3      	ldr	r3, [r4, r3]
  372d0e:	701a      	strb	r2, [r3, #0]
  372d10:	4b17      	ldr	r3, [pc, #92]	(372d70 <appResume+0xec>)
  372d12:	2203      	movs	r2, #3
  372d14:	58e3      	ldr	r3, [r4, r3]
  372d16:	601a      	str	r2, [r3, #0]
  372d18:	e7d0      	b.n	372cbc <appResume+0x38>
  372d1a:	2064      	movs	r0, #100
  372d1c:	f70e fcd4 	bl	2816c8 <_Znaj>
  372d20:	4b10      	ldr	r3, [pc, #64]	(372d64 <appResume+0xe0>)
  372d22:	4914      	ldr	r1, [pc, #80]	(372d74 <appResume+0xf0>)
  372d24:	1c05      	adds	r5, r0, #0
  372d26:	58e6      	ldr	r6, [r4, r3]
  372d28:	1861      	adds	r1, r4, r1
  372d2a:	6832      	ldr	r2, [r6, #0]
  372d2c:	f70c e8d8 	blx	27eee0 <_stack+0x1feee0>
  372d30:	4811      	ldr	r0, [pc, #68]	(372d78 <appResume+0xf4>)
  372d32:	1c29      	adds	r1, r5, #0
  372d34:	1820      	adds	r0, r4, r0
  372d36:	f000 fd73 	bl	373820 <appDebugLog>
  372d3a:	1c28      	adds	r0, r5, #0
  372d3c:	f70e fb72 	bl	281424 <_ZdlPv>
  372d40:	6833      	ldr	r3, [r6, #0]
  372d42:	2b00      	cmp	r3, #0
  372d44:	ddba      	ble.n	372cbc <appResume+0x38>
  372d46:	2000      	movs	r0, #0
  372d48:	f1a2 f9a2 	bl	515090 <_Z19OnInternalInterruptb>
  372d4c:	e7b6      	b.n	372cbc <appResume+0x38>
  372d4e:	2b00      	cmp	r3, #0
  372d50:	dcce      	bgt.n	372cf0 <appResume+0x6c>
  372d52:	e7d6      	b.n	372d02 <appResume+0x7e>
  372d54:	00300ef6 	.word	0x00300ef6
  372d58:	fff43a64 	.word	0xfff43a64
  372d5c:	fff51f7c 	.word	0xfff51f7c
  372d60:	00000a90 	.word	0x00000a90
  372d64:	00002b0c 	.word	0x00002b0c
  372d68:	fff51f88 	.word	0xfff51f88
  372d6c:	00001248 	.word	0x00001248
  372d70:	000013c0 	.word	0x000013c0
  372d74:	fff51f9c 	.word	0xfff51f9c
  372d78:	fff4489c 	.word	0xfff4489c
