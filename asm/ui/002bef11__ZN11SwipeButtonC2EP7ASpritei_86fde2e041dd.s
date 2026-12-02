/* _ZN11SwipeButtonC2EP7ASpritei
 * SwipeButton::SwipeButton(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67557
 * Address: 0x002bef11  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: SwipeButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67557
 * Status: analysis listing
 */

002bef10 <_ZN11SwipeButtonC2EP7ASpritei>:
  2bef10:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bef12:	4657      	mov	r7, sl
  2bef14:	4646      	mov	r6, r8
  2bef16:	b4c0      	push	{r6, r7}
  2bef18:	2300      	movs	r3, #0
  2bef1a:	4d2f      	ldr	r5, [pc, #188]	(2befd8 <_ZN11SwipeButtonC2EP7ASpritei+0xc8>)
  2bef1c:	1c04      	adds	r4, r0, #0
  2bef1e:	1c16      	adds	r6, r2, #0
  2bef20:	f7fb fc44 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bef24:	4b2d      	ldr	r3, [pc, #180]	(2befdc <_ZN11SwipeButtonC2EP7ASpritei+0xcc>)
  2bef26:	447d      	add	r5, pc
  2bef28:	1c31      	adds	r1, r6, #0
  2bef2a:	58eb      	ldr	r3, [r5, r3]
  2bef2c:	6ae0      	ldr	r0, [r4, #44]
  2bef2e:	1c1a      	adds	r2, r3, #0
  2bef30:	3208      	adds	r2, #8
  2bef32:	3370      	adds	r3, #112
  2bef34:	6022      	str	r2, [r4, #0]
  2bef36:	60a3      	str	r3, [r4, #8]
  2bef38:	324c      	adds	r2, #76
  2bef3a:	2300      	movs	r3, #0
  2bef3c:	6062      	str	r2, [r4, #4]
  2bef3e:	65a3      	str	r3, [r4, #88]
  2bef40:	f0a4 faaa 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bef44:	1c03      	adds	r3, r0, #0
  2bef46:	7d59      	ldrb	r1, [r3, #21]
  2bef48:	7d1a      	ldrb	r2, [r3, #20]
  2bef4a:	6ae0      	ldr	r0, [r4, #44]
  2bef4c:	0209      	lsls	r1, r1, #8
  2bef4e:	4311      	orrs	r1, r2
  2bef50:	0409      	lsls	r1, r1, #16
  2bef52:	1409      	asrs	r1, r1, #16
  2bef54:	f0a4 faa8 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bef58:	1c05      	adds	r5, r0, #0
  2bef5a:	7869      	ldrb	r1, [r5, #1]
  2bef5c:	782b      	ldrb	r3, [r5, #0]
  2bef5e:	6ae0      	ldr	r0, [r4, #44]
  2bef60:	0209      	lsls	r1, r1, #8
  2bef62:	4319      	orrs	r1, r3
  2bef64:	f0a4 faa6 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bef68:	1c06      	adds	r6, r0, #0
  2bef6a:	78e8      	ldrb	r0, [r5, #3]
  2bef6c:	78ab      	ldrb	r3, [r5, #2]
  2bef6e:	0200      	lsls	r0, r0, #8
  2bef70:	4318      	orrs	r0, r3
  2bef72:	0400      	lsls	r0, r0, #16
  2bef74:	1400      	asrs	r0, r0, #16
  2bef76:	f7bf ef0c 	blx	27ed90 <_stack+0x1fed90>
  2bef7a:	1c07      	adds	r7, r0, #0
  2bef7c:	7968      	ldrb	r0, [r5, #5]
  2bef7e:	792b      	ldrb	r3, [r5, #4]
  2bef80:	0200      	lsls	r0, r0, #8
  2bef82:	4318      	orrs	r0, r3
  2bef84:	0400      	lsls	r0, r0, #16
  2bef86:	1400      	asrs	r0, r0, #16
  2bef88:	f7bf ef02 	blx	27ed90 <_stack+0x1fed90>
  2bef8c:	1c05      	adds	r5, r0, #0
  2bef8e:	79f0      	ldrb	r0, [r6, #7]
  2bef90:	79b3      	ldrb	r3, [r6, #6]
  2bef92:	0200      	lsls	r0, r0, #8
  2bef94:	4318      	orrs	r0, r3
  2bef96:	0400      	lsls	r0, r0, #16
  2bef98:	1400      	asrs	r0, r0, #16
  2bef9a:	f7bf eefa 	blx	27ed90 <_stack+0x1fed90>
  2bef9e:	4680      	mov	r8, r0
  2befa0:	7a70      	ldrb	r0, [r6, #9]
  2befa2:	7a33      	ldrb	r3, [r6, #8]
  2befa4:	0200      	lsls	r0, r0, #8
  2befa6:	4318      	orrs	r0, r3
  2befa8:	0400      	lsls	r0, r0, #16
  2befaa:	1400      	asrs	r0, r0, #16
  2befac:	f7bf eef0 	blx	27ed90 <_stack+0x1fed90>
  2befb0:	4641      	mov	r1, r8
  2befb2:	4682      	mov	sl, r0
  2befb4:	1c38      	adds	r0, r7, #0
  2befb6:	f7c0 e812 	blx	27efdc <_stack+0x1fefdc>
  2befba:	4651      	mov	r1, sl
  2befbc:	1c06      	adds	r6, r0, #0
  2befbe:	1c28      	adds	r0, r5, #0
  2befc0:	f7c0 e80c 	blx	27efdc <_stack+0x1fefdc>
  2befc4:	6127      	str	r7, [r4, #16]
  2befc6:	6165      	str	r5, [r4, #20]
  2befc8:	61a6      	str	r6, [r4, #24]
  2befca:	61e0      	str	r0, [r4, #28]
  2befcc:	1c20      	adds	r0, r4, #0
  2befce:	bc0c      	pop	{r2, r3}
  2befd0:	4690      	mov	r8, r2
  2befd2:	469a      	mov	sl, r3
  2befd4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2befd6:	46c0      	nop			(mov r8, r8)
  2befd8:	003b4c5e 	.word	0x003b4c5e
  2befdc:	000015ec 	.word	0x000015ec
