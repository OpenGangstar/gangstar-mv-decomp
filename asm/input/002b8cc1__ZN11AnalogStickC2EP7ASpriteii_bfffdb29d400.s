/* _ZN11AnalogStickC2EP7ASpriteii
 * AnalogStick::AnalogStick(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46526
 * Address: 0x002b8cc1  Size: 0x1d4
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46526
 * Status: analysis listing
 */

002b8cc0 <_ZN11AnalogStickC2EP7ASpriteii>:
  2b8cc0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b8cc2:	4657      	mov	r7, sl
  2b8cc4:	464e      	mov	r6, r9
  2b8cc6:	4645      	mov	r5, r8
  2b8cc8:	b4e0      	push	{r5, r6, r7}
  2b8cca:	1c1e      	adds	r6, r3, #0
  2b8ccc:	4d6d      	ldr	r5, [pc, #436]	(2b8e84 <_ZN11AnalogStickC2EP7ASpriteii+0x1c4>)
  2b8cce:	2301      	movs	r3, #1
  2b8cd0:	1c04      	adds	r4, r0, #0
  2b8cd2:	f001 fd6b 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2b8cd6:	4b6c      	ldr	r3, [pc, #432]	(2b8e88 <_ZN11AnalogStickC2EP7ASpriteii+0x1c8>)
  2b8cd8:	447d      	add	r5, pc
  2b8cda:	6b21      	ldr	r1, [r4, #48]
  2b8cdc:	58eb      	ldr	r3, [r5, r3]
  2b8cde:	2500      	movs	r5, #0
  2b8ce0:	6625      	str	r5, [r4, #96]
  2b8ce2:	1c1a      	adds	r2, r3, #0
  2b8ce4:	3208      	adds	r2, #8
  2b8ce6:	6022      	str	r2, [r4, #0]
  2b8ce8:	3370      	adds	r3, #112
  2b8cea:	324c      	adds	r2, #76
  2b8cec:	6062      	str	r2, [r4, #4]
  2b8cee:	60a3      	str	r3, [r4, #8]
  2b8cf0:	2264      	movs	r2, #100
  2b8cf2:	2300      	movs	r3, #0
  2b8cf4:	54a3      	strb	r3, [r4, r2]
  2b8cf6:	2265      	movs	r2, #101
  2b8cf8:	54a3      	strb	r3, [r4, r2]
  2b8cfa:	2380      	movs	r3, #128
  2b8cfc:	50e5      	str	r5, [r4, r3]
  2b8cfe:	2202      	movs	r2, #2
  2b8d00:	2384      	movs	r3, #132
  2b8d02:	50e2      	str	r2, [r4, r3]
  2b8d04:	2388      	movs	r3, #136
  2b8d06:	50e6      	str	r6, [r4, r3]
  2b8d08:	66a5      	str	r5, [r4, #104]
  2b8d0a:	66e5      	str	r5, [r4, #108]
  2b8d0c:	6725      	str	r5, [r4, #112]
  2b8d0e:	6765      	str	r5, [r4, #116]
  2b8d10:	67a5      	str	r5, [r4, #120]
  2b8d12:	67e5      	str	r5, [r4, #124]
  2b8d14:	6ae0      	ldr	r0, [r4, #44]
  2b8d16:	469a      	mov	sl, r3
  2b8d18:	f0aa fbbe 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2b8d1c:	1c03      	adds	r3, r0, #0
  2b8d1e:	7d59      	ldrb	r1, [r3, #21]
  2b8d20:	7d1a      	ldrb	r2, [r3, #20]
  2b8d22:	6ae0      	ldr	r0, [r4, #44]
  2b8d24:	0209      	lsls	r1, r1, #8
  2b8d26:	4311      	orrs	r1, r2
  2b8d28:	0409      	lsls	r1, r1, #16
  2b8d2a:	1409      	asrs	r1, r1, #16
  2b8d2c:	f0aa fbbc 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2b8d30:	1c06      	adds	r6, r0, #0
  2b8d32:	7903      	ldrb	r3, [r0, #4]
  2b8d34:	7940      	ldrb	r0, [r0, #5]
  2b8d36:	0200      	lsls	r0, r0, #8
  2b8d38:	4318      	orrs	r0, r3
  2b8d3a:	0400      	lsls	r0, r0, #16
  2b8d3c:	1400      	asrs	r0, r0, #16
  2b8d3e:	f7c6 e828 	blx	27ed90 <_stack+0x1fed90>
  2b8d42:	1c07      	adds	r7, r0, #0
  2b8d44:	78f0      	ldrb	r0, [r6, #3]
  2b8d46:	78b3      	ldrb	r3, [r6, #2]
  2b8d48:	0200      	lsls	r0, r0, #8
  2b8d4a:	4318      	orrs	r0, r3
  2b8d4c:	0400      	lsls	r0, r0, #16
  2b8d4e:	1400      	asrs	r0, r0, #16
  2b8d50:	f7c6 e81e 	blx	27ed90 <_stack+0x1fed90>
  2b8d54:	6267      	str	r7, [r4, #36]
  2b8d56:	6220      	str	r0, [r4, #32]
  2b8d58:	7871      	ldrb	r1, [r6, #1]
  2b8d5a:	7833      	ldrb	r3, [r6, #0]
  2b8d5c:	6ae0      	ldr	r0, [r4, #44]
  2b8d5e:	0209      	lsls	r1, r1, #8
  2b8d60:	4319      	orrs	r1, r3
  2b8d62:	f0aa fba7 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2b8d66:	1c07      	adds	r7, r0, #0
  2b8d68:	78f0      	ldrb	r0, [r6, #3]
  2b8d6a:	78b3      	ldrb	r3, [r6, #2]
  2b8d6c:	79ba      	ldrb	r2, [r7, #6]
  2b8d6e:	0200      	lsls	r0, r0, #8
  2b8d70:	4318      	orrs	r0, r3
  2b8d72:	79fb      	ldrb	r3, [r7, #7]
  2b8d74:	0400      	lsls	r0, r0, #16
  2b8d76:	1400      	asrs	r0, r0, #16
  2b8d78:	021b      	lsls	r3, r3, #8
  2b8d7a:	4313      	orrs	r3, r2
  2b8d7c:	041b      	lsls	r3, r3, #16
  2b8d7e:	141b      	asrs	r3, r3, #16
  2b8d80:	0fda      	lsrs	r2, r3, #31
  2b8d82:	18d3      	adds	r3, r2, r3
  2b8d84:	105b      	asrs	r3, r3, #1
  2b8d86:	3846      	subs	r0, #70
  2b8d88:	18c0      	adds	r0, r0, r3
  2b8d8a:	f7c6 e802 	blx	27ed90 <_stack+0x1fed90>
  2b8d8e:	4680      	mov	r8, r0
  2b8d90:	7970      	ldrb	r0, [r6, #5]
  2b8d92:	7933      	ldrb	r3, [r6, #4]
  2b8d94:	7a3a      	ldrb	r2, [r7, #8]
  2b8d96:	0200      	lsls	r0, r0, #8
  2b8d98:	4318      	orrs	r0, r3
  2b8d9a:	7a7b      	ldrb	r3, [r7, #9]
  2b8d9c:	0400      	lsls	r0, r0, #16
  2b8d9e:	1400      	asrs	r0, r0, #16
  2b8da0:	021b      	lsls	r3, r3, #8
  2b8da2:	4313      	orrs	r3, r2
  2b8da4:	041b      	lsls	r3, r3, #16
  2b8da6:	141b      	asrs	r3, r3, #16
  2b8da8:	0fda      	lsrs	r2, r3, #31
  2b8daa:	18d3      	adds	r3, r2, r3
  2b8dac:	105b      	asrs	r3, r3, #1
  2b8dae:	3846      	subs	r0, #70
  2b8db0:	18c0      	adds	r0, r0, r3
  2b8db2:	f7c5 efee 	blx	27ed90 <_stack+0x1fed90>
  2b8db6:	4935      	ldr	r1, [pc, #212]	(2b8e8c <_ZN11AnalogStickC2EP7ASpriteii+0x1cc>)
  2b8db8:	1c06      	adds	r6, r0, #0
  2b8dba:	4640      	mov	r0, r8
  2b8dbc:	f7c6 e90e 	blx	27efdc <_stack+0x1fefdc>
  2b8dc0:	4932      	ldr	r1, [pc, #200]	(2b8e8c <_ZN11AnalogStickC2EP7ASpriteii+0x1cc>)
  2b8dc2:	4681      	mov	r9, r0
  2b8dc4:	1c30      	adds	r0, r6, #0
  2b8dc6:	f7c6 e90a 	blx	27efdc <_stack+0x1fefdc>
  2b8dca:	4643      	mov	r3, r8
  2b8dcc:	6123      	str	r3, [r4, #16]
  2b8dce:	464b      	mov	r3, r9
  2b8dd0:	61a3      	str	r3, [r4, #24]
  2b8dd2:	4653      	mov	r3, sl
  2b8dd4:	58e1      	ldr	r1, [r4, r3]
  2b8dd6:	6166      	str	r6, [r4, #20]
  2b8dd8:	61e0      	str	r0, [r4, #28]
  2b8dda:	6ae0      	ldr	r0, [r4, #44]
  2b8ddc:	f0aa fb5c 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2b8de0:	1c03      	adds	r3, r0, #0
  2b8de2:	7d59      	ldrb	r1, [r3, #21]
  2b8de4:	7d1a      	ldrb	r2, [r3, #20]
  2b8de6:	6ae0      	ldr	r0, [r4, #44]
  2b8de8:	0209      	lsls	r1, r1, #8
  2b8dea:	4311      	orrs	r1, r2
  2b8dec:	0409      	lsls	r1, r1, #16
  2b8dee:	1409      	asrs	r1, r1, #16
  2b8df0:	f0aa fb5a 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2b8df4:	66e5      	str	r5, [r4, #108]
  2b8df6:	1c06      	adds	r6, r0, #0
  2b8df8:	6725      	str	r5, [r4, #112]
  2b8dfa:	7871      	ldrb	r1, [r6, #1]
  2b8dfc:	7833      	ldrb	r3, [r6, #0]
  2b8dfe:	6ae0      	ldr	r0, [r4, #44]
  2b8e00:	0209      	lsls	r1, r1, #8
  2b8e02:	4319      	orrs	r1, r3
  2b8e04:	f0aa fb56 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2b8e08:	1c05      	adds	r5, r0, #0
  2b8e0a:	7a03      	ldrb	r3, [r0, #8]
  2b8e0c:	7a40      	ldrb	r0, [r0, #9]
  2b8e0e:	7932      	ldrb	r2, [r6, #4]
  2b8e10:	0200      	lsls	r0, r0, #8
  2b8e12:	4318      	orrs	r0, r3
  2b8e14:	7973      	ldrb	r3, [r6, #5]
  2b8e16:	0400      	lsls	r0, r0, #16
  2b8e18:	1440      	asrs	r0, r0, #17
  2b8e1a:	021b      	lsls	r3, r3, #8
  2b8e1c:	4313      	orrs	r3, r2
  2b8e1e:	041b      	lsls	r3, r3, #16
  2b8e20:	141b      	asrs	r3, r3, #16
  2b8e22:	18c0      	adds	r0, r0, r3
  2b8e24:	f7c5 efb4 	blx	27ed90 <_stack+0x1fed90>
  2b8e28:	4680      	mov	r8, r0
  2b8e2a:	79e8      	ldrb	r0, [r5, #7]
  2b8e2c:	79ab      	ldrb	r3, [r5, #6]
  2b8e2e:	78b2      	ldrb	r2, [r6, #2]
  2b8e30:	0200      	lsls	r0, r0, #8
  2b8e32:	4318      	orrs	r0, r3
  2b8e34:	78f3      	ldrb	r3, [r6, #3]
  2b8e36:	0400      	lsls	r0, r0, #16
  2b8e38:	1440      	asrs	r0, r0, #17
  2b8e3a:	021b      	lsls	r3, r3, #8
  2b8e3c:	4313      	orrs	r3, r2
  2b8e3e:	041b      	lsls	r3, r3, #16
  2b8e40:	141b      	asrs	r3, r3, #16
  2b8e42:	18c0      	adds	r0, r0, r3
  2b8e44:	f7c5 efa4 	blx	27ed90 <_stack+0x1fed90>
  2b8e48:	4643      	mov	r3, r8
  2b8e4a:	6760      	str	r0, [r4, #116]
  2b8e4c:	67a3      	str	r3, [r4, #120]
  2b8e4e:	79f8      	ldrb	r0, [r7, #7]
  2b8e50:	79bb      	ldrb	r3, [r7, #6]
  2b8e52:	79aa      	ldrb	r2, [r5, #6]
  2b8e54:	0200      	lsls	r0, r0, #8
  2b8e56:	4318      	orrs	r0, r3
  2b8e58:	79eb      	ldrb	r3, [r5, #7]
  2b8e5a:	0400      	lsls	r0, r0, #16
  2b8e5c:	1440      	asrs	r0, r0, #17
  2b8e5e:	021b      	lsls	r3, r3, #8
  2b8e60:	4313      	orrs	r3, r2
  2b8e62:	041b      	lsls	r3, r3, #16
  2b8e64:	145b      	asrs	r3, r3, #17
  2b8e66:	1ac0      	subs	r0, r0, r3
  2b8e68:	f7c5 ef92 	blx	27ed90 <_stack+0x1fed90>
  2b8e6c:	4908      	ldr	r1, [pc, #32]	(2b8e90 <_ZN11AnalogStickC2EP7ASpriteii+0x1d0>)
  2b8e6e:	f7c6 e8b6 	blx	27efdc <_stack+0x1fefdc>
  2b8e72:	f7c5 ed90 	blx	27e994 <_stack+0x1fe994>
  2b8e76:	65e0      	str	r0, [r4, #92]
  2b8e78:	1c20      	adds	r0, r4, #0
  2b8e7a:	bc1c      	pop	{r2, r3, r4}
  2b8e7c:	4690      	mov	r8, r2
  2b8e7e:	4699      	mov	r9, r3
  2b8e80:	46a2      	mov	sl, r4
  2b8e82:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b8e84:	003baeac 	.word	0x003baeac
  2b8e88:	00000a34 	.word	0x00000a34
  2b8e8c:	430c0000 	.word	0x430c0000
  2b8e90:	41f00000 	.word	0x41f00000
