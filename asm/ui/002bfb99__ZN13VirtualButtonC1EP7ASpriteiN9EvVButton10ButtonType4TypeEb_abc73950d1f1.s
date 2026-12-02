/* _ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb
 * VirtualButton::VirtualButton(ASprite*, int, EvVButton::ButtonType::Type, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69803
 * Address: 0x002bfb99  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69803
 * Status: analysis listing
 */

002bfb98 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>:
  2bfb98:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bfb9a:	4657      	mov	r7, sl
  2bfb9c:	4646      	mov	r6, r8
  2bfb9e:	b4c0      	push	{r6, r7}
  2bfba0:	1c1f      	adds	r7, r3, #0
  2bfba2:	ab08      	add	r3, sp, #32
  2bfba4:	781b      	ldrb	r3, [r3, #0]
  2bfba6:	4d2e      	ldr	r5, [pc, #184]	(2bfc60 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xc8>)
  2bfba8:	1c04      	adds	r4, r0, #0
  2bfbaa:	1c16      	adds	r6, r2, #0
  2bfbac:	f7fa fdfe 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bfbb0:	4b2c      	ldr	r3, [pc, #176]	(2bfc64 <_ZN13VirtualButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xcc>)
  2bfbb2:	447d      	add	r5, pc
  2bfbb4:	65a7      	str	r7, [r4, #88]
  2bfbb6:	58eb      	ldr	r3, [r5, r3]
  2bfbb8:	1c31      	adds	r1, r6, #0
  2bfbba:	6ae0      	ldr	r0, [r4, #44]
  2bfbbc:	1c1a      	adds	r2, r3, #0
  2bfbbe:	3208      	adds	r2, #8
  2bfbc0:	6022      	str	r2, [r4, #0]
  2bfbc2:	3370      	adds	r3, #112
  2bfbc4:	324c      	adds	r2, #76
  2bfbc6:	6062      	str	r2, [r4, #4]
  2bfbc8:	60a3      	str	r3, [r4, #8]
  2bfbca:	f0a3 fc65 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bfbce:	1c03      	adds	r3, r0, #0
  2bfbd0:	7d59      	ldrb	r1, [r3, #21]
  2bfbd2:	7d1a      	ldrb	r2, [r3, #20]
  2bfbd4:	6ae0      	ldr	r0, [r4, #44]
  2bfbd6:	0209      	lsls	r1, r1, #8
  2bfbd8:	4311      	orrs	r1, r2
  2bfbda:	0409      	lsls	r1, r1, #16
  2bfbdc:	1409      	asrs	r1, r1, #16
  2bfbde:	f0a3 fc63 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bfbe2:	1c05      	adds	r5, r0, #0
  2bfbe4:	7869      	ldrb	r1, [r5, #1]
  2bfbe6:	782b      	ldrb	r3, [r5, #0]
  2bfbe8:	6ae0      	ldr	r0, [r4, #44]
  2bfbea:	0209      	lsls	r1, r1, #8
  2bfbec:	4319      	orrs	r1, r3
  2bfbee:	f0a3 fc61 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bfbf2:	1c06      	adds	r6, r0, #0
  2bfbf4:	78e8      	ldrb	r0, [r5, #3]
  2bfbf6:	78ab      	ldrb	r3, [r5, #2]
  2bfbf8:	0200      	lsls	r0, r0, #8
  2bfbfa:	4318      	orrs	r0, r3
  2bfbfc:	0400      	lsls	r0, r0, #16
  2bfbfe:	1400      	asrs	r0, r0, #16
  2bfc00:	f7bf e8c6 	blx	27ed90 <_stack+0x1fed90>
  2bfc04:	1c07      	adds	r7, r0, #0
  2bfc06:	7968      	ldrb	r0, [r5, #5]
  2bfc08:	792b      	ldrb	r3, [r5, #4]
  2bfc0a:	0200      	lsls	r0, r0, #8
  2bfc0c:	4318      	orrs	r0, r3
  2bfc0e:	0400      	lsls	r0, r0, #16
  2bfc10:	1400      	asrs	r0, r0, #16
  2bfc12:	f7bf e8be 	blx	27ed90 <_stack+0x1fed90>
  2bfc16:	1c05      	adds	r5, r0, #0
  2bfc18:	79f0      	ldrb	r0, [r6, #7]
  2bfc1a:	79b3      	ldrb	r3, [r6, #6]
  2bfc1c:	0200      	lsls	r0, r0, #8
  2bfc1e:	4318      	orrs	r0, r3
  2bfc20:	0400      	lsls	r0, r0, #16
  2bfc22:	1400      	asrs	r0, r0, #16
  2bfc24:	f7bf e8b4 	blx	27ed90 <_stack+0x1fed90>
  2bfc28:	4680      	mov	r8, r0
  2bfc2a:	7a70      	ldrb	r0, [r6, #9]
  2bfc2c:	7a33      	ldrb	r3, [r6, #8]
  2bfc2e:	0200      	lsls	r0, r0, #8
  2bfc30:	4318      	orrs	r0, r3
  2bfc32:	0400      	lsls	r0, r0, #16
  2bfc34:	1400      	asrs	r0, r0, #16
  2bfc36:	f7bf e8ac 	blx	27ed90 <_stack+0x1fed90>
  2bfc3a:	4641      	mov	r1, r8
  2bfc3c:	4682      	mov	sl, r0
  2bfc3e:	1c38      	adds	r0, r7, #0
  2bfc40:	f7bf e9cc 	blx	27efdc <_stack+0x1fefdc>
  2bfc44:	4651      	mov	r1, sl
  2bfc46:	1c06      	adds	r6, r0, #0
  2bfc48:	1c28      	adds	r0, r5, #0
  2bfc4a:	f7bf e9c8 	blx	27efdc <_stack+0x1fefdc>
  2bfc4e:	6127      	str	r7, [r4, #16]
  2bfc50:	6165      	str	r5, [r4, #20]
  2bfc52:	61a6      	str	r6, [r4, #24]
  2bfc54:	61e0      	str	r0, [r4, #28]
  2bfc56:	1c20      	adds	r0, r4, #0
  2bfc58:	bc0c      	pop	{r2, r3}
  2bfc5a:	4690      	mov	r8, r2
  2bfc5c:	469a      	mov	sl, r3
  2bfc5e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bfc60:	003b3fd2 	.word	0x003b3fd2
  2bfc64:	0000329c 	.word	0x0000329c
