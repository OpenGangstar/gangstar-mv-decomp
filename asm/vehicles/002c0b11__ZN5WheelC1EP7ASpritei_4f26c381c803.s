/* _ZN5WheelC1EP7ASpritei
 * Wheel::Wheel(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59206
 * Address: 0x002c0b11  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59206
 * Status: analysis listing
 */

002c0b10 <_ZN5WheelC1EP7ASpritei>:
  2c0b10:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c0b12:	4657      	mov	r7, sl
  2c0b14:	464e      	mov	r6, r9
  2c0b16:	4645      	mov	r5, r8
  2c0b18:	b4e0      	push	{r5, r6, r7}
  2c0b1a:	2301      	movs	r3, #1
  2c0b1c:	4d50      	ldr	r5, [pc, #320]	(2c0c60 <_ZN5WheelC1EP7ASpritei+0x150>)
  2c0b1e:	1c04      	adds	r4, r0, #0
  2c0b20:	f7f9 fe44 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2c0b24:	4b4f      	ldr	r3, [pc, #316]	(2c0c64 <_ZN5WheelC1EP7ASpritei+0x154>)
  2c0b26:	447d      	add	r5, pc
  2c0b28:	6b21      	ldr	r1, [r4, #48]
  2c0b2a:	58eb      	ldr	r3, [r5, r3]
  2c0b2c:	6ae0      	ldr	r0, [r4, #44]
  2c0b2e:	1c1a      	adds	r2, r3, #0
  2c0b30:	3208      	adds	r2, #8
  2c0b32:	6022      	str	r2, [r4, #0]
  2c0b34:	3370      	adds	r3, #112
  2c0b36:	324c      	adds	r2, #76
  2c0b38:	6062      	str	r2, [r4, #4]
  2c0b3a:	60a3      	str	r3, [r4, #8]
  2c0b3c:	2200      	movs	r2, #0
  2c0b3e:	2358      	movs	r3, #88
  2c0b40:	54e2      	strb	r2, [r4, r3]
  2c0b42:	2300      	movs	r3, #0
  2c0b44:	65e3      	str	r3, [r4, #92]
  2c0b46:	6623      	str	r3, [r4, #96]
  2c0b48:	6663      	str	r3, [r4, #100]
  2c0b4a:	66e3      	str	r3, [r4, #108]
  2c0b4c:	6723      	str	r3, [r4, #112]
  2c0b4e:	f0a2 fca3 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2c0b52:	1c03      	adds	r3, r0, #0
  2c0b54:	7d59      	ldrb	r1, [r3, #21]
  2c0b56:	7d1a      	ldrb	r2, [r3, #20]
  2c0b58:	6ae0      	ldr	r0, [r4, #44]
  2c0b5a:	0209      	lsls	r1, r1, #8
  2c0b5c:	4311      	orrs	r1, r2
  2c0b5e:	0409      	lsls	r1, r1, #16
  2c0b60:	1409      	asrs	r1, r1, #16
  2c0b62:	f0a2 fca1 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2c0b66:	1c05      	adds	r5, r0, #0
  2c0b68:	7903      	ldrb	r3, [r0, #4]
  2c0b6a:	7940      	ldrb	r0, [r0, #5]
  2c0b6c:	0200      	lsls	r0, r0, #8
  2c0b6e:	4318      	orrs	r0, r3
  2c0b70:	0400      	lsls	r0, r0, #16
  2c0b72:	1400      	asrs	r0, r0, #16
  2c0b74:	f7be e90c 	blx	27ed90 <_stack+0x1fed90>
  2c0b78:	1c06      	adds	r6, r0, #0
  2c0b7a:	78e8      	ldrb	r0, [r5, #3]
  2c0b7c:	78ab      	ldrb	r3, [r5, #2]
  2c0b7e:	0200      	lsls	r0, r0, #8
  2c0b80:	4318      	orrs	r0, r3
  2c0b82:	0400      	lsls	r0, r0, #16
  2c0b84:	1400      	asrs	r0, r0, #16
  2c0b86:	f7be e904 	blx	27ed90 <_stack+0x1fed90>
  2c0b8a:	6266      	str	r6, [r4, #36]
  2c0b8c:	6220      	str	r0, [r4, #32]
  2c0b8e:	7869      	ldrb	r1, [r5, #1]
  2c0b90:	782b      	ldrb	r3, [r5, #0]
  2c0b92:	6ae0      	ldr	r0, [r4, #44]
  2c0b94:	0209      	lsls	r1, r1, #8
  2c0b96:	4319      	orrs	r1, r3
  2c0b98:	f0a2 fc8c 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2c0b9c:	78ef      	ldrb	r7, [r5, #3]
  2c0b9e:	78ab      	ldrb	r3, [r5, #2]
  2c0ba0:	1c06      	adds	r6, r0, #0
  2c0ba2:	023f      	lsls	r7, r7, #8
  2c0ba4:	431f      	orrs	r7, r3
  2c0ba6:	043f      	lsls	r7, r7, #16
  2c0ba8:	143f      	asrs	r7, r7, #16
  2c0baa:	1c38      	adds	r0, r7, #0
  2c0bac:	3832      	subs	r0, #50
  2c0bae:	f7be e8f0 	blx	27ed90 <_stack+0x1fed90>
  2c0bb2:	796b      	ldrb	r3, [r5, #5]
  2c0bb4:	792a      	ldrb	r2, [r5, #4]
  2c0bb6:	4682      	mov	sl, r0
  2c0bb8:	021b      	lsls	r3, r3, #8
  2c0bba:	4313      	orrs	r3, r2
  2c0bbc:	041b      	lsls	r3, r3, #16
  2c0bbe:	141b      	asrs	r3, r3, #16
  2c0bc0:	1c18      	adds	r0, r3, #0
  2c0bc2:	3832      	subs	r0, #50
  2c0bc4:	4698      	mov	r8, r3
  2c0bc6:	f7be e8e4 	blx	27ed90 <_stack+0x1fed90>
  2c0bca:	4681      	mov	r9, r0
  2c0bcc:	79f0      	ldrb	r0, [r6, #7]
  2c0bce:	79b3      	ldrb	r3, [r6, #6]
  2c0bd0:	0200      	lsls	r0, r0, #8
  2c0bd2:	4318      	orrs	r0, r3
  2c0bd4:	0400      	lsls	r0, r0, #16
  2c0bd6:	1400      	asrs	r0, r0, #16
  2c0bd8:	183f      	adds	r7, r7, r0
  2c0bda:	1c38      	adds	r0, r7, #0
  2c0bdc:	3032      	adds	r0, #50
  2c0bde:	f7be e8d8 	blx	27ed90 <_stack+0x1fed90>
  2c0be2:	1c07      	adds	r7, r0, #0
  2c0be4:	7a70      	ldrb	r0, [r6, #9]
  2c0be6:	7a33      	ldrb	r3, [r6, #8]
  2c0be8:	0200      	lsls	r0, r0, #8
  2c0bea:	4318      	orrs	r0, r3
  2c0bec:	0400      	lsls	r0, r0, #16
  2c0bee:	1400      	asrs	r0, r0, #16
  2c0bf0:	4440      	add	r0, r8
  2c0bf2:	3032      	adds	r0, #50
  2c0bf4:	f7be e8cc 	blx	27ed90 <_stack+0x1fed90>
  2c0bf8:	1c39      	adds	r1, r7, #0
  2c0bfa:	4680      	mov	r8, r0
  2c0bfc:	4650      	mov	r0, sl
  2c0bfe:	f7be e9ee 	blx	27efdc <_stack+0x1fefdc>
  2c0c02:	4641      	mov	r1, r8
  2c0c04:	1c07      	adds	r7, r0, #0
  2c0c06:	4648      	mov	r0, r9
  2c0c08:	f7be e9e8 	blx	27efdc <_stack+0x1fefdc>
  2c0c0c:	4653      	mov	r3, sl
  2c0c0e:	6123      	str	r3, [r4, #16]
  2c0c10:	464b      	mov	r3, r9
  2c0c12:	6163      	str	r3, [r4, #20]
  2c0c14:	2346      	movs	r3, #70
  2c0c16:	61a7      	str	r7, [r4, #24]
  2c0c18:	61e0      	str	r0, [r4, #28]
  2c0c1a:	66a3      	str	r3, [r4, #104]
  2c0c1c:	7a70      	ldrb	r0, [r6, #9]
  2c0c1e:	7a33      	ldrb	r3, [r6, #8]
  2c0c20:	792a      	ldrb	r2, [r5, #4]
  2c0c22:	0200      	lsls	r0, r0, #8
  2c0c24:	4318      	orrs	r0, r3
  2c0c26:	796b      	ldrb	r3, [r5, #5]
  2c0c28:	0400      	lsls	r0, r0, #16
  2c0c2a:	1440      	asrs	r0, r0, #17
  2c0c2c:	021b      	lsls	r3, r3, #8
  2c0c2e:	4313      	orrs	r3, r2
  2c0c30:	041b      	lsls	r3, r3, #16
  2c0c32:	141b      	asrs	r3, r3, #16
  2c0c34:	18c0      	adds	r0, r0, r3
  2c0c36:	f7be e8ac 	blx	27ed90 <_stack+0x1fed90>
  2c0c3a:	1c06      	adds	r6, r0, #0
  2c0c3c:	78e8      	ldrb	r0, [r5, #3]
  2c0c3e:	78ab      	ldrb	r3, [r5, #2]
  2c0c40:	0200      	lsls	r0, r0, #8
  2c0c42:	4318      	orrs	r0, r3
  2c0c44:	0400      	lsls	r0, r0, #16
  2c0c46:	1400      	asrs	r0, r0, #16
  2c0c48:	3046      	adds	r0, #70
  2c0c4a:	f7bd edea 	blx	27e820 <_stack+0x1fe820>
  2c0c4e:	6666      	str	r6, [r4, #100]
  2c0c50:	6620      	str	r0, [r4, #96]
  2c0c52:	1c20      	adds	r0, r4, #0
  2c0c54:	bc1c      	pop	{r2, r3, r4}
  2c0c56:	4690      	mov	r8, r2
  2c0c58:	4699      	mov	r9, r3
  2c0c5a:	46a2      	mov	sl, r4
  2c0c5c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c0c5e:	46c0      	nop			(mov r8, r8)
  2c0c60:	003b305e 	.word	0x003b305e
  2c0c64:	00000c7c 	.word	0x00000c7c
