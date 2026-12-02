/* _ZN7Widgets9Objective7OnEventERN8RenderFX5EventE
 * Widgets::Objective::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53938
 * Address: 0x00361e15  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53938
 * Status: analysis listing
 */

00361e14 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE>:
  361e14:	b5f0      	push	{r4, r5, r6, r7, lr}
  361e16:	1c0e      	adds	r6, r1, #0
  361e18:	b083      	sub	sp, #12
  361e1a:	4c2a      	ldr	r4, [pc, #168]	(361ec4 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xb0>)
  361e1c:	1c05      	adds	r5, r0, #0
  361e1e:	f7fc f903 	bl	35e028 <_ZN10MenuWidget7OnEventERN8RenderFX5EventE>
  361e22:	68b3      	ldr	r3, [r6, #8]
  361e24:	447c      	add	r4, pc
  361e26:	2b06      	cmp	r3, #6
  361e28:	d001      	beq.n	361e2e <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0x1a>
  361e2a:	b003      	add	sp, #12
  361e2c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  361e2e:	4926      	ldr	r1, [pc, #152]	(361ec8 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xb4>)
  361e30:	6870      	ldr	r0, [r6, #4]
  361e32:	1861      	adds	r1, r4, r1
  361e34:	f71c ed12 	blx	27e85c <_stack+0x1fe85c>
  361e38:	1e07      	subs	r7, r0, #0
  361e3a:	d1f6      	bne.n	361e2a <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0x16>
  361e3c:	f723 f8ae 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  361e40:	215f      	movs	r1, #95
  361e42:	2200      	movs	r2, #0
  361e44:	2300      	movs	r3, #0
  361e46:	9700      	str	r7, [sp, #0]
  361e48:	f00c fd70 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  361e4c:	7e2a      	ldrb	r2, [r5, #24]
  361e4e:	2301      	movs	r3, #1
  361e50:	68a8      	ldr	r0, [r5, #8]
  361e52:	4053      	eors	r3, r2
  361e54:	061b      	lsls	r3, r3, #24
  361e56:	0e1b      	lsrs	r3, r3, #24
  361e58:	762b      	strb	r3, [r5, #24]
  361e5a:	6869      	ldr	r1, [r5, #4]
  361e5c:	2b00      	cmp	r3, #0
  361e5e:	d122      	bne.n	361ea6 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0x92>
  361e60:	4a1a      	ldr	r2, [pc, #104]	(361ecc <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xb8>)
  361e62:	2300      	movs	r3, #0
  361e64:	18a2      	adds	r2, r4, r2
  361e66:	f051 fbd3 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  361e6a:	7e2b      	ldrb	r3, [r5, #24]
  361e6c:	68a8      	ldr	r0, [r5, #8]
  361e6e:	2b00      	cmp	r3, #0
  361e70:	d122      	bne.n	361eb8 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xa4>
  361e72:	4a16      	ldr	r2, [pc, #88]	(361ecc <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xb8>)
  361e74:	18a2      	adds	r2, r4, r2
  361e76:	4916      	ldr	r1, [pc, #88]	(361ed0 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xbc>)
  361e78:	2300      	movs	r3, #0
  361e7a:	1861      	adds	r1, r4, r1
  361e7c:	f051 fc60 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  361e80:	7e2b      	ldrb	r3, [r5, #24]
  361e82:	68a8      	ldr	r0, [r5, #8]
  361e84:	2b00      	cmp	r3, #0
  361e86:	d11a      	bne.n	361ebe <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xaa>
  361e88:	4a12      	ldr	r2, [pc, #72]	(361ed4 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xc0>)
  361e8a:	18a2      	adds	r2, r4, r2
  361e8c:	4912      	ldr	r1, [pc, #72]	(361ed8 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xc4>)
  361e8e:	2300      	movs	r3, #0
  361e90:	1861      	adds	r1, r4, r1
  361e92:	f051 fc55 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  361e96:	682b      	ldr	r3, [r5, #0]
  361e98:	1c28      	adds	r0, r5, #0
  361e9a:	699b      	ldr	r3, [r3, #24]
  361e9c:	4798      	blx	r3
  361e9e:	2201      	movs	r2, #1
  361ea0:	2324      	movs	r3, #36
  361ea2:	54f2      	strb	r2, [r6, r3]
  361ea4:	e7c1      	b.n	361e2a <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0x16>
  361ea6:	4a0d      	ldr	r2, [pc, #52]	(361edc <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xc8>)
  361ea8:	2300      	movs	r3, #0
  361eaa:	18a2      	adds	r2, r4, r2
  361eac:	f051 fbb0 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  361eb0:	7e2b      	ldrb	r3, [r5, #24]
  361eb2:	68a8      	ldr	r0, [r5, #8]
  361eb4:	2b00      	cmp	r3, #0
  361eb6:	d0dc      	beq.n	361e72 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0x5e>
  361eb8:	4a08      	ldr	r2, [pc, #32]	(361edc <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xc8>)
  361eba:	18a2      	adds	r2, r4, r2
  361ebc:	e7db      	b.n	361e76 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0x62>
  361ebe:	4a08      	ldr	r2, [pc, #32]	(361ee0 <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0xcc>)
  361ec0:	18a2      	adds	r2, r4, r2
  361ec2:	e7e3      	b.n	361e8c <_ZN7Widgets9Objective7OnEventERN8RenderFX5EventE+0x78>
  361ec4:	00311d60 	.word	0x00311d60
  361ec8:	fff50f04 	.word	0xfff50f04
  361ecc:	fff50eb0 	.word	0xfff50eb0
  361ed0:	fff50ef4 	.word	0xfff50ef4
  361ed4:	fff4d688 	.word	0xfff4d688
  361ed8:	fff50f14 	.word	0xfff50f14
  361edc:	fff50eb8 	.word	0xfff50eb8
  361ee0:	fff60e00 	.word	0xfff60e00
