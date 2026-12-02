/* _ZN5WheelC2EP7ASpritei
 * Wheel::Wheel(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58986
 * Address: 0x002c0c69  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58986
 * Status: analysis listing
 */

002c0c68 <_ZN5WheelC2EP7ASpritei>:
  2c0c68:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c0c6a:	4657      	mov	r7, sl
  2c0c6c:	464e      	mov	r6, r9
  2c0c6e:	4645      	mov	r5, r8
  2c0c70:	b4e0      	push	{r5, r6, r7}
  2c0c72:	2301      	movs	r3, #1
  2c0c74:	4d50      	ldr	r5, [pc, #320]	(2c0db8 <_ZN5WheelC2EP7ASpritei+0x150>)
  2c0c76:	1c04      	adds	r4, r0, #0
  2c0c78:	f7f9 fd98 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2c0c7c:	4b4f      	ldr	r3, [pc, #316]	(2c0dbc <_ZN5WheelC2EP7ASpritei+0x154>)
  2c0c7e:	447d      	add	r5, pc
  2c0c80:	6b21      	ldr	r1, [r4, #48]
  2c0c82:	58eb      	ldr	r3, [r5, r3]
  2c0c84:	6ae0      	ldr	r0, [r4, #44]
  2c0c86:	1c1a      	adds	r2, r3, #0
  2c0c88:	3208      	adds	r2, #8
  2c0c8a:	6022      	str	r2, [r4, #0]
  2c0c8c:	3370      	adds	r3, #112
  2c0c8e:	324c      	adds	r2, #76
  2c0c90:	6062      	str	r2, [r4, #4]
  2c0c92:	60a3      	str	r3, [r4, #8]
  2c0c94:	2200      	movs	r2, #0
  2c0c96:	2358      	movs	r3, #88
  2c0c98:	54e2      	strb	r2, [r4, r3]
  2c0c9a:	2300      	movs	r3, #0
  2c0c9c:	65e3      	str	r3, [r4, #92]
  2c0c9e:	6623      	str	r3, [r4, #96]
  2c0ca0:	6663      	str	r3, [r4, #100]
  2c0ca2:	66e3      	str	r3, [r4, #108]
  2c0ca4:	6723      	str	r3, [r4, #112]
  2c0ca6:	f0a2 fbf7 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2c0caa:	1c03      	adds	r3, r0, #0
  2c0cac:	7d59      	ldrb	r1, [r3, #21]
  2c0cae:	7d1a      	ldrb	r2, [r3, #20]
  2c0cb0:	6ae0      	ldr	r0, [r4, #44]
  2c0cb2:	0209      	lsls	r1, r1, #8
  2c0cb4:	4311      	orrs	r1, r2
  2c0cb6:	0409      	lsls	r1, r1, #16
  2c0cb8:	1409      	asrs	r1, r1, #16
  2c0cba:	f0a2 fbf5 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2c0cbe:	1c05      	adds	r5, r0, #0
  2c0cc0:	7903      	ldrb	r3, [r0, #4]
  2c0cc2:	7940      	ldrb	r0, [r0, #5]
  2c0cc4:	0200      	lsls	r0, r0, #8
  2c0cc6:	4318      	orrs	r0, r3
  2c0cc8:	0400      	lsls	r0, r0, #16
  2c0cca:	1400      	asrs	r0, r0, #16
  2c0ccc:	f7be e860 	blx	27ed90 <_stack+0x1fed90>
  2c0cd0:	1c06      	adds	r6, r0, #0
  2c0cd2:	78e8      	ldrb	r0, [r5, #3]
  2c0cd4:	78ab      	ldrb	r3, [r5, #2]
  2c0cd6:	0200      	lsls	r0, r0, #8
  2c0cd8:	4318      	orrs	r0, r3
  2c0cda:	0400      	lsls	r0, r0, #16
  2c0cdc:	1400      	asrs	r0, r0, #16
  2c0cde:	f7be e858 	blx	27ed90 <_stack+0x1fed90>
  2c0ce2:	6266      	str	r6, [r4, #36]
  2c0ce4:	6220      	str	r0, [r4, #32]
  2c0ce6:	7869      	ldrb	r1, [r5, #1]
  2c0ce8:	782b      	ldrb	r3, [r5, #0]
  2c0cea:	6ae0      	ldr	r0, [r4, #44]
  2c0cec:	0209      	lsls	r1, r1, #8
  2c0cee:	4319      	orrs	r1, r3
  2c0cf0:	f0a2 fbe0 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2c0cf4:	78ef      	ldrb	r7, [r5, #3]
  2c0cf6:	78ab      	ldrb	r3, [r5, #2]
  2c0cf8:	1c06      	adds	r6, r0, #0
  2c0cfa:	023f      	lsls	r7, r7, #8
  2c0cfc:	431f      	orrs	r7, r3
  2c0cfe:	043f      	lsls	r7, r7, #16
  2c0d00:	143f      	asrs	r7, r7, #16
  2c0d02:	1c38      	adds	r0, r7, #0
  2c0d04:	3832      	subs	r0, #50
  2c0d06:	f7be e844 	blx	27ed90 <_stack+0x1fed90>
  2c0d0a:	796b      	ldrb	r3, [r5, #5]
  2c0d0c:	792a      	ldrb	r2, [r5, #4]
  2c0d0e:	4682      	mov	sl, r0
  2c0d10:	021b      	lsls	r3, r3, #8
  2c0d12:	4313      	orrs	r3, r2
  2c0d14:	041b      	lsls	r3, r3, #16
  2c0d16:	141b      	asrs	r3, r3, #16
  2c0d18:	1c18      	adds	r0, r3, #0
  2c0d1a:	3832      	subs	r0, #50
  2c0d1c:	4698      	mov	r8, r3
  2c0d1e:	f7be e838 	blx	27ed90 <_stack+0x1fed90>
  2c0d22:	4681      	mov	r9, r0
  2c0d24:	79f0      	ldrb	r0, [r6, #7]
  2c0d26:	79b3      	ldrb	r3, [r6, #6]
  2c0d28:	0200      	lsls	r0, r0, #8
  2c0d2a:	4318      	orrs	r0, r3
  2c0d2c:	0400      	lsls	r0, r0, #16
  2c0d2e:	1400      	asrs	r0, r0, #16
  2c0d30:	183f      	adds	r7, r7, r0
  2c0d32:	1c38      	adds	r0, r7, #0
  2c0d34:	3032      	adds	r0, #50
  2c0d36:	f7be e82c 	blx	27ed90 <_stack+0x1fed90>
  2c0d3a:	1c07      	adds	r7, r0, #0
  2c0d3c:	7a70      	ldrb	r0, [r6, #9]
  2c0d3e:	7a33      	ldrb	r3, [r6, #8]
  2c0d40:	0200      	lsls	r0, r0, #8
  2c0d42:	4318      	orrs	r0, r3
  2c0d44:	0400      	lsls	r0, r0, #16
  2c0d46:	1400      	asrs	r0, r0, #16
  2c0d48:	4440      	add	r0, r8
  2c0d4a:	3032      	adds	r0, #50
  2c0d4c:	f7be e820 	blx	27ed90 <_stack+0x1fed90>
  2c0d50:	1c39      	adds	r1, r7, #0
  2c0d52:	4680      	mov	r8, r0
  2c0d54:	4650      	mov	r0, sl
  2c0d56:	f7be e942 	blx	27efdc <_stack+0x1fefdc>
  2c0d5a:	4641      	mov	r1, r8
  2c0d5c:	1c07      	adds	r7, r0, #0
  2c0d5e:	4648      	mov	r0, r9
  2c0d60:	f7be e93c 	blx	27efdc <_stack+0x1fefdc>
  2c0d64:	4653      	mov	r3, sl
  2c0d66:	6123      	str	r3, [r4, #16]
  2c0d68:	464b      	mov	r3, r9
  2c0d6a:	6163      	str	r3, [r4, #20]
  2c0d6c:	2346      	movs	r3, #70
  2c0d6e:	61a7      	str	r7, [r4, #24]
  2c0d70:	61e0      	str	r0, [r4, #28]
  2c0d72:	66a3      	str	r3, [r4, #104]
  2c0d74:	7a70      	ldrb	r0, [r6, #9]
  2c0d76:	7a33      	ldrb	r3, [r6, #8]
  2c0d78:	792a      	ldrb	r2, [r5, #4]
  2c0d7a:	0200      	lsls	r0, r0, #8
  2c0d7c:	4318      	orrs	r0, r3
  2c0d7e:	796b      	ldrb	r3, [r5, #5]
  2c0d80:	0400      	lsls	r0, r0, #16
  2c0d82:	1440      	asrs	r0, r0, #17
  2c0d84:	021b      	lsls	r3, r3, #8
  2c0d86:	4313      	orrs	r3, r2
  2c0d88:	041b      	lsls	r3, r3, #16
  2c0d8a:	141b      	asrs	r3, r3, #16
  2c0d8c:	18c0      	adds	r0, r0, r3
  2c0d8e:	f7be e800 	blx	27ed90 <_stack+0x1fed90>
  2c0d92:	1c06      	adds	r6, r0, #0
  2c0d94:	78e8      	ldrb	r0, [r5, #3]
  2c0d96:	78ab      	ldrb	r3, [r5, #2]
  2c0d98:	0200      	lsls	r0, r0, #8
  2c0d9a:	4318      	orrs	r0, r3
  2c0d9c:	0400      	lsls	r0, r0, #16
  2c0d9e:	1400      	asrs	r0, r0, #16
  2c0da0:	3046      	adds	r0, #70
  2c0da2:	f7bd ed3e 	blx	27e820 <_stack+0x1fe820>
  2c0da6:	6666      	str	r6, [r4, #100]
  2c0da8:	6620      	str	r0, [r4, #96]
  2c0daa:	1c20      	adds	r0, r4, #0
  2c0dac:	bc1c      	pop	{r2, r3, r4}
  2c0dae:	4690      	mov	r8, r2
  2c0db0:	4699      	mov	r9, r3
  2c0db2:	46a2      	mov	sl, r4
  2c0db4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c0db6:	46c0      	nop			(mov r8, r8)
  2c0db8:	003b2f06 	.word	0x003b2f06
  2c0dbc:	00000c7c 	.word	0x00000c7c
