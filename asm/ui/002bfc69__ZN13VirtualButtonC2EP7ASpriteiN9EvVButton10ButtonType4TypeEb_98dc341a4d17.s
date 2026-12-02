/* _ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb
 * VirtualButton::VirtualButton(ASprite*, int, EvVButton::ButtonType::Type, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63164
 * Address: 0x002bfc69  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63164
 * Status: analysis listing
 */

002bfc68 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>:
  2bfc68:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bfc6a:	4657      	mov	r7, sl
  2bfc6c:	4646      	mov	r6, r8
  2bfc6e:	b4c0      	push	{r6, r7}
  2bfc70:	1c1f      	adds	r7, r3, #0
  2bfc72:	ab08      	add	r3, sp, #32
  2bfc74:	781b      	ldrb	r3, [r3, #0]
  2bfc76:	4d2e      	ldr	r5, [pc, #184]	(2bfd30 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xc8>)
  2bfc78:	1c04      	adds	r4, r0, #0
  2bfc7a:	1c16      	adds	r6, r2, #0
  2bfc7c:	f7fa fd96 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bfc80:	4b2c      	ldr	r3, [pc, #176]	(2bfd34 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xcc>)
  2bfc82:	447d      	add	r5, pc
  2bfc84:	65a7      	str	r7, [r4, #88]
  2bfc86:	58eb      	ldr	r3, [r5, r3]
  2bfc88:	1c31      	adds	r1, r6, #0
  2bfc8a:	6ae0      	ldr	r0, [r4, #44]
  2bfc8c:	1c1a      	adds	r2, r3, #0
  2bfc8e:	3208      	adds	r2, #8
  2bfc90:	6022      	str	r2, [r4, #0]
  2bfc92:	3370      	adds	r3, #112
  2bfc94:	324c      	adds	r2, #76
  2bfc96:	6062      	str	r2, [r4, #4]
  2bfc98:	60a3      	str	r3, [r4, #8]
  2bfc9a:	f0a3 fbfd 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bfc9e:	1c03      	adds	r3, r0, #0
  2bfca0:	7d59      	ldrb	r1, [r3, #21]
  2bfca2:	7d1a      	ldrb	r2, [r3, #20]
  2bfca4:	6ae0      	ldr	r0, [r4, #44]
  2bfca6:	0209      	lsls	r1, r1, #8
  2bfca8:	4311      	orrs	r1, r2
  2bfcaa:	0409      	lsls	r1, r1, #16
  2bfcac:	1409      	asrs	r1, r1, #16
  2bfcae:	f0a3 fbfb 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bfcb2:	1c05      	adds	r5, r0, #0
  2bfcb4:	7869      	ldrb	r1, [r5, #1]
  2bfcb6:	782b      	ldrb	r3, [r5, #0]
  2bfcb8:	6ae0      	ldr	r0, [r4, #44]
  2bfcba:	0209      	lsls	r1, r1, #8
  2bfcbc:	4319      	orrs	r1, r3
  2bfcbe:	f0a3 fbf9 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bfcc2:	1c06      	adds	r6, r0, #0
  2bfcc4:	78e8      	ldrb	r0, [r5, #3]
  2bfcc6:	78ab      	ldrb	r3, [r5, #2]
  2bfcc8:	0200      	lsls	r0, r0, #8
  2bfcca:	4318      	orrs	r0, r3
  2bfccc:	0400      	lsls	r0, r0, #16
  2bfcce:	1400      	asrs	r0, r0, #16
  2bfcd0:	f7bf e85e 	blx	27ed90 <_stack+0x1fed90>
  2bfcd4:	1c07      	adds	r7, r0, #0
  2bfcd6:	7968      	ldrb	r0, [r5, #5]
  2bfcd8:	792b      	ldrb	r3, [r5, #4]
  2bfcda:	0200      	lsls	r0, r0, #8
  2bfcdc:	4318      	orrs	r0, r3
  2bfcde:	0400      	lsls	r0, r0, #16
  2bfce0:	1400      	asrs	r0, r0, #16
  2bfce2:	f7bf e856 	blx	27ed90 <_stack+0x1fed90>
  2bfce6:	1c05      	adds	r5, r0, #0
  2bfce8:	79f0      	ldrb	r0, [r6, #7]
  2bfcea:	79b3      	ldrb	r3, [r6, #6]
  2bfcec:	0200      	lsls	r0, r0, #8
  2bfcee:	4318      	orrs	r0, r3
  2bfcf0:	0400      	lsls	r0, r0, #16
  2bfcf2:	1400      	asrs	r0, r0, #16
  2bfcf4:	f7bf e84c 	blx	27ed90 <_stack+0x1fed90>
  2bfcf8:	4680      	mov	r8, r0
  2bfcfa:	7a70      	ldrb	r0, [r6, #9]
  2bfcfc:	7a33      	ldrb	r3, [r6, #8]
  2bfcfe:	0200      	lsls	r0, r0, #8
  2bfd00:	4318      	orrs	r0, r3
  2bfd02:	0400      	lsls	r0, r0, #16
  2bfd04:	1400      	asrs	r0, r0, #16
  2bfd06:	f7bf e844 	blx	27ed90 <_stack+0x1fed90>
  2bfd0a:	4641      	mov	r1, r8
  2bfd0c:	4682      	mov	sl, r0
  2bfd0e:	1c38      	adds	r0, r7, #0
  2bfd10:	f7bf e964 	blx	27efdc <_stack+0x1fefdc>
  2bfd14:	4651      	mov	r1, sl
  2bfd16:	1c06      	adds	r6, r0, #0
  2bfd18:	1c28      	adds	r0, r5, #0
  2bfd1a:	f7bf e960 	blx	27efdc <_stack+0x1fefdc>
  2bfd1e:	6127      	str	r7, [r4, #16]
  2bfd20:	6165      	str	r5, [r4, #20]
  2bfd22:	61a6      	str	r6, [r4, #24]
  2bfd24:	61e0      	str	r0, [r4, #28]
  2bfd26:	1c20      	adds	r0, r4, #0
  2bfd28:	bc0c      	pop	{r2, r3}
  2bfd2a:	4690      	mov	r8, r2
  2bfd2c:	469a      	mov	sl, r3
  2bfd2e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bfd30:	003b3f02 	.word	0x003b3f02
  2bfd34:	0000329c 	.word	0x0000329c
