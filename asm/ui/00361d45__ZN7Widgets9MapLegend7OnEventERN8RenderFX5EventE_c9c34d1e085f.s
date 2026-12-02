/* _ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE
 * Widgets::MapLegend::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48548
 * Address: 0x00361d45  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48548
 * Status: analysis listing
 */

00361d44 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE>:
  361d44:	b5f0      	push	{r4, r5, r6, r7, lr}
  361d46:	1c0e      	adds	r6, r1, #0
  361d48:	b083      	sub	sp, #12
  361d4a:	4c2a      	ldr	r4, [pc, #168]	(361df4 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xb0>)
  361d4c:	1c05      	adds	r5, r0, #0
  361d4e:	f7fc f96b 	bl	35e028 <_ZN10MenuWidget7OnEventERN8RenderFX5EventE>
  361d52:	68b3      	ldr	r3, [r6, #8]
  361d54:	447c      	add	r4, pc
  361d56:	2b06      	cmp	r3, #6
  361d58:	d001      	beq.n	361d5e <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0x1a>
  361d5a:	b003      	add	sp, #12
  361d5c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  361d5e:	4926      	ldr	r1, [pc, #152]	(361df8 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xb4>)
  361d60:	6870      	ldr	r0, [r6, #4]
  361d62:	1861      	adds	r1, r4, r1
  361d64:	f71c ed7a 	blx	27e85c <_stack+0x1fe85c>
  361d68:	1e07      	subs	r7, r0, #0
  361d6a:	d1f6      	bne.n	361d5a <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0x16>
  361d6c:	f723 f916 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  361d70:	215f      	movs	r1, #95
  361d72:	2200      	movs	r2, #0
  361d74:	2300      	movs	r3, #0
  361d76:	9700      	str	r7, [sp, #0]
  361d78:	f00c fdd8 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  361d7c:	2234      	movs	r2, #52
  361d7e:	5ca9      	ldrb	r1, [r5, r2]
  361d80:	2301      	movs	r3, #1
  361d82:	68a8      	ldr	r0, [r5, #8]
  361d84:	404b      	eors	r3, r1
  361d86:	061b      	lsls	r3, r3, #24
  361d88:	0e1b      	lsrs	r3, r3, #24
  361d8a:	54ab      	strb	r3, [r5, r2]
  361d8c:	6869      	ldr	r1, [r5, #4]
  361d8e:	2b00      	cmp	r3, #0
  361d90:	d120      	bne.n	361dd4 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0x90>
  361d92:	4a1a      	ldr	r2, [pc, #104]	(361dfc <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xb8>)
  361d94:	2300      	movs	r3, #0
  361d96:	18a2      	adds	r2, r4, r2
  361d98:	f051 fc3a 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  361d9c:	2334      	movs	r3, #52
  361d9e:	5ceb      	ldrb	r3, [r5, r3]
  361da0:	68a8      	ldr	r0, [r5, #8]
  361da2:	2b00      	cmp	r3, #0
  361da4:	d120      	bne.n	361de8 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xa4>
  361da6:	4a15      	ldr	r2, [pc, #84]	(361dfc <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xb8>)
  361da8:	18a2      	adds	r2, r4, r2
  361daa:	4915      	ldr	r1, [pc, #84]	(361e00 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xbc>)
  361dac:	2300      	movs	r3, #0
  361dae:	1861      	adds	r1, r4, r1
  361db0:	f051 fcc6 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  361db4:	2334      	movs	r3, #52
  361db6:	5ceb      	ldrb	r3, [r5, r3]
  361db8:	68a8      	ldr	r0, [r5, #8]
  361dba:	2b00      	cmp	r3, #0
  361dbc:	d117      	bne.n	361dee <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xaa>
  361dbe:	4a11      	ldr	r2, [pc, #68]	(361e04 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xc0>)
  361dc0:	18a2      	adds	r2, r4, r2
  361dc2:	4911      	ldr	r1, [pc, #68]	(361e08 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xc4>)
  361dc4:	2300      	movs	r3, #0
  361dc6:	1861      	adds	r1, r4, r1
  361dc8:	f051 fcba 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  361dcc:	2201      	movs	r2, #1
  361dce:	2324      	movs	r3, #36
  361dd0:	54f2      	strb	r2, [r6, r3]
  361dd2:	e7c2      	b.n	361d5a <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0x16>
  361dd4:	4a0d      	ldr	r2, [pc, #52]	(361e0c <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xc8>)
  361dd6:	2300      	movs	r3, #0
  361dd8:	18a2      	adds	r2, r4, r2
  361dda:	f051 fc19 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  361dde:	2334      	movs	r3, #52
  361de0:	5ceb      	ldrb	r3, [r5, r3]
  361de2:	68a8      	ldr	r0, [r5, #8]
  361de4:	2b00      	cmp	r3, #0
  361de6:	d0de      	beq.n	361da6 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0x62>
  361de8:	4a08      	ldr	r2, [pc, #32]	(361e0c <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xc8>)
  361dea:	18a2      	adds	r2, r4, r2
  361dec:	e7dd      	b.n	361daa <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0x66>
  361dee:	4a08      	ldr	r2, [pc, #32]	(361e10 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0xcc>)
  361df0:	18a2      	adds	r2, r4, r2
  361df2:	e7e6      	b.n	361dc2 <_ZN7Widgets9MapLegend7OnEventERN8RenderFX5EventE+0x7e>
  361df4:	00311e30 	.word	0x00311e30
  361df8:	fff50ed0 	.word	0xfff50ed0
  361dfc:	fff50eb0 	.word	0xfff50eb0
  361e00:	fff50ec0 	.word	0xfff50ec0
  361e04:	fff60e00 	.word	0xfff60e00
  361e08:	fff50edc 	.word	0xfff50edc
  361e0c:	fff50eb8 	.word	0xfff50eb8
  361e10:	fff4d688 	.word	0xfff4d688
