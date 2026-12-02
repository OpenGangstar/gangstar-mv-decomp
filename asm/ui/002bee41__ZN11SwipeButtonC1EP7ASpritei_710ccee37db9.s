/* _ZN11SwipeButtonC1EP7ASpritei
 * SwipeButton::SwipeButton(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61785
 * Address: 0x002bee41  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: SwipeButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61785
 * Status: analysis listing
 */

002bee40 <_ZN11SwipeButtonC1EP7ASpritei>:
  2bee40:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bee42:	4657      	mov	r7, sl
  2bee44:	4646      	mov	r6, r8
  2bee46:	b4c0      	push	{r6, r7}
  2bee48:	2300      	movs	r3, #0
  2bee4a:	4d2f      	ldr	r5, [pc, #188]	(2bef08 <_ZN11SwipeButtonC1EP7ASpritei+0xc8>)
  2bee4c:	1c04      	adds	r4, r0, #0
  2bee4e:	1c16      	adds	r6, r2, #0
  2bee50:	f7fb fcac 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2bee54:	4b2d      	ldr	r3, [pc, #180]	(2bef0c <_ZN11SwipeButtonC1EP7ASpritei+0xcc>)
  2bee56:	447d      	add	r5, pc
  2bee58:	1c31      	adds	r1, r6, #0
  2bee5a:	58eb      	ldr	r3, [r5, r3]
  2bee5c:	6ae0      	ldr	r0, [r4, #44]
  2bee5e:	1c1a      	adds	r2, r3, #0
  2bee60:	3208      	adds	r2, #8
  2bee62:	3370      	adds	r3, #112
  2bee64:	6022      	str	r2, [r4, #0]
  2bee66:	60a3      	str	r3, [r4, #8]
  2bee68:	324c      	adds	r2, #76
  2bee6a:	2300      	movs	r3, #0
  2bee6c:	6062      	str	r2, [r4, #4]
  2bee6e:	65a3      	str	r3, [r4, #88]
  2bee70:	f0a4 fb12 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bee74:	1c03      	adds	r3, r0, #0
  2bee76:	7d59      	ldrb	r1, [r3, #21]
  2bee78:	7d1a      	ldrb	r2, [r3, #20]
  2bee7a:	6ae0      	ldr	r0, [r4, #44]
  2bee7c:	0209      	lsls	r1, r1, #8
  2bee7e:	4311      	orrs	r1, r2
  2bee80:	0409      	lsls	r1, r1, #16
  2bee82:	1409      	asrs	r1, r1, #16
  2bee84:	f0a4 fb10 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bee88:	1c05      	adds	r5, r0, #0
  2bee8a:	7869      	ldrb	r1, [r5, #1]
  2bee8c:	782b      	ldrb	r3, [r5, #0]
  2bee8e:	6ae0      	ldr	r0, [r4, #44]
  2bee90:	0209      	lsls	r1, r1, #8
  2bee92:	4319      	orrs	r1, r3
  2bee94:	f0a4 fb0e 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bee98:	1c06      	adds	r6, r0, #0
  2bee9a:	78e8      	ldrb	r0, [r5, #3]
  2bee9c:	78ab      	ldrb	r3, [r5, #2]
  2bee9e:	0200      	lsls	r0, r0, #8
  2beea0:	4318      	orrs	r0, r3
  2beea2:	0400      	lsls	r0, r0, #16
  2beea4:	1400      	asrs	r0, r0, #16
  2beea6:	f7bf ef74 	blx	27ed90 <_stack+0x1fed90>
  2beeaa:	1c07      	adds	r7, r0, #0
  2beeac:	7968      	ldrb	r0, [r5, #5]
  2beeae:	792b      	ldrb	r3, [r5, #4]
  2beeb0:	0200      	lsls	r0, r0, #8
  2beeb2:	4318      	orrs	r0, r3
  2beeb4:	0400      	lsls	r0, r0, #16
  2beeb6:	1400      	asrs	r0, r0, #16
  2beeb8:	f7bf ef6a 	blx	27ed90 <_stack+0x1fed90>
  2beebc:	1c05      	adds	r5, r0, #0
  2beebe:	79f0      	ldrb	r0, [r6, #7]
  2beec0:	79b3      	ldrb	r3, [r6, #6]
  2beec2:	0200      	lsls	r0, r0, #8
  2beec4:	4318      	orrs	r0, r3
  2beec6:	0400      	lsls	r0, r0, #16
  2beec8:	1400      	asrs	r0, r0, #16
  2beeca:	f7bf ef62 	blx	27ed90 <_stack+0x1fed90>
  2beece:	4680      	mov	r8, r0
  2beed0:	7a70      	ldrb	r0, [r6, #9]
  2beed2:	7a33      	ldrb	r3, [r6, #8]
  2beed4:	0200      	lsls	r0, r0, #8
  2beed6:	4318      	orrs	r0, r3
  2beed8:	0400      	lsls	r0, r0, #16
  2beeda:	1400      	asrs	r0, r0, #16
  2beedc:	f7bf ef58 	blx	27ed90 <_stack+0x1fed90>
  2beee0:	4641      	mov	r1, r8
  2beee2:	4682      	mov	sl, r0
  2beee4:	1c38      	adds	r0, r7, #0
  2beee6:	f7c0 e87a 	blx	27efdc <_stack+0x1fefdc>
  2beeea:	4651      	mov	r1, sl
  2beeec:	1c06      	adds	r6, r0, #0
  2beeee:	1c28      	adds	r0, r5, #0
  2beef0:	f7c0 e874 	blx	27efdc <_stack+0x1fefdc>
  2beef4:	6127      	str	r7, [r4, #16]
  2beef6:	6165      	str	r5, [r4, #20]
  2beef8:	61a6      	str	r6, [r4, #24]
  2beefa:	61e0      	str	r0, [r4, #28]
  2beefc:	1c20      	adds	r0, r4, #0
  2beefe:	bc0c      	pop	{r2, r3}
  2bef00:	4690      	mov	r8, r2
  2bef02:	469a      	mov	sl, r3
  2bef04:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bef06:	46c0      	nop			(mov r8, r8)
  2bef08:	003b4d2e 	.word	0x003b4d2e
  2bef0c:	000015ec 	.word	0x000015ec
