/* _ZN11AnalogStickC1EP7ASpriteii
 * AnalogStick::AnalogStick(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68976
 * Address: 0x002b8aed  Size: 0x1d4
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68976
 * Status: analysis listing
 */

002b8aec <_ZN11AnalogStickC1EP7ASpriteii>:
  2b8aec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b8aee:	4657      	mov	r7, sl
  2b8af0:	464e      	mov	r6, r9
  2b8af2:	4645      	mov	r5, r8
  2b8af4:	b4e0      	push	{r5, r6, r7}
  2b8af6:	1c1e      	adds	r6, r3, #0
  2b8af8:	4d6d      	ldr	r5, [pc, #436]	(2b8cb0 <_ZN11AnalogStickC1EP7ASpriteii+0x1c4>)
  2b8afa:	2301      	movs	r3, #1
  2b8afc:	1c04      	adds	r4, r0, #0
  2b8afe:	f001 fe55 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2b8b02:	4b6c      	ldr	r3, [pc, #432]	(2b8cb4 <_ZN11AnalogStickC1EP7ASpriteii+0x1c8>)
  2b8b04:	447d      	add	r5, pc
  2b8b06:	6b21      	ldr	r1, [r4, #48]
  2b8b08:	58eb      	ldr	r3, [r5, r3]
  2b8b0a:	2500      	movs	r5, #0
  2b8b0c:	6625      	str	r5, [r4, #96]
  2b8b0e:	1c1a      	adds	r2, r3, #0
  2b8b10:	3208      	adds	r2, #8
  2b8b12:	6022      	str	r2, [r4, #0]
  2b8b14:	3370      	adds	r3, #112
  2b8b16:	324c      	adds	r2, #76
  2b8b18:	6062      	str	r2, [r4, #4]
  2b8b1a:	60a3      	str	r3, [r4, #8]
  2b8b1c:	2264      	movs	r2, #100
  2b8b1e:	2300      	movs	r3, #0
  2b8b20:	54a3      	strb	r3, [r4, r2]
  2b8b22:	2265      	movs	r2, #101
  2b8b24:	54a3      	strb	r3, [r4, r2]
  2b8b26:	2380      	movs	r3, #128
  2b8b28:	50e5      	str	r5, [r4, r3]
  2b8b2a:	2202      	movs	r2, #2
  2b8b2c:	2384      	movs	r3, #132
  2b8b2e:	50e2      	str	r2, [r4, r3]
  2b8b30:	2388      	movs	r3, #136
  2b8b32:	50e6      	str	r6, [r4, r3]
  2b8b34:	66a5      	str	r5, [r4, #104]
  2b8b36:	66e5      	str	r5, [r4, #108]
  2b8b38:	6725      	str	r5, [r4, #112]
  2b8b3a:	6765      	str	r5, [r4, #116]
  2b8b3c:	67a5      	str	r5, [r4, #120]
  2b8b3e:	67e5      	str	r5, [r4, #124]
  2b8b40:	6ae0      	ldr	r0, [r4, #44]
  2b8b42:	469a      	mov	sl, r3
  2b8b44:	f0aa fca8 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2b8b48:	1c03      	adds	r3, r0, #0
  2b8b4a:	7d59      	ldrb	r1, [r3, #21]
  2b8b4c:	7d1a      	ldrb	r2, [r3, #20]
  2b8b4e:	6ae0      	ldr	r0, [r4, #44]
  2b8b50:	0209      	lsls	r1, r1, #8
  2b8b52:	4311      	orrs	r1, r2
  2b8b54:	0409      	lsls	r1, r1, #16
  2b8b56:	1409      	asrs	r1, r1, #16
  2b8b58:	f0aa fca6 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2b8b5c:	1c06      	adds	r6, r0, #0
  2b8b5e:	7903      	ldrb	r3, [r0, #4]
  2b8b60:	7940      	ldrb	r0, [r0, #5]
  2b8b62:	0200      	lsls	r0, r0, #8
  2b8b64:	4318      	orrs	r0, r3
  2b8b66:	0400      	lsls	r0, r0, #16
  2b8b68:	1400      	asrs	r0, r0, #16
  2b8b6a:	f7c6 e912 	blx	27ed90 <_stack+0x1fed90>
  2b8b6e:	1c07      	adds	r7, r0, #0
  2b8b70:	78f0      	ldrb	r0, [r6, #3]
  2b8b72:	78b3      	ldrb	r3, [r6, #2]
  2b8b74:	0200      	lsls	r0, r0, #8
  2b8b76:	4318      	orrs	r0, r3
  2b8b78:	0400      	lsls	r0, r0, #16
  2b8b7a:	1400      	asrs	r0, r0, #16
  2b8b7c:	f7c6 e908 	blx	27ed90 <_stack+0x1fed90>
  2b8b80:	6267      	str	r7, [r4, #36]
  2b8b82:	6220      	str	r0, [r4, #32]
  2b8b84:	7871      	ldrb	r1, [r6, #1]
  2b8b86:	7833      	ldrb	r3, [r6, #0]
  2b8b88:	6ae0      	ldr	r0, [r4, #44]
  2b8b8a:	0209      	lsls	r1, r1, #8
  2b8b8c:	4319      	orrs	r1, r3
  2b8b8e:	f0aa fc91 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2b8b92:	1c07      	adds	r7, r0, #0
  2b8b94:	78f0      	ldrb	r0, [r6, #3]
  2b8b96:	78b3      	ldrb	r3, [r6, #2]
  2b8b98:	79ba      	ldrb	r2, [r7, #6]
  2b8b9a:	0200      	lsls	r0, r0, #8
  2b8b9c:	4318      	orrs	r0, r3
  2b8b9e:	79fb      	ldrb	r3, [r7, #7]
  2b8ba0:	0400      	lsls	r0, r0, #16
  2b8ba2:	1400      	asrs	r0, r0, #16
  2b8ba4:	021b      	lsls	r3, r3, #8
  2b8ba6:	4313      	orrs	r3, r2
  2b8ba8:	041b      	lsls	r3, r3, #16
  2b8baa:	141b      	asrs	r3, r3, #16
  2b8bac:	0fda      	lsrs	r2, r3, #31
  2b8bae:	18d3      	adds	r3, r2, r3
  2b8bb0:	105b      	asrs	r3, r3, #1
  2b8bb2:	3846      	subs	r0, #70
  2b8bb4:	18c0      	adds	r0, r0, r3
  2b8bb6:	f7c6 e8ec 	blx	27ed90 <_stack+0x1fed90>
  2b8bba:	4680      	mov	r8, r0
  2b8bbc:	7970      	ldrb	r0, [r6, #5]
  2b8bbe:	7933      	ldrb	r3, [r6, #4]
  2b8bc0:	7a3a      	ldrb	r2, [r7, #8]
  2b8bc2:	0200      	lsls	r0, r0, #8
  2b8bc4:	4318      	orrs	r0, r3
  2b8bc6:	7a7b      	ldrb	r3, [r7, #9]
  2b8bc8:	0400      	lsls	r0, r0, #16
  2b8bca:	1400      	asrs	r0, r0, #16
  2b8bcc:	021b      	lsls	r3, r3, #8
  2b8bce:	4313      	orrs	r3, r2
  2b8bd0:	041b      	lsls	r3, r3, #16
  2b8bd2:	141b      	asrs	r3, r3, #16
  2b8bd4:	0fda      	lsrs	r2, r3, #31
  2b8bd6:	18d3      	adds	r3, r2, r3
  2b8bd8:	105b      	asrs	r3, r3, #1
  2b8bda:	3846      	subs	r0, #70
  2b8bdc:	18c0      	adds	r0, r0, r3
  2b8bde:	f7c6 e8d8 	blx	27ed90 <_stack+0x1fed90>
  2b8be2:	4935      	ldr	r1, [pc, #212]	(2b8cb8 <_ZN11AnalogStickC1EP7ASpriteii+0x1cc>)
  2b8be4:	1c06      	adds	r6, r0, #0
  2b8be6:	4640      	mov	r0, r8
  2b8be8:	f7c6 e9f8 	blx	27efdc <_stack+0x1fefdc>
  2b8bec:	4932      	ldr	r1, [pc, #200]	(2b8cb8 <_ZN11AnalogStickC1EP7ASpriteii+0x1cc>)
  2b8bee:	4681      	mov	r9, r0
  2b8bf0:	1c30      	adds	r0, r6, #0
  2b8bf2:	f7c6 e9f4 	blx	27efdc <_stack+0x1fefdc>
  2b8bf6:	4643      	mov	r3, r8
  2b8bf8:	6123      	str	r3, [r4, #16]
  2b8bfa:	464b      	mov	r3, r9
  2b8bfc:	61a3      	str	r3, [r4, #24]
  2b8bfe:	4653      	mov	r3, sl
  2b8c00:	58e1      	ldr	r1, [r4, r3]
  2b8c02:	6166      	str	r6, [r4, #20]
  2b8c04:	61e0      	str	r0, [r4, #28]
  2b8c06:	6ae0      	ldr	r0, [r4, #44]
  2b8c08:	f0aa fc46 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2b8c0c:	1c03      	adds	r3, r0, #0
  2b8c0e:	7d59      	ldrb	r1, [r3, #21]
  2b8c10:	7d1a      	ldrb	r2, [r3, #20]
  2b8c12:	6ae0      	ldr	r0, [r4, #44]
  2b8c14:	0209      	lsls	r1, r1, #8
  2b8c16:	4311      	orrs	r1, r2
  2b8c18:	0409      	lsls	r1, r1, #16
  2b8c1a:	1409      	asrs	r1, r1, #16
  2b8c1c:	f0aa fc44 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2b8c20:	66e5      	str	r5, [r4, #108]
  2b8c22:	1c06      	adds	r6, r0, #0
  2b8c24:	6725      	str	r5, [r4, #112]
  2b8c26:	7871      	ldrb	r1, [r6, #1]
  2b8c28:	7833      	ldrb	r3, [r6, #0]
  2b8c2a:	6ae0      	ldr	r0, [r4, #44]
  2b8c2c:	0209      	lsls	r1, r1, #8
  2b8c2e:	4319      	orrs	r1, r3
  2b8c30:	f0aa fc40 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2b8c34:	1c05      	adds	r5, r0, #0
  2b8c36:	7a03      	ldrb	r3, [r0, #8]
  2b8c38:	7a40      	ldrb	r0, [r0, #9]
  2b8c3a:	7932      	ldrb	r2, [r6, #4]
  2b8c3c:	0200      	lsls	r0, r0, #8
  2b8c3e:	4318      	orrs	r0, r3
  2b8c40:	7973      	ldrb	r3, [r6, #5]
  2b8c42:	0400      	lsls	r0, r0, #16
  2b8c44:	1440      	asrs	r0, r0, #17
  2b8c46:	021b      	lsls	r3, r3, #8
  2b8c48:	4313      	orrs	r3, r2
  2b8c4a:	041b      	lsls	r3, r3, #16
  2b8c4c:	141b      	asrs	r3, r3, #16
  2b8c4e:	18c0      	adds	r0, r0, r3
  2b8c50:	f7c6 e89e 	blx	27ed90 <_stack+0x1fed90>
  2b8c54:	4680      	mov	r8, r0
  2b8c56:	79e8      	ldrb	r0, [r5, #7]
  2b8c58:	79ab      	ldrb	r3, [r5, #6]
  2b8c5a:	78b2      	ldrb	r2, [r6, #2]
  2b8c5c:	0200      	lsls	r0, r0, #8
  2b8c5e:	4318      	orrs	r0, r3
  2b8c60:	78f3      	ldrb	r3, [r6, #3]
  2b8c62:	0400      	lsls	r0, r0, #16
  2b8c64:	1440      	asrs	r0, r0, #17
  2b8c66:	021b      	lsls	r3, r3, #8
  2b8c68:	4313      	orrs	r3, r2
  2b8c6a:	041b      	lsls	r3, r3, #16
  2b8c6c:	141b      	asrs	r3, r3, #16
  2b8c6e:	18c0      	adds	r0, r0, r3
  2b8c70:	f7c6 e88e 	blx	27ed90 <_stack+0x1fed90>
  2b8c74:	4643      	mov	r3, r8
  2b8c76:	6760      	str	r0, [r4, #116]
  2b8c78:	67a3      	str	r3, [r4, #120]
  2b8c7a:	79f8      	ldrb	r0, [r7, #7]
  2b8c7c:	79bb      	ldrb	r3, [r7, #6]
  2b8c7e:	79aa      	ldrb	r2, [r5, #6]
  2b8c80:	0200      	lsls	r0, r0, #8
  2b8c82:	4318      	orrs	r0, r3
  2b8c84:	79eb      	ldrb	r3, [r5, #7]
  2b8c86:	0400      	lsls	r0, r0, #16
  2b8c88:	1440      	asrs	r0, r0, #17
  2b8c8a:	021b      	lsls	r3, r3, #8
  2b8c8c:	4313      	orrs	r3, r2
  2b8c8e:	041b      	lsls	r3, r3, #16
  2b8c90:	145b      	asrs	r3, r3, #17
  2b8c92:	1ac0      	subs	r0, r0, r3
  2b8c94:	f7c6 e87c 	blx	27ed90 <_stack+0x1fed90>
  2b8c98:	4908      	ldr	r1, [pc, #32]	(2b8cbc <_ZN11AnalogStickC1EP7ASpriteii+0x1d0>)
  2b8c9a:	f7c6 e9a0 	blx	27efdc <_stack+0x1fefdc>
  2b8c9e:	f7c5 ee7a 	blx	27e994 <_stack+0x1fe994>
  2b8ca2:	65e0      	str	r0, [r4, #92]
  2b8ca4:	1c20      	adds	r0, r4, #0
  2b8ca6:	bc1c      	pop	{r2, r3, r4}
  2b8ca8:	4690      	mov	r8, r2
  2b8caa:	4699      	mov	r9, r3
  2b8cac:	46a2      	mov	sl, r4
  2b8cae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b8cb0:	003bb080 	.word	0x003bb080
  2b8cb4:	00000a34 	.word	0x00000a34
  2b8cb8:	430c0000 	.word	0x430c0000
  2b8cbc:	41f00000 	.word	0x41f00000
