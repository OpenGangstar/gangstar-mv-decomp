/* _ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE
 * Widgets::Arrows::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54584
 * Address: 0x0035eae5  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54584
 * Status: analysis listing
 */

0035eae4 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE>:
  35eae4:	b5f0      	push	{r4, r5, r6, r7, lr}
  35eae6:	1c0d      	adds	r5, r1, #0
  35eae8:	b083      	sub	sp, #12
  35eaea:	4c31      	ldr	r4, [pc, #196]	(35ebb0 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0xcc>)
  35eaec:	1c06      	adds	r6, r0, #0
  35eaee:	f7ff fa9b 	bl	35e028 <_ZN10MenuWidget7OnEventERN8RenderFX5EventE>
  35eaf2:	68ab      	ldr	r3, [r5, #8]
  35eaf4:	447c      	add	r4, pc
  35eaf6:	2b06      	cmp	r3, #6
  35eaf8:	d001      	beq.n	35eafe <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x1a>
  35eafa:	b003      	add	sp, #12
  35eafc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35eafe:	686f      	ldr	r7, [r5, #4]
  35eb00:	492c      	ldr	r1, [pc, #176]	(35ebb4 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0xd0>)
  35eb02:	1c38      	adds	r0, r7, #0
  35eb04:	1861      	adds	r1, r4, r1
  35eb06:	f71f eeaa 	blx	27e85c <_stack+0x1fe85c>
  35eb0a:	2800      	cmp	r0, #0
  35eb0c:	d115      	bne.n	35eb3a <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x56>
  35eb0e:	4b2a      	ldr	r3, [pc, #168]	(35ebb8 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0xd4>)
  35eb10:	58e3      	ldr	r3, [r4, r3]
  35eb12:	781c      	ldrb	r4, [r3, #0]
  35eb14:	2c00      	cmp	r4, #0
  35eb16:	d037      	beq.n	35eb88 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0xa4>
  35eb18:	2324      	movs	r3, #36
  35eb1a:	5ceb      	ldrb	r3, [r5, r3]
  35eb1c:	2b00      	cmp	r3, #0
  35eb1e:	d0ec      	beq.n	35eafa <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x16>
  35eb20:	6833      	ldr	r3, [r6, #0]
  35eb22:	1c30      	adds	r0, r6, #0
  35eb24:	699b      	ldr	r3, [r3, #24]
  35eb26:	4798      	blx	r3
  35eb28:	68f0      	ldr	r0, [r6, #12]
  35eb2a:	2800      	cmp	r0, #0
  35eb2c:	d0e5      	beq.n	35eafa <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x16>
  35eb2e:	6803      	ldr	r3, [r0, #0]
  35eb30:	1c31      	adds	r1, r6, #0
  35eb32:	2201      	movs	r2, #1
  35eb34:	6bdb      	ldr	r3, [r3, #60]
  35eb36:	4798      	blx	r3
  35eb38:	e7df      	b.n	35eafa <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x16>
  35eb3a:	4920      	ldr	r1, [pc, #128]	(35ebbc <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0xd8>)
  35eb3c:	1c38      	adds	r0, r7, #0
  35eb3e:	1861      	adds	r1, r4, r1
  35eb40:	f71f ee8c 	blx	27e85c <_stack+0x1fe85c>
  35eb44:	2800      	cmp	r0, #0
  35eb46:	d1e7      	bne.n	35eb18 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x34>
  35eb48:	4b1b      	ldr	r3, [pc, #108]	(35ebb8 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0xd4>)
  35eb4a:	58e3      	ldr	r3, [r4, r3]
  35eb4c:	781c      	ldrb	r4, [r3, #0]
  35eb4e:	2c00      	cmp	r4, #0
  35eb50:	d1e2      	bne.n	35eb18 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x34>
  35eb52:	f726 fa23 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35eb56:	215f      	movs	r1, #95
  35eb58:	2200      	movs	r2, #0
  35eb5a:	2300      	movs	r3, #0
  35eb5c:	9400      	str	r4, [sp, #0]
  35eb5e:	f00f fee5 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35eb62:	6971      	ldr	r1, [r6, #20]
  35eb64:	2900      	cmp	r1, #0
  35eb66:	dd04      	ble.n	35eb72 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x8e>
  35eb68:	69b0      	ldr	r0, [r6, #24]
  35eb6a:	3001      	adds	r0, #1
  35eb6c:	f720 e8e0 	blx	27ed30 <_stack+0x1fed30>
  35eb70:	61b1      	str	r1, [r6, #24]
  35eb72:	2201      	movs	r2, #1
  35eb74:	2324      	movs	r3, #36
  35eb76:	54ea      	strb	r2, [r5, r3]
  35eb78:	6833      	ldr	r3, [r6, #0]
  35eb7a:	1c30      	adds	r0, r6, #0
  35eb7c:	699b      	ldr	r3, [r3, #24]
  35eb7e:	4798      	blx	r3
  35eb80:	68f0      	ldr	r0, [r6, #12]
  35eb82:	2800      	cmp	r0, #0
  35eb84:	d1d3      	bne.n	35eb2e <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x4a>
  35eb86:	e7b8      	b.n	35eafa <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x16>
  35eb88:	f726 fa08 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35eb8c:	2300      	movs	r3, #0
  35eb8e:	215f      	movs	r1, #95
  35eb90:	2200      	movs	r2, #0
  35eb92:	9400      	str	r4, [sp, #0]
  35eb94:	f00f feca 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35eb98:	6973      	ldr	r3, [r6, #20]
  35eb9a:	2b00      	cmp	r3, #0
  35eb9c:	dde9      	ble.n	35eb72 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x8e>
  35eb9e:	69b2      	ldr	r2, [r6, #24]
  35eba0:	3a01      	subs	r2, #1
  35eba2:	61b2      	str	r2, [r6, #24]
  35eba4:	2a00      	cmp	r2, #0
  35eba6:	dae4      	bge.n	35eb72 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x8e>
  35eba8:	3b01      	subs	r3, #1
  35ebaa:	61b3      	str	r3, [r6, #24]
  35ebac:	e7e1      	b.n	35eb72 <_ZN7Widgets6Arrows7OnEventERN8RenderFX5EventE+0x8e>
  35ebae:	46c0      	nop			(mov r8, r8)
  35ebb0:	00315090 	.word	0x00315090
  35ebb4:	fff502ec 	.word	0xfff502ec
  35ebb8:	000020a0 	.word	0x000020a0
  35ebbc:	fff502fc 	.word	0xfff502fc
