/* _ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE
 * Widgets::GameSetting::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66216
 * Address: 0x00360999  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66216
 * Status: analysis listing
 */

00360998 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE>:
  360998:	b5f0      	push	{r4, r5, r6, r7, lr}
  36099a:	4647      	mov	r7, r8
  36099c:	b480      	push	{r7}
  36099e:	1c06      	adds	r6, r0, #0
  3609a0:	b082      	sub	sp, #8
  3609a2:	4c34      	ldr	r4, [pc, #208]	(360a74 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0xdc>)
  3609a4:	1c0d      	adds	r5, r1, #0
  3609a6:	f7fd fb3f 	bl	35e028 <_ZN10MenuWidget7OnEventERN8RenderFX5EventE>
  3609aa:	68f3      	ldr	r3, [r6, #12]
  3609ac:	447c      	add	r4, pc
  3609ae:	2b00      	cmp	r3, #0
  3609b0:	d002      	beq.n	3609b8 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0x20>
  3609b2:	68ab      	ldr	r3, [r5, #8]
  3609b4:	2b06      	cmp	r3, #6
  3609b6:	d003      	beq.n	3609c0 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0x28>
  3609b8:	b002      	add	sp, #8
  3609ba:	bc04      	pop	{r2}
  3609bc:	4690      	mov	r8, r2
  3609be:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3609c0:	686f      	ldr	r7, [r5, #4]
  3609c2:	492d      	ldr	r1, [pc, #180]	(360a78 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0xe0>)
  3609c4:	1c38      	adds	r0, r7, #0
  3609c6:	1861      	adds	r1, r4, r1
  3609c8:	f71d ef48 	blx	27e85c <_stack+0x1fe85c>
  3609cc:	4680      	mov	r8, r0
  3609ce:	2800      	cmp	r0, #0
  3609d0:	d029      	beq.n	360a26 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0x8e>
  3609d2:	492a      	ldr	r1, [pc, #168]	(360a7c <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0xe4>)
  3609d4:	1c38      	adds	r0, r7, #0
  3609d6:	1861      	adds	r1, r4, r1
  3609d8:	f71d ef40 	blx	27e85c <_stack+0x1fe85c>
  3609dc:	4680      	mov	r8, r0
  3609de:	2800      	cmp	r0, #0
  3609e0:	d034      	beq.n	360a4c <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0xb4>
  3609e2:	4927      	ldr	r1, [pc, #156]	(360a80 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0xe8>)
  3609e4:	1c38      	adds	r0, r7, #0
  3609e6:	1861      	adds	r1, r4, r1
  3609e8:	f71d ef38 	blx	27e85c <_stack+0x1fe85c>
  3609ec:	2800      	cmp	r0, #0
  3609ee:	d1e3      	bne.n	3609b8 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0x20>
  3609f0:	4b24      	ldr	r3, [pc, #144]	(360a84 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0xec>)
  3609f2:	58e3      	ldr	r3, [r4, r3]
  3609f4:	781c      	ldrb	r4, [r3, #0]
  3609f6:	2c00      	cmp	r4, #0
  3609f8:	d1de      	bne.n	3609b8 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0x20>
  3609fa:	f724 facf 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3609fe:	2160      	movs	r1, #96
  360a00:	2200      	movs	r2, #0
  360a02:	2300      	movs	r3, #0
  360a04:	9400      	str	r4, [sp, #0]
  360a06:	f00d ff91 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  360a0a:	68f0      	ldr	r0, [r6, #12]
  360a0c:	2201      	movs	r2, #1
  360a0e:	1c31      	adds	r1, r6, #0
  360a10:	6803      	ldr	r3, [r0, #0]
  360a12:	6bdb      	ldr	r3, [r3, #60]
  360a14:	4798      	blx	r3
  360a16:	f7f5 fa61 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  360a1a:	f7f4 fd91 	bl	355540 <_ZN11MenuManager18updateLocalizationEv>
  360a1e:	2201      	movs	r2, #1
  360a20:	2324      	movs	r3, #36
  360a22:	54ea      	strb	r2, [r5, r3]
  360a24:	e7c8      	b.n	3609b8 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0x20>
  360a26:	f724 fab9 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  360a2a:	4643      	mov	r3, r8
  360a2c:	9300      	str	r3, [sp, #0]
  360a2e:	215f      	movs	r1, #95
  360a30:	2200      	movs	r2, #0
  360a32:	2300      	movs	r3, #0
  360a34:	f00d ff7a 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  360a38:	68f0      	ldr	r0, [r6, #12]
  360a3a:	2202      	movs	r2, #2
  360a3c:	1c31      	adds	r1, r6, #0
  360a3e:	6803      	ldr	r3, [r0, #0]
  360a40:	6bdb      	ldr	r3, [r3, #60]
  360a42:	4798      	blx	r3
  360a44:	2201      	movs	r2, #1
  360a46:	2324      	movs	r3, #36
  360a48:	54ea      	strb	r2, [r5, r3]
  360a4a:	e7b5      	b.n	3609b8 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0x20>
  360a4c:	f724 faa6 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  360a50:	4643      	mov	r3, r8
  360a52:	9300      	str	r3, [sp, #0]
  360a54:	215f      	movs	r1, #95
  360a56:	2200      	movs	r2, #0
  360a58:	2300      	movs	r3, #0
  360a5a:	f00d ff67 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  360a5e:	68f0      	ldr	r0, [r6, #12]
  360a60:	2203      	movs	r2, #3
  360a62:	1c31      	adds	r1, r6, #0
  360a64:	6803      	ldr	r3, [r0, #0]
  360a66:	6bdb      	ldr	r3, [r3, #60]
  360a68:	4798      	blx	r3
  360a6a:	2201      	movs	r2, #1
  360a6c:	2324      	movs	r3, #36
  360a6e:	54ea      	strb	r2, [r5, r3]
  360a70:	e7a2      	b.n	3609b8 <_ZN7Widgets11GameSetting7OnEventERN8RenderFX5EventE+0x20>
  360a72:	46c0      	nop			(mov r8, r8)
  360a74:	003131d8 	.word	0x003131d8
  360a78:	fff50800 	.word	0xfff50800
  360a7c:	fff50808 	.word	0xfff50808
  360a80:	fff50814 	.word	0xfff50814
  360a84:	000020a0 	.word	0x000020a0
