/* _ZN7Widgets8Language7OnEventERN8RenderFX5EventE
 * Widgets::Language::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60264
 * Address: 0x00360a89  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60264
 * Status: analysis listing
 */

00360a88 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE>:
  360a88:	b5f0      	push	{r4, r5, r6, r7, lr}
  360a8a:	4657      	mov	r7, sl
  360a8c:	4646      	mov	r6, r8
  360a8e:	b4c0      	push	{r6, r7}
  360a90:	4c4e      	ldr	r4, [pc, #312]	(360bcc <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x144>)
  360a92:	688b      	ldr	r3, [r1, #8]
  360a94:	b085      	sub	sp, #20
  360a96:	447c      	add	r4, pc
  360a98:	1c05      	adds	r5, r0, #0
  360a9a:	1c0e      	adds	r6, r1, #0
  360a9c:	2b06      	cmp	r3, #6
  360a9e:	d004      	beq.n	360aaa <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x22>
  360aa0:	b005      	add	sp, #20
  360aa2:	bc0c      	pop	{r2, r3}
  360aa4:	4690      	mov	r8, r2
  360aa6:	469a      	mov	sl, r3
  360aa8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  360aaa:	6943      	ldr	r3, [r0, #20]
  360aac:	684f      	ldr	r7, [r1, #4]
  360aae:	4848      	ldr	r0, [pc, #288]	(360bd0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x148>)
  360ab0:	469a      	mov	sl, r3
  360ab2:	1c39      	adds	r1, r7, #0
  360ab4:	1820      	adds	r0, r4, r0
  360ab6:	f71d eed2 	blx	27e85c <_stack+0x1fe85c>
  360aba:	4680      	mov	r8, r0
  360abc:	2800      	cmp	r0, #0
  360abe:	d023      	beq.n	360b08 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x80>
  360ac0:	4844      	ldr	r0, [pc, #272]	(360bd4 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x14c>)
  360ac2:	1c39      	adds	r1, r7, #0
  360ac4:	1820      	adds	r0, r4, r0
  360ac6:	f71d eeca 	blx	27e85c <_stack+0x1fe85c>
  360aca:	2800      	cmp	r0, #0
  360acc:	d10c      	bne.n	360ae8 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x60>
  360ace:	4653      	mov	r3, sl
  360ad0:	3b01      	subs	r3, #1
  360ad2:	616b      	str	r3, [r5, #20]
  360ad4:	2b06      	cmp	r3, #6
  360ad6:	d06b      	beq.n	360bb0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x128>
  360ad8:	2b00      	cmp	r3, #0
  360ada:	da01      	bge.n	360ae0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x58>
  360adc:	2307      	movs	r3, #7
  360ade:	616b      	str	r3, [r5, #20]
  360ae0:	2201      	movs	r2, #1
  360ae2:	2324      	movs	r3, #36
  360ae4:	54f2      	strb	r2, [r6, r3]
  360ae6:	e052      	b.n	360b8e <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x106>
  360ae8:	483b      	ldr	r0, [pc, #236]	(360bd8 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x150>)
  360aea:	1c39      	adds	r1, r7, #0
  360aec:	1820      	adds	r0, r4, r0
  360aee:	f71d eeb6 	blx	27e85c <_stack+0x1fe85c>
  360af2:	2800      	cmp	r0, #0
  360af4:	d1d4      	bne.n	360aa0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x18>
  360af6:	4653      	mov	r3, sl
  360af8:	3301      	adds	r3, #1
  360afa:	2207      	movs	r2, #7
  360afc:	4013      	ands	r3, r2
  360afe:	616b      	str	r3, [r5, #20]
  360b00:	2b06      	cmp	r3, #6
  360b02:	d1ed      	bne.n	360ae0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x58>
  360b04:	616a      	str	r2, [r5, #20]
  360b06:	e7eb      	b.n	360ae0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x58>
  360b08:	f724 fa48 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  360b0c:	4643      	mov	r3, r8
  360b0e:	9300      	str	r3, [sp, #0]
  360b10:	2160      	movs	r1, #96
  360b12:	2300      	movs	r3, #0
  360b14:	2200      	movs	r2, #0
  360b16:	f00d ff09 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  360b1a:	f721 fc75 	bl	282408 <_ZN11Application11GetInstanceEv>
  360b1e:	4c2f      	ldr	r4, [pc, #188]	(360bdc <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x154>)
  360b20:	5903      	ldr	r3, [r0, r4]
  360b22:	685f      	ldr	r7, [r3, #4]
  360b24:	696b      	ldr	r3, [r5, #20]
  360b26:	42bb      	cmp	r3, r7
  360b28:	d02a      	beq.n	360b80 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0xf8>
  360b2a:	f7f5 f9d7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  360b2e:	4680      	mov	r8, r0
  360b30:	f721 fc6a 	bl	282408 <_ZN11Application11GetInstanceEv>
  360b34:	5904      	ldr	r4, [r0, r4]
  360b36:	6969      	ldr	r1, [r5, #20]
  360b38:	1c20      	adds	r0, r4, #0
  360b3a:	f005 ff43 	bl	3669c4 <_ZN13StringManager8loadPackEj>
  360b3e:	6969      	ldr	r1, [r5, #20]
  360b40:	1c20      	adds	r0, r4, #0
  360b42:	f005 f997 	bl	365e74 <_ZN13StringManager10switchPackEj>
  360b46:	6968      	ldr	r0, [r5, #20]
  360b48:	f005 f964 	bl	365e14 <_ZN13StringManager7isAsianEi>
  360b4c:	2800      	cmp	r0, #0
  360b4e:	d032      	beq.n	360bb6 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x12e>
  360b50:	6968      	ldr	r0, [r5, #20]
  360b52:	f005 f95f 	bl	365e14 <_ZN13StringManager7isAsianEi>
  360b56:	1c01      	adds	r1, r0, #0
  360b58:	4640      	mov	r0, r8
  360b5a:	f7f3 ff35 	bl	3549c8 <_ZN11MenuManager15enableAsianFontEb>
  360b5e:	4640      	mov	r0, r8
  360b60:	2101      	movs	r1, #1
  360b62:	f7f5 fafb 	bl	35615c <_ZN11MenuManager13preloadGlyphsEb>
  360b66:	ac02      	add	r4, sp, #8
  360b68:	1c20      	adds	r0, r4, #0
  360b6a:	f76a fb01 	bl	2cb170 <_ZN11PreferencesC1Ev>
  360b6e:	f769 ff7d 	bl	2caa6c <_ZN11Preferences18GetDefaultFilenameEv>
  360b72:	1c01      	adds	r1, r0, #0
  360b74:	1c20      	adds	r0, r4, #0
  360b76:	f76a f9bf 	bl	2caef8 <_ZN11Preferences13SampleAndSaveEPKc>
  360b7a:	1c20      	adds	r0, r4, #0
  360b7c:	f76a face 	bl	2cb11c <_ZN11PreferencesD1Ev>
  360b80:	f7f5 f9ac 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  360b84:	f7f4 fcdc 	bl	355540 <_ZN11MenuManager18updateLocalizationEv>
  360b88:	2201      	movs	r2, #1
  360b8a:	2324      	movs	r3, #36
  360b8c:	54f2      	strb	r2, [r6, r3]
  360b8e:	696b      	ldr	r3, [r5, #20]
  360b90:	4553      	cmp	r3, sl
  360b92:	d100      	bne.n	360b96 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x10e>
  360b94:	e784      	b.n	360aa0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x18>
  360b96:	f724 fa01 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  360b9a:	2300      	movs	r3, #0
  360b9c:	215f      	movs	r1, #95
  360b9e:	2200      	movs	r2, #0
  360ba0:	9300      	str	r3, [sp, #0]
  360ba2:	f00d fec3 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  360ba6:	682b      	ldr	r3, [r5, #0]
  360ba8:	1c28      	adds	r0, r5, #0
  360baa:	699b      	ldr	r3, [r3, #24]
  360bac:	4798      	blx	r3
  360bae:	e777      	b.n	360aa0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x18>
  360bb0:	2305      	movs	r3, #5
  360bb2:	616b      	str	r3, [r5, #20]
  360bb4:	e794      	b.n	360ae0 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0x58>
  360bb6:	6968      	ldr	r0, [r5, #20]
  360bb8:	f005 f92c 	bl	365e14 <_ZN13StringManager7isAsianEi>
  360bbc:	1c04      	adds	r4, r0, #0
  360bbe:	1c38      	adds	r0, r7, #0
  360bc0:	f005 f928 	bl	365e14 <_ZN13StringManager7isAsianEi>
  360bc4:	4284      	cmp	r4, r0
  360bc6:	d1c3      	bne.n	360b50 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0xc8>
  360bc8:	e7cd      	b.n	360b66 <_ZN7Widgets8Language7OnEventERN8RenderFX5EventE+0xde>
  360bca:	46c0      	nop			(mov r8, r8)
  360bcc:	003130ee 	.word	0x003130ee
  360bd0:	fff50814 	.word	0xfff50814
  360bd4:	fff50800 	.word	0xfff50800
  360bd8:	fff50808 	.word	0xfff50808
  360bdc:	000179e0 	.word	0x000179e0
