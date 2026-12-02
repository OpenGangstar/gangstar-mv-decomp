/* _ZN7Widgets7Mission7OnEventERN8RenderFX5EventE
 * Widgets::Mission::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59203
 * Address: 0x00361b89  Size: 0x120
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59203
 * Status: analysis listing
 */

00361b88 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE>:
  361b88:	b5f0      	push	{r4, r5, r6, r7, lr}
  361b8a:	4647      	mov	r7, r8
  361b8c:	b480      	push	{r7}
  361b8e:	4c3f      	ldr	r4, [pc, #252]	(361c8c <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x104>)
  361b90:	688b      	ldr	r3, [r1, #8]
  361b92:	b082      	sub	sp, #8
  361b94:	447c      	add	r4, pc
  361b96:	1c07      	adds	r7, r0, #0
  361b98:	1c0d      	adds	r5, r1, #0
  361b9a:	2b06      	cmp	r3, #6
  361b9c:	d003      	beq.n	361ba6 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x1e>
  361b9e:	b002      	add	sp, #8
  361ba0:	bc04      	pop	{r2}
  361ba2:	4690      	mov	r8, r2
  361ba4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  361ba6:	684e      	ldr	r6, [r1, #4]
  361ba8:	4939      	ldr	r1, [pc, #228]	(361c90 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x108>)
  361baa:	1c30      	adds	r0, r6, #0
  361bac:	1861      	adds	r1, r4, r1
  361bae:	f71c ee56 	blx	27e85c <_stack+0x1fe85c>
  361bb2:	2800      	cmp	r0, #0
  361bb4:	d130      	bne.n	361c18 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x90>
  361bb6:	4b37      	ldr	r3, [pc, #220]	(361c94 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x10c>)
  361bb8:	58e3      	ldr	r3, [r4, r3]
  361bba:	781b      	ldrb	r3, [r3, #0]
  361bbc:	2b00      	cmp	r3, #0
  361bbe:	d1ee      	bne.n	361b9e <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x16>
  361bc0:	f7f4 f98c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  361bc4:	4680      	mov	r8, r0
  361bc6:	4668      	mov	r0, sp
  361bc8:	f76a f93e 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  361bcc:	4668      	mov	r0, sp
  361bce:	f769 fb67 	bl	2cb2a0 <_ZNK8SaveGame14MiniSaveExistsEv>
  361bd2:	2800      	cmp	r0, #0
  361bd4:	d147      	bne.n	361c66 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0xde>
  361bd6:	69ba      	ldr	r2, [r7, #24]
  361bd8:	697b      	ldr	r3, [r7, #20]
  361bda:	429a      	cmp	r2, r3
  361bdc:	d04c      	beq.n	361c78 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0xf0>
  361bde:	492e      	ldr	r1, [pc, #184]	(361c98 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x110>)
  361be0:	4640      	mov	r0, r8
  361be2:	1861      	adds	r1, r4, r1
  361be4:	f7f3 fb9e 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  361be8:	2201      	movs	r2, #1
  361bea:	2370      	movs	r3, #112
  361bec:	54c2      	strb	r2, [r0, r3]
  361bee:	4b2b      	ldr	r3, [pc, #172]	(361c9c <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x114>)
  361bf0:	4640      	mov	r0, r8
  361bf2:	18e4      	adds	r4, r4, r3
  361bf4:	1c21      	adds	r1, r4, #0
  361bf6:	f7f3 fb95 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  361bfa:	4929      	ldr	r1, [pc, #164]	(361ca0 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x118>)
  361bfc:	f7f7 f97e 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  361c00:	4640      	mov	r0, r8
  361c02:	1c21      	adds	r1, r4, #0
  361c04:	2200      	movs	r2, #0
  361c06:	f7f3 fc2d 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  361c0a:	2201      	movs	r2, #1
  361c0c:	2324      	movs	r3, #36
  361c0e:	54ea      	strb	r2, [r5, r3]
  361c10:	4668      	mov	r0, sp
  361c12:	f76a f8ef 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  361c16:	e7c2      	b.n	361b9e <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x16>
  361c18:	4922      	ldr	r1, [pc, #136]	(361ca4 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x11c>)
  361c1a:	1c30      	adds	r0, r6, #0
  361c1c:	1861      	adds	r1, r4, r1
  361c1e:	f71c ee1e 	blx	27e85c <_stack+0x1fe85c>
  361c22:	2800      	cmp	r0, #0
  361c24:	d1bb      	bne.n	361b9e <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x16>
  361c26:	4b1b      	ldr	r3, [pc, #108]	(361c94 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x10c>)
  361c28:	58e3      	ldr	r3, [r4, r3]
  361c2a:	781b      	ldrb	r3, [r3, #0]
  361c2c:	2b00      	cmp	r3, #0
  361c2e:	d1b6      	bne.n	361b9e <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x16>
  361c30:	f7f4 f954 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  361c34:	4918      	ldr	r1, [pc, #96]	(361c98 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x110>)
  361c36:	1c06      	adds	r6, r0, #0
  361c38:	2701      	movs	r7, #1
  361c3a:	1861      	adds	r1, r4, r1
  361c3c:	f7f3 fb72 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  361c40:	2371      	movs	r3, #113
  361c42:	54c7      	strb	r7, [r0, r3]
  361c44:	4b15      	ldr	r3, [pc, #84]	(361c9c <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x114>)
  361c46:	1c30      	adds	r0, r6, #0
  361c48:	18e4      	adds	r4, r4, r3
  361c4a:	1c21      	adds	r1, r4, #0
  361c4c:	f7f3 fb6a 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  361c50:	4913      	ldr	r1, [pc, #76]	(361ca0 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x118>)
  361c52:	f7f7 f953 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  361c56:	1c30      	adds	r0, r6, #0
  361c58:	1c21      	adds	r1, r4, #0
  361c5a:	2200      	movs	r2, #0
  361c5c:	f7f3 fc02 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  361c60:	2324      	movs	r3, #36
  361c62:	54ef      	strb	r7, [r5, r3]
  361c64:	e79b      	b.n	361b9e <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x16>
  361c66:	490c      	ldr	r1, [pc, #48]	(361c98 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x110>)
  361c68:	4640      	mov	r0, r8
  361c6a:	1861      	adds	r1, r4, r1
  361c6c:	f7f3 fb5a 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  361c70:	2201      	movs	r2, #1
  361c72:	2373      	movs	r3, #115
  361c74:	54c2      	strb	r2, [r0, r3]
  361c76:	e7ba      	b.n	361bee <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x66>
  361c78:	4907      	ldr	r1, [pc, #28]	(361c98 <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x110>)
  361c7a:	4640      	mov	r0, r8
  361c7c:	1861      	adds	r1, r4, r1
  361c7e:	f7f3 fb51 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  361c82:	2201      	movs	r2, #1
  361c84:	2372      	movs	r3, #114
  361c86:	54c2      	strb	r2, [r0, r3]
  361c88:	e7b1      	b.n	361bee <_ZN7Widgets7Mission7OnEventERN8RenderFX5EventE+0x66>
  361c8a:	46c0      	nop			(mov r8, r8)
  361c8c:	00311ff0 	.word	0x00311ff0
  361c90:	fff50e90 	.word	0xfff50e90
  361c94:	000020a0 	.word	0x000020a0
  361c98:	fff4fdac 	.word	0xfff4fdac
  361c9c:	fff453bc 	.word	0xfff453bc
  361ca0:	00001024 	.word	0x00001024
  361ca4:	fff50ea0 	.word	0xfff50ea0
