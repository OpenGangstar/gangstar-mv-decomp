/* _ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE
 * Widgets::Statistics::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69310
 * Address: 0x0035f04d  Size: 0x1a8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69310
 * Status: analysis listing
 */

0035f04c <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE>:
  35f04c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35f04e:	4647      	mov	r7, r8
  35f050:	b480      	push	{r7}
  35f052:	4e62      	ldr	r6, [pc, #392]	(35f1dc <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x190>)
  35f054:	1c04      	adds	r4, r0, #0
  35f056:	1c0d      	adds	r5, r1, #0
  35f058:	6848      	ldr	r0, [r1, #4]
  35f05a:	4961      	ldr	r1, [pc, #388]	(35f1e0 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x194>)
  35f05c:	447e      	add	r6, pc
  35f05e:	1871      	adds	r1, r6, r1
  35f060:	f71f ebfc 	blx	27e85c <_stack+0x1fe85c>
  35f064:	2800      	cmp	r0, #0
  35f066:	d10d      	bne.n	35f084 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x38>
  35f068:	4b5e      	ldr	r3, [pc, #376]	(35f1e4 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x198>)
  35f06a:	2201      	movs	r2, #1
  35f06c:	58f3      	ldr	r3, [r6, r3]
  35f06e:	701a      	strb	r2, [r3, #0]
  35f070:	68ab      	ldr	r3, [r5, #8]
  35f072:	2b05      	cmp	r3, #5
  35f074:	d021      	beq.n	35f0ba <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x6e>
  35f076:	2b06      	cmp	r3, #6
  35f078:	d007      	beq.n	35f08a <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x3e>
  35f07a:	2b01      	cmp	r3, #1
  35f07c:	d009      	beq.n	35f092 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x46>
  35f07e:	2201      	movs	r2, #1
  35f080:	2324      	movs	r3, #36
  35f082:	54ea      	strb	r2, [r5, r3]
  35f084:	bc04      	pop	{r2}
  35f086:	4690      	mov	r8, r2
  35f088:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35f08a:	f7f6 ff27 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35f08e:	f7f7 f859 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  35f092:	6a60      	ldr	r0, [r4, #36]
  35f094:	2398      	movs	r3, #152
  35f096:	6802      	ldr	r2, [r0, #0]
  35f098:	58d3      	ldr	r3, [r2, r3]
  35f09a:	4798      	blx	r3
  35f09c:	2800      	cmp	r0, #0
  35f09e:	d16b      	bne.n	35f178 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x12c>
  35f0a0:	2301      	movs	r3, #1
  35f0a2:	425b      	negs	r3, r3
  35f0a4:	61a3      	str	r3, [r4, #24]
  35f0a6:	6e23      	ldr	r3, [r4, #96]
  35f0a8:	2100      	movs	r1, #0
  35f0aa:	2b00      	cmp	r3, #0
  35f0ac:	d155      	bne.n	35f15a <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x10e>
  35f0ae:	4b4e      	ldr	r3, [pc, #312]	(35f1e8 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x19c>)
  35f0b0:	2201      	movs	r2, #1
  35f0b2:	6161      	str	r1, [r4, #20]
  35f0b4:	58f3      	ldr	r3, [r6, r3]
  35f0b6:	701a      	strb	r2, [r3, #0]
  35f0b8:	e7e1      	b.n	35f07e <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x32>
  35f0ba:	6828      	ldr	r0, [r5, #0]
  35f0bc:	f019 fb86 	bl	3787cc <_ZN7gameswf9character16get_world_matrixEv>
  35f0c0:	6943      	ldr	r3, [r0, #20]
  35f0c2:	6906      	ldr	r6, [r0, #16]
  35f0c4:	68c1      	ldr	r1, [r0, #12]
  35f0c6:	68e8      	ldr	r0, [r5, #12]
  35f0c8:	4698      	mov	r8, r3
  35f0ca:	f720 e860 	blx	27f18c <_stack+0x1ff18c>
  35f0ce:	1c31      	adds	r1, r6, #0
  35f0d0:	1c07      	adds	r7, r0, #0
  35f0d2:	6928      	ldr	r0, [r5, #16]
  35f0d4:	f720 e85a 	blx	27f18c <_stack+0x1ff18c>
  35f0d8:	1c01      	adds	r1, r0, #0
  35f0da:	1c38      	adds	r0, r7, #0
  35f0dc:	f71f ef7e 	blx	27efdc <_stack+0x1fefdc>
  35f0e0:	1c01      	adds	r1, r0, #0
  35f0e2:	4640      	mov	r0, r8
  35f0e4:	f71f ef7a 	blx	27efdc <_stack+0x1fefdc>
  35f0e8:	1c06      	adds	r6, r0, #0
  35f0ea:	69a0      	ldr	r0, [r4, #24]
  35f0ec:	1c43      	adds	r3, r0, #1
  35f0ee:	d059      	beq.n	35f1a4 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x158>
  35f0f0:	6963      	ldr	r3, [r4, #20]
  35f0f2:	4698      	mov	r8, r3
  35f0f4:	f71f ee4c 	blx	27ed90 <_stack+0x1fed90>
  35f0f8:	493c      	ldr	r1, [pc, #240]	(35f1ec <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x1a0>)
  35f0fa:	1c07      	adds	r7, r0, #0
  35f0fc:	1c30      	adds	r0, r6, #0
  35f0fe:	f71f efda 	blx	27f0b4 <_stack+0x1ff0b4>
  35f102:	1c01      	adds	r1, r0, #0
  35f104:	1c38      	adds	r0, r7, #0
  35f106:	f71f ef6a 	blx	27efdc <_stack+0x1fefdc>
  35f10a:	f71f ec44 	blx	27e994 <_stack+0x1fe994>
  35f10e:	2124      	movs	r1, #36
  35f110:	1c06      	adds	r6, r0, #0
  35f112:	f71f eb74 	blx	27e7fc <_stack+0x1fe7fc>
  35f116:	6e27      	ldr	r7, [r4, #96]
  35f118:	0ff3      	lsrs	r3, r6, #31
  35f11a:	1ac0      	subs	r0, r0, r3
  35f11c:	2100      	movs	r1, #0
  35f11e:	2f00      	cmp	r7, #0
  35f120:	d004      	beq.n	35f12c <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0xe0>
  35f122:	69e3      	ldr	r3, [r4, #28]
  35f124:	1d39      	adds	r1, r7, #4
  35f126:	18c0      	adds	r0, r0, r3
  35f128:	f71f ee02 	blx	27ed30 <_stack+0x1fed30>
  35f12c:	4541      	cmp	r1, r8
  35f12e:	d006      	beq.n	35f13e <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0xf2>
  35f130:	6161      	str	r1, [r4, #20]
  35f132:	2900      	cmp	r1, #0
  35f134:	db32      	blt.n	35f19c <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x150>
  35f136:	6823      	ldr	r3, [r4, #0]
  35f138:	1c20      	adds	r0, r4, #0
  35f13a:	699b      	ldr	r3, [r3, #24]
  35f13c:	4798      	blx	r3
  35f13e:	2e00      	cmp	r6, #0
  35f140:	db21      	blt.n	35f186 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x13a>
  35f142:	1c30      	adds	r0, r6, #0
  35f144:	2124      	movs	r1, #36
  35f146:	f71f edf4 	blx	27ed30 <_stack+0x1fed30>
  35f14a:	1c0a      	adds	r2, r1, #0
  35f14c:	6221      	str	r1, [r4, #32]
  35f14e:	68a0      	ldr	r0, [r4, #8]
  35f150:	6a61      	ldr	r1, [r4, #36]
  35f152:	2300      	movs	r3, #0
  35f154:	f051 fc5a 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  35f158:	e791      	b.n	35f07e <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x32>
  35f15a:	68a8      	ldr	r0, [r5, #8]
  35f15c:	1d19      	adds	r1, r3, #4
  35f15e:	3806      	subs	r0, #6
  35f160:	1e42      	subs	r2, r0, #1
  35f162:	4190      	sbcs	r0, r2
  35f164:	6962      	ldr	r2, [r4, #20]
  35f166:	1880      	adds	r0, r0, r2
  35f168:	f71f ede2 	blx	27ed30 <_stack+0x1fed30>
  35f16c:	4b1e      	ldr	r3, [pc, #120]	(35f1e8 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x19c>)
  35f16e:	2201      	movs	r2, #1
  35f170:	6161      	str	r1, [r4, #20]
  35f172:	58f3      	ldr	r3, [r6, r3]
  35f174:	701a      	strb	r2, [r3, #0]
  35f176:	e782      	b.n	35f07e <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x32>
  35f178:	68a0      	ldr	r0, [r4, #8]
  35f17a:	6a61      	ldr	r1, [r4, #36]
  35f17c:	6a22      	ldr	r2, [r4, #32]
  35f17e:	2301      	movs	r3, #1
  35f180:	f051 fc44 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  35f184:	e78c      	b.n	35f0a0 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x54>
  35f186:	1c30      	adds	r0, r6, #0
  35f188:	2124      	movs	r1, #36
  35f18a:	f71f edd2 	blx	27ed30 <_stack+0x1fed30>
  35f18e:	17cb      	asrs	r3, r1, #31
  35f190:	18c9      	adds	r1, r1, r3
  35f192:	4059      	eors	r1, r3
  35f194:	2223      	movs	r2, #35
  35f196:	1a52      	subs	r2, r2, r1
  35f198:	6222      	str	r2, [r4, #32]
  35f19a:	e7d8      	b.n	35f14e <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x102>
  35f19c:	3704      	adds	r7, #4
  35f19e:	1879      	adds	r1, r7, r1
  35f1a0:	6161      	str	r1, [r4, #20]
  35f1a2:	e7c8      	b.n	35f136 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0xea>
  35f1a4:	6a60      	ldr	r0, [r4, #36]
  35f1a6:	239c      	movs	r3, #156
  35f1a8:	005b      	lsls	r3, r3, #1
  35f1aa:	6802      	ldr	r2, [r0, #0]
  35f1ac:	58d3      	ldr	r3, [r2, r3]
  35f1ae:	4798      	blx	r3
  35f1b0:	490f      	ldr	r1, [pc, #60]	(35f1f0 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0x1a4>)
  35f1b2:	1c07      	adds	r7, r0, #0
  35f1b4:	1c30      	adds	r0, r6, #0
  35f1b6:	f71f ef7e 	blx	27f0b4 <_stack+0x1ff0b4>
  35f1ba:	4680      	mov	r8, r0
  35f1bc:	1c38      	adds	r0, r7, #0
  35f1be:	f71f ede8 	blx	27ed90 <_stack+0x1fed90>
  35f1c2:	1c01      	adds	r1, r0, #0
  35f1c4:	4640      	mov	r0, r8
  35f1c6:	f71f ef0a 	blx	27efdc <_stack+0x1fefdc>
  35f1ca:	f71f ebe4 	blx	27e994 <_stack+0x1fe994>
  35f1ce:	6963      	ldr	r3, [r4, #20]
  35f1d0:	61a0      	str	r0, [r4, #24]
  35f1d2:	4698      	mov	r8, r3
  35f1d4:	3b01      	subs	r3, #1
  35f1d6:	61e3      	str	r3, [r4, #28]
  35f1d8:	e78c      	b.n	35f0f4 <_ZN7Widgets10Statistics7OnEventERN8RenderFX5EventE+0xa8>
  35f1da:	46c0      	nop			(mov r8, r8)
  35f1dc:	00314b28 	.word	0x00314b28
  35f1e0:	fff5040c 	.word	0xfff5040c
  35f1e4:	00000b5c 	.word	0x00000b5c
  35f1e8:	00000610 	.word	0x00000610
  35f1ec:	c1a00000 	.word	0xc1a00000
  35f1f0:	41a00000 	.word	0x41a00000
