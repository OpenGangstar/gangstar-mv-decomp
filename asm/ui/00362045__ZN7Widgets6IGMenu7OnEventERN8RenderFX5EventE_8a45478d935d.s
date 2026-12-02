/* _ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE
 * Widgets::IGMenu::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48599
 * Address: 0x00362045  Size: 0x14c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48599
 * Status: analysis listing
 */

00362044 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE>:
  362044:	b5f0      	push	{r4, r5, r6, r7, lr}
  362046:	4647      	mov	r7, r8
  362048:	b480      	push	{r7}
  36204a:	b082      	sub	sp, #8
  36204c:	1c0d      	adds	r5, r1, #0
  36204e:	1c06      	adds	r6, r0, #0
  362050:	f7fb ffea 	bl	35e028 <_ZN10MenuWidget7OnEventERN8RenderFX5EventE>
  362054:	f7f3 ff42 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  362058:	f720 f9d6 	bl	282408 <_ZN11Application11GetInstanceEv>
  36205c:	4b45      	ldr	r3, [pc, #276]	(362174 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x130>)
  36205e:	4c46      	ldr	r4, [pc, #280]	(362178 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x134>)
  362060:	58c7      	ldr	r7, [r0, r3]
  362062:	68ab      	ldr	r3, [r5, #8]
  362064:	447c      	add	r4, pc
  362066:	2b06      	cmp	r3, #6
  362068:	d01d      	beq.n	3620a6 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x62>
  36206a:	2b06      	cmp	r3, #6
  36206c:	dd05      	ble.n	36207a <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x36>
  36206e:	2b08      	cmp	r3, #8
  362070:	d03e      	beq.n	3620f0 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0xac>
  362072:	b002      	add	sp, #8
  362074:	bc04      	pop	{r2}
  362076:	4690      	mov	r8, r2
  362078:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36207a:	2b01      	cmp	r3, #1
  36207c:	d8f9      	bhi.n	362072 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x2e>
  36207e:	686a      	ldr	r2, [r5, #4]
  362080:	493e      	ldr	r1, [pc, #248]	(36217c <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x138>)
  362082:	1c10      	adds	r0, r2, #0
  362084:	1861      	adds	r1, r4, r1
  362086:	4690      	mov	r8, r2
  362088:	f71c efc0 	blx	27f00c <_stack+0x1ff00c>
  36208c:	2800      	cmp	r0, #0
  36208e:	d059      	beq.n	362144 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x100>
  362090:	4642      	mov	r2, r8
  362092:	2307      	movs	r3, #7
  362094:	56d3      	ldrsb	r3, [r2, r3]
  362096:	6c71      	ldr	r1, [r6, #68]
  362098:	3b30      	subs	r3, #48
  36209a:	4299      	cmp	r1, r3
  36209c:	d04d      	beq.n	36213a <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0xf6>
  36209e:	2201      	movs	r2, #1
  3620a0:	2324      	movs	r3, #36
  3620a2:	54ea      	strb	r2, [r5, r3]
  3620a4:	e7e5      	b.n	362072 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x2e>
  3620a6:	686f      	ldr	r7, [r5, #4]
  3620a8:	4935      	ldr	r1, [pc, #212]	(362180 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x13c>)
  3620aa:	1c38      	adds	r0, r7, #0
  3620ac:	1861      	adds	r1, r4, r1
  3620ae:	f71c ebd6 	blx	27e85c <_stack+0x1fe85c>
  3620b2:	2800      	cmp	r0, #0
  3620b4:	d038      	beq.n	362128 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0xe4>
  3620b6:	4931      	ldr	r1, [pc, #196]	(36217c <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x138>)
  3620b8:	1c38      	adds	r0, r7, #0
  3620ba:	1861      	adds	r1, r4, r1
  3620bc:	f71c efa6 	blx	27f00c <_stack+0x1ff00c>
  3620c0:	2800      	cmp	r0, #0
  3620c2:	d0d6      	beq.n	362072 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x2e>
  3620c4:	4b2f      	ldr	r3, [pc, #188]	(362184 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x140>)
  3620c6:	2201      	movs	r2, #1
  3620c8:	58e3      	ldr	r3, [r4, r3]
  3620ca:	701a      	strb	r2, [r3, #0]
  3620cc:	686b      	ldr	r3, [r5, #4]
  3620ce:	6c71      	ldr	r1, [r6, #68]
  3620d0:	79db      	ldrb	r3, [r3, #7]
  3620d2:	061b      	lsls	r3, r3, #24
  3620d4:	161b      	asrs	r3, r3, #24
  3620d6:	3b30      	subs	r3, #48
  3620d8:	4299      	cmp	r1, r3
  3620da:	d02e      	beq.n	36213a <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0xf6>
  3620dc:	68f0      	ldr	r0, [r6, #12]
  3620de:	64b3      	str	r3, [r6, #72]
  3620e0:	2800      	cmp	r0, #0
  3620e2:	d0dc      	beq.n	36209e <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x5a>
  3620e4:	6803      	ldr	r3, [r0, #0]
  3620e6:	1c31      	adds	r1, r6, #0
  3620e8:	2202      	movs	r2, #2
  3620ea:	6bdb      	ldr	r3, [r3, #60]
  3620ec:	4798      	blx	r3
  3620ee:	e7d6      	b.n	36209e <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x5a>
  3620f0:	4922      	ldr	r1, [pc, #136]	(36217c <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x138>)
  3620f2:	6868      	ldr	r0, [r5, #4]
  3620f4:	1861      	adds	r1, r4, r1
  3620f6:	f71c ef8a 	blx	27f00c <_stack+0x1ff00c>
  3620fa:	2800      	cmp	r0, #0
  3620fc:	d0b9      	beq.n	362072 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x2e>
  3620fe:	4b22      	ldr	r3, [pc, #136]	(362188 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x144>)
  362100:	2201      	movs	r2, #1
  362102:	58e3      	ldr	r3, [r4, r3]
  362104:	701a      	strb	r2, [r3, #0]
  362106:	686b      	ldr	r3, [r5, #4]
  362108:	6c72      	ldr	r2, [r6, #68]
  36210a:	79db      	ldrb	r3, [r3, #7]
  36210c:	061b      	lsls	r3, r3, #24
  36210e:	161b      	asrs	r3, r3, #24
  362110:	3b30      	subs	r3, #48
  362112:	429a      	cmp	r2, r3
  362114:	d0ad      	beq.n	362072 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x2e>
  362116:	f722 ff41 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36211a:	2300      	movs	r3, #0
  36211c:	215f      	movs	r1, #95
  36211e:	2200      	movs	r2, #0
  362120:	9300      	str	r3, [sp, #0]
  362122:	f00c fc03 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  362126:	e7a4      	b.n	362072 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x2e>
  362128:	68f0      	ldr	r0, [r6, #12]
  36212a:	2800      	cmp	r0, #0
  36212c:	d0b7      	beq.n	36209e <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x5a>
  36212e:	6803      	ldr	r3, [r0, #0]
  362130:	1c31      	adds	r1, r6, #0
  362132:	2201      	movs	r2, #1
  362134:	6bdb      	ldr	r3, [r3, #60]
  362136:	4798      	blx	r3
  362138:	e7b1      	b.n	36209e <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x5a>
  36213a:	1c30      	adds	r0, r6, #0
  36213c:	2201      	movs	r2, #1
  36213e:	f7ff fed1 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  362142:	e7ac      	b.n	36209e <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x5a>
  362144:	490e      	ldr	r1, [pc, #56]	(362180 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x13c>)
  362146:	4640      	mov	r0, r8
  362148:	1861      	adds	r1, r4, r1
  36214a:	f71c eb88 	blx	27e85c <_stack+0x1fe85c>
  36214e:	1e05      	subs	r5, r0, #0
  362150:	d000      	beq.n	362154 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x110>
  362152:	e78e      	b.n	362072 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x2e>
  362154:	f7f3 fec2 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  362158:	6c31      	ldr	r1, [r6, #64]
  36215a:	4680      	mov	r8, r0
  36215c:	1c38      	adds	r0, r7, #0
  36215e:	f004 fc07 	bl	366970 <_ZNK13StringManager9getStringEi>
  362162:	490a      	ldr	r1, [pc, #40]	(36218c <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x148>)
  362164:	1c02      	adds	r2, r0, #0
  362166:	2301      	movs	r3, #1
  362168:	1861      	adds	r1, r4, r1
  36216a:	4640      	mov	r0, r8
  36216c:	9500      	str	r5, [sp, #0]
  36216e:	f7f2 fd85 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  362172:	e77e      	b.n	362072 <_ZN7Widgets6IGMenu7OnEventERN8RenderFX5EventE+0x2e>
  362174:	000179e0 	.word	0x000179e0
  362178:	00311b20 	.word	0x00311b20
  36217c:	fff50f9c 	.word	0xfff50f9c
  362180:	fff50d04 	.word	0xfff50d04
  362184:	00000610 	.word	0x00000610
  362188:	00000b5c 	.word	0x00000b5c
  36218c:	fff50444 	.word	0xfff50444
