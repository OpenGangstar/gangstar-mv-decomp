/* _ZN7Widgets8Controls7OnEventERN8RenderFX5EventE
 * Widgets::Controls::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65092
 * Address: 0x0036109d  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65092
 * Status: analysis listing
 */

0036109c <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE>:
  36109c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36109e:	4647      	mov	r7, r8
  3610a0:	b480      	push	{r7}
  3610a2:	4c40      	ldr	r4, [pc, #256]	(3611a4 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x108>)
  3610a4:	688b      	ldr	r3, [r1, #8]
  3610a6:	b084      	sub	sp, #16
  3610a8:	447c      	add	r4, pc
  3610aa:	1c06      	adds	r6, r0, #0
  3610ac:	1c0d      	adds	r5, r1, #0
  3610ae:	2b06      	cmp	r3, #6
  3610b0:	d007      	beq.n	3610c2 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x26>
  3610b2:	2324      	movs	r3, #36
  3610b4:	5ccb      	ldrb	r3, [r1, r3]
  3610b6:	2b00      	cmp	r3, #0
  3610b8:	d140      	bne.n	36113c <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0xa0>
  3610ba:	b004      	add	sp, #16
  3610bc:	bc04      	pop	{r2}
  3610be:	4690      	mov	r8, r2
  3610c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3610c2:	f721 f9a1 	bl	282408 <_ZN11Application11GetInstanceEv>
  3610c6:	686b      	ldr	r3, [r5, #4]
  3610c8:	4937      	ldr	r1, [pc, #220]	(3611a8 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x10c>)
  3610ca:	2701      	movs	r7, #1
  3610cc:	1c18      	adds	r0, r3, #0
  3610ce:	1861      	adds	r1, r4, r1
  3610d0:	4698      	mov	r8, r3
  3610d2:	f71d ebc4 	blx	27e85c <_stack+0x1fe85c>
  3610d6:	2800      	cmp	r0, #0
  3610d8:	d009      	beq.n	3610ee <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x52>
  3610da:	4934      	ldr	r1, [pc, #208]	(3611ac <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x110>)
  3610dc:	4640      	mov	r0, r8
  3610de:	2700      	movs	r7, #0
  3610e0:	1861      	adds	r1, r4, r1
  3610e2:	f71d ebbc 	blx	27e85c <_stack+0x1fe85c>
  3610e6:	2800      	cmp	r0, #0
  3610e8:	d109      	bne.n	3610fe <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x62>
  3610ea:	2701      	movs	r7, #1
  3610ec:	427f      	negs	r7, r7
  3610ee:	f723 ff55 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3610f2:	2300      	movs	r3, #0
  3610f4:	215f      	movs	r1, #95
  3610f6:	2200      	movs	r2, #0
  3610f8:	9300      	str	r3, [sp, #0]
  3610fa:	f00d fc17 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  3610fe:	1c28      	adds	r0, r5, #0
  361100:	f7fa ff5e 	bl	35bfc0 <_ZN8RenderFX5Event16GetCharacterPathEv>
  361104:	492a      	ldr	r1, [pc, #168]	(3611b0 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x114>)
  361106:	4680      	mov	r8, r0
  361108:	1861      	adds	r1, r4, r1
  36110a:	f71d ef80 	blx	27f00c <_stack+0x1ff00c>
  36110e:	2800      	cmp	r0, #0
  361110:	d02a      	beq.n	361168 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0xcc>
  361112:	6970      	ldr	r0, [r6, #20]
  361114:	1838      	adds	r0, r7, r0
  361116:	6170      	str	r0, [r6, #20]
  361118:	2800      	cmp	r0, #0
  36111a:	db21      	blt.n	361160 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0xc4>
  36111c:	2103      	movs	r1, #3
  36111e:	f71d ee08 	blx	27ed30 <_stack+0x1fed30>
  361122:	6171      	str	r1, [r6, #20]
  361124:	4b23      	ldr	r3, [pc, #140]	(3611b4 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x118>)
  361126:	00c9      	lsls	r1, r1, #3
  361128:	58e3      	ldr	r3, [r4, r3]
  36112a:	6818      	ldr	r0, [r3, #0]
  36112c:	4b22      	ldr	r3, [pc, #136]	(3611b8 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x11c>)
  36112e:	58e3      	ldr	r3, [r4, r3]
  361130:	58c9      	ldr	r1, [r1, r3]
  361132:	f760 ffbd 	bl	2c20b0 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>
  361136:	2201      	movs	r2, #1
  361138:	2324      	movs	r3, #36
  36113a:	54ea      	strb	r2, [r5, r3]
  36113c:	ac02      	add	r4, sp, #8
  36113e:	1c20      	adds	r0, r4, #0
  361140:	f76a f816 	bl	2cb170 <_ZN11PreferencesC1Ev>
  361144:	f769 fc92 	bl	2caa6c <_ZN11Preferences18GetDefaultFilenameEv>
  361148:	1c01      	adds	r1, r0, #0
  36114a:	1c20      	adds	r0, r4, #0
  36114c:	f769 fed4 	bl	2caef8 <_ZN11Preferences13SampleAndSaveEPKc>
  361150:	6833      	ldr	r3, [r6, #0]
  361152:	1c30      	adds	r0, r6, #0
  361154:	699b      	ldr	r3, [r3, #24]
  361156:	4798      	blx	r3
  361158:	1c20      	adds	r0, r4, #0
  36115a:	f769 ffdf 	bl	2cb11c <_ZN11PreferencesD1Ev>
  36115e:	e7ac      	b.n	3610ba <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x1e>
  361160:	2302      	movs	r3, #2
  361162:	6173      	str	r3, [r6, #20]
  361164:	2102      	movs	r1, #2
  361166:	e7dd      	b.n	361124 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x88>
  361168:	4914      	ldr	r1, [pc, #80]	(3611bc <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x120>)
  36116a:	4640      	mov	r0, r8
  36116c:	1861      	adds	r1, r4, r1
  36116e:	f71d ef4e 	blx	27f00c <_stack+0x1ff00c>
  361172:	2800      	cmp	r0, #0
  361174:	d0df      	beq.n	361136 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x9a>
  361176:	69b3      	ldr	r3, [r6, #24]
  361178:	18ff      	adds	r7, r7, r3
  36117a:	61b7      	str	r7, [r6, #24]
  36117c:	2f00      	cmp	r7, #0
  36117e:	db0c      	blt.n	36119a <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0xfe>
  361180:	2301      	movs	r3, #1
  361182:	401f      	ands	r7, r3
  361184:	61b7      	str	r7, [r6, #24]
  361186:	4b0b      	ldr	r3, [pc, #44]	(3611b4 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x118>)
  361188:	00ff      	lsls	r7, r7, #3
  36118a:	58e3      	ldr	r3, [r4, r3]
  36118c:	6818      	ldr	r0, [r3, #0]
  36118e:	4b0c      	ldr	r3, [pc, #48]	(3611c0 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x124>)
  361190:	58e3      	ldr	r3, [r4, r3]
  361192:	58f9      	ldr	r1, [r7, r3]
  361194:	f760 ff42 	bl	2c201c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  361198:	e7cd      	b.n	361136 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0x9a>
  36119a:	2301      	movs	r3, #1
  36119c:	61b3      	str	r3, [r6, #24]
  36119e:	2701      	movs	r7, #1
  3611a0:	e7f1      	b.n	361186 <_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE+0xea>
  3611a2:	46c0      	nop			(mov r8, r8)
  3611a4:	00312adc 	.word	0x00312adc
  3611a8:	fff50808 	.word	0xfff50808
  3611ac:	fff50800 	.word	0xfff50800
  3611b0:	fff50a38 	.word	0xfff50a38
  3611b4:	000034a4 	.word	0x000034a4
  3611b8:	00002f50 	.word	0x00002f50
  3611bc:	fff50a44 	.word	0xfff50a44
  3611c0:	000024c8 	.word	0x000024c8
