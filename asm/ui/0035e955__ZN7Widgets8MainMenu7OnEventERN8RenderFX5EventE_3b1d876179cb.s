/* _ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE
 * Widgets::MainMenu::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56106
 * Address: 0x0035e955  Size: 0x190
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56106
 * Status: analysis listing
 */

0035e954 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE>:
  35e954:	b5f0      	push	{r4, r5, r6, r7, lr}
  35e956:	4657      	mov	r7, sl
  35e958:	4646      	mov	r6, r8
  35e95a:	b4c0      	push	{r6, r7}
  35e95c:	b083      	sub	sp, #12
  35e95e:	1c0d      	adds	r5, r1, #0
  35e960:	1c06      	adds	r6, r0, #0
  35e962:	f7ff fb61 	bl	35e028 <_ZN10MenuWidget7OnEventERN8RenderFX5EventE>
  35e966:	f7f7 fab9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35e96a:	4c55      	ldr	r4, [pc, #340]	(35eac0 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x16c>)
  35e96c:	68ab      	ldr	r3, [r5, #8]
  35e96e:	1c07      	adds	r7, r0, #0
  35e970:	447c      	add	r4, pc
  35e972:	2b06      	cmp	r3, #6
  35e974:	d006      	beq.n	35e984 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x30>
  35e976:	2b08      	cmp	r3, #8
  35e978:	d047      	beq.n	35ea0a <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xb6>
  35e97a:	b003      	add	sp, #12
  35e97c:	bc0c      	pop	{r2, r3}
  35e97e:	4690      	mov	r8, r2
  35e980:	469a      	mov	sl, r3
  35e982:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35e984:	6869      	ldr	r1, [r5, #4]
  35e986:	4688      	mov	r8, r1
  35e988:	494e      	ldr	r1, [pc, #312]	(35eac4 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x170>)
  35e98a:	4640      	mov	r0, r8
  35e98c:	1861      	adds	r1, r4, r1
  35e98e:	f720 eb3e 	blx	27f00c <_stack+0x1ff00c>
  35e992:	2800      	cmp	r0, #0
  35e994:	d015      	beq.n	35e9c2 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x6e>
  35e996:	4b4c      	ldr	r3, [pc, #304]	(35eac8 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x174>)
  35e998:	1c38      	adds	r0, r7, #0
  35e99a:	191b      	adds	r3, r3, r4
  35e99c:	1c19      	adds	r1, r3, #0
  35e99e:	469a      	mov	sl, r3
  35e9a0:	f7f6 fcc0 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35e9a4:	4949      	ldr	r1, [pc, #292]	(35eacc <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x178>)
  35e9a6:	4680      	mov	r8, r0
  35e9a8:	f7fa faa8 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  35e9ac:	2375      	movs	r3, #117
  35e9ae:	4641      	mov	r1, r8
  35e9b0:	2201      	movs	r2, #1
  35e9b2:	54ca      	strb	r2, [r1, r3]
  35e9b4:	1c38      	adds	r0, r7, #0
  35e9b6:	4651      	mov	r1, sl
  35e9b8:	2200      	movs	r2, #0
  35e9ba:	f7f6 fd53 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  35e9be:	686b      	ldr	r3, [r5, #4]
  35e9c0:	4698      	mov	r8, r3
  35e9c2:	4943      	ldr	r1, [pc, #268]	(35ead0 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x17c>)
  35e9c4:	4640      	mov	r0, r8
  35e9c6:	1861      	adds	r1, r4, r1
  35e9c8:	f720 eb20 	blx	27f00c <_stack+0x1ff00c>
  35e9cc:	2800      	cmp	r0, #0
  35e9ce:	d04e      	beq.n	35ea6e <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x11a>
  35e9d0:	4b40      	ldr	r3, [pc, #256]	(35ead4 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x180>)
  35e9d2:	2201      	movs	r2, #1
  35e9d4:	58e3      	ldr	r3, [r4, r3]
  35e9d6:	701a      	strb	r2, [r3, #0]
  35e9d8:	686b      	ldr	r3, [r5, #4]
  35e9da:	79db      	ldrb	r3, [r3, #7]
  35e9dc:	061b      	lsls	r3, r3, #24
  35e9de:	161b      	asrs	r3, r3, #24
  35e9e0:	1c1a      	adds	r2, r3, #0
  35e9e2:	3b2e      	subs	r3, #46
  35e9e4:	3a30      	subs	r2, #48
  35e9e6:	00db      	lsls	r3, r3, #3
  35e9e8:	6372      	str	r2, [r6, #52]
  35e9ea:	18f3      	adds	r3, r6, r3
  35e9ec:	7a1c      	ldrb	r4, [r3, #8]
  35e9ee:	2c00      	cmp	r4, #0
  35e9f0:	d034      	beq.n	35ea5c <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x108>
  35e9f2:	68f0      	ldr	r0, [r6, #12]
  35e9f4:	2800      	cmp	r0, #0
  35e9f6:	d004      	beq.n	35ea02 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xae>
  35e9f8:	6803      	ldr	r3, [r0, #0]
  35e9fa:	1c31      	adds	r1, r6, #0
  35e9fc:	2201      	movs	r2, #1
  35e9fe:	6bdb      	ldr	r3, [r3, #60]
  35ea00:	4798      	blx	r3
  35ea02:	2201      	movs	r2, #1
  35ea04:	2324      	movs	r3, #36
  35ea06:	54ea      	strb	r2, [r5, r3]
  35ea08:	e7b7      	b.n	35e97a <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x26>
  35ea0a:	686d      	ldr	r5, [r5, #4]
  35ea0c:	4930      	ldr	r1, [pc, #192]	(35ead0 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x17c>)
  35ea0e:	1c28      	adds	r0, r5, #0
  35ea10:	1861      	adds	r1, r4, r1
  35ea12:	f720 eafc 	blx	27f00c <_stack+0x1ff00c>
  35ea16:	2800      	cmp	r0, #0
  35ea18:	d00c      	beq.n	35ea34 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xe0>
  35ea1a:	4b2f      	ldr	r3, [pc, #188]	(35ead8 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x184>)
  35ea1c:	2201      	movs	r2, #1
  35ea1e:	58e3      	ldr	r3, [r4, r3]
  35ea20:	701a      	strb	r2, [r3, #0]
  35ea22:	f726 fabb 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35ea26:	2300      	movs	r3, #0
  35ea28:	215f      	movs	r1, #95
  35ea2a:	2200      	movs	r2, #0
  35ea2c:	9300      	str	r3, [sp, #0]
  35ea2e:	f00f ff7d 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35ea32:	e7a2      	b.n	35e97a <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x26>
  35ea34:	4929      	ldr	r1, [pc, #164]	(35eadc <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x188>)
  35ea36:	1c28      	adds	r0, r5, #0
  35ea38:	1861      	adds	r1, r4, r1
  35ea3a:	f71f ef10 	blx	27e85c <_stack+0x1fe85c>
  35ea3e:	2800      	cmp	r0, #0
  35ea40:	d007      	beq.n	35ea52 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xfe>
  35ea42:	4927      	ldr	r1, [pc, #156]	(35eae0 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x18c>)
  35ea44:	1c28      	adds	r0, r5, #0
  35ea46:	1861      	adds	r1, r4, r1
  35ea48:	f71f ef08 	blx	27e85c <_stack+0x1fe85c>
  35ea4c:	2800      	cmp	r0, #0
  35ea4e:	d000      	beq.n	35ea52 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xfe>
  35ea50:	e793      	b.n	35e97a <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x26>
  35ea52:	4b21      	ldr	r3, [pc, #132]	(35ead8 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x184>)
  35ea54:	2201      	movs	r2, #1
  35ea56:	58e3      	ldr	r3, [r4, r3]
  35ea58:	701a      	strb	r2, [r3, #0]
  35ea5a:	e78e      	b.n	35e97a <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x26>
  35ea5c:	f726 fa9e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35ea60:	215e      	movs	r1, #94
  35ea62:	2200      	movs	r2, #0
  35ea64:	2300      	movs	r3, #0
  35ea66:	9400      	str	r4, [sp, #0]
  35ea68:	f00f ff60 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35ea6c:	e7c9      	b.n	35ea02 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xae>
  35ea6e:	491b      	ldr	r1, [pc, #108]	(35eadc <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x188>)
  35ea70:	4640      	mov	r0, r8
  35ea72:	1861      	adds	r1, r4, r1
  35ea74:	f71f eef2 	blx	27e85c <_stack+0x1fe85c>
  35ea78:	2800      	cmp	r0, #0
  35ea7a:	d014      	beq.n	35eaa6 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x152>
  35ea7c:	4918      	ldr	r1, [pc, #96]	(35eae0 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x18c>)
  35ea7e:	4640      	mov	r0, r8
  35ea80:	1861      	adds	r1, r4, r1
  35ea82:	f71f eeec 	blx	27e85c <_stack+0x1fe85c>
  35ea86:	2800      	cmp	r0, #0
  35ea88:	d000      	beq.n	35ea8c <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x138>
  35ea8a:	e776      	b.n	35e97a <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x26>
  35ea8c:	4b11      	ldr	r3, [pc, #68]	(35ead4 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x180>)
  35ea8e:	2201      	movs	r2, #1
  35ea90:	58e3      	ldr	r3, [r4, r3]
  35ea92:	701a      	strb	r2, [r3, #0]
  35ea94:	68f0      	ldr	r0, [r6, #12]
  35ea96:	2800      	cmp	r0, #0
  35ea98:	d0b3      	beq.n	35ea02 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xae>
  35ea9a:	6803      	ldr	r3, [r0, #0]
  35ea9c:	1c31      	adds	r1, r6, #0
  35ea9e:	2204      	movs	r2, #4
  35eaa0:	6bdb      	ldr	r3, [r3, #60]
  35eaa2:	4798      	blx	r3
  35eaa4:	e7ad      	b.n	35ea02 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xae>
  35eaa6:	4b0b      	ldr	r3, [pc, #44]	(35ead4 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0x180>)
  35eaa8:	2201      	movs	r2, #1
  35eaaa:	58e3      	ldr	r3, [r4, r3]
  35eaac:	701a      	strb	r2, [r3, #0]
  35eaae:	68f0      	ldr	r0, [r6, #12]
  35eab0:	2800      	cmp	r0, #0
  35eab2:	d0a6      	beq.n	35ea02 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xae>
  35eab4:	6803      	ldr	r3, [r0, #0]
  35eab6:	1c31      	adds	r1, r6, #0
  35eab8:	2203      	movs	r2, #3
  35eaba:	6bdb      	ldr	r3, [r3, #60]
  35eabc:	4798      	blx	r3
  35eabe:	e7a0      	b.n	35ea02 <_ZN7Widgets8MainMenu7OnEventERN8RenderFX5EventE+0xae>
  35eac0:	00315214 	.word	0x00315214
  35eac4:	fff502e4 	.word	0xfff502e4
  35eac8:	fff453bc 	.word	0xfff453bc
  35eacc:	00001024 	.word	0x00001024
  35ead0:	fff502c8 	.word	0xfff502c8
  35ead4:	00000610 	.word	0x00000610
  35ead8:	00000b5c 	.word	0x00000b5c
  35eadc:	fff502d0 	.word	0xfff502d0
  35eae0:	fff502dc 	.word	0xfff502dc
