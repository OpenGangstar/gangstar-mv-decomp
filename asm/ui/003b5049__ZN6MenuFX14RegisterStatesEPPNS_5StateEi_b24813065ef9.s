/* _ZN6MenuFX14RegisterStatesEPPNS_5StateEi
 * MenuFX::RegisterStates(MenuFX::State**, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66005
 * Address: 0x003b5049  Size: 0x160
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66005
 * Status: analysis listing
 */

003b5048 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi>:
  3b5048:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b504a:	465f      	mov	r7, fp
  3b504c:	4656      	mov	r6, sl
  3b504e:	464d      	mov	r5, r9
  3b5050:	4644      	mov	r4, r8
  3b5052:	b4f0      	push	{r4, r5, r6, r7}
  3b5054:	4b50      	ldr	r3, [pc, #320]	(3b5198 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x150>)
  3b5056:	1c04      	adds	r4, r0, #0
  3b5058:	4850      	ldr	r0, [pc, #320]	(3b519c <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x154>)
  3b505a:	b0a9      	sub	sp, #164
  3b505c:	447b      	add	r3, pc
  3b505e:	9303      	str	r3, [sp, #12]
  3b5060:	581b      	ldr	r3, [r3, r0]
  3b5062:	9201      	str	r2, [sp, #4]
  3b5064:	9004      	str	r0, [sp, #16]
  3b5066:	681b      	ldr	r3, [r3, #0]
  3b5068:	9327      	str	r3, [sp, #156]
  3b506a:	2a00      	cmp	r2, #0
  3b506c:	dd33      	ble.n	3b50d6 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x8e>
  3b506e:	1d62      	adds	r2, r4, #5
  3b5070:	32ff      	adds	r2, #255
  3b5072:	9205      	str	r2, [sp, #20]
  3b5074:	2084      	movs	r0, #132
  3b5076:	2286      	movs	r2, #134
  3b5078:	1c0d      	adds	r5, r1, #0
  3b507a:	1c0e      	adds	r6, r1, #0
  3b507c:	2300      	movs	r3, #0
  3b507e:	0041      	lsls	r1, r0, #1
  3b5080:	0052      	lsls	r2, r2, #1
  3b5082:	2782      	movs	r7, #130
  3b5084:	469a      	mov	sl, r3
  3b5086:	468b      	mov	fp, r1
  3b5088:	9202      	str	r2, [sp, #8]
  3b508a:	007f      	lsls	r7, r7, #1
  3b508c:	46a9      	mov	r9, r5
  3b508e:	e00e      	b.n	3b50ae <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x66>
  3b5090:	59e2      	ldr	r2, [r4, r7]
  3b5092:	4641      	mov	r1, r8
  3b5094:	008b      	lsls	r3, r1, #2
  3b5096:	2000      	movs	r0, #0
  3b5098:	4659      	mov	r1, fp
  3b509a:	50d0      	str	r0, [r2, r3]
  3b509c:	5065      	str	r5, [r4, r1]
  3b509e:	59e2      	ldr	r2, [r4, r7]
  3b50a0:	ce02      	ldmia	r6!, {r1}
  3b50a2:	50d1      	str	r1, [r2, r3]
  3b50a4:	9b01      	ldr	r3, [sp, #4]
  3b50a6:	2201      	movs	r2, #1
  3b50a8:	4492      	add	sl, r2
  3b50aa:	4553      	cmp	r3, sl
  3b50ac:	dd42      	ble.n	3b5134 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0xec>
  3b50ae:	6833      	ldr	r3, [r6, #0]
  3b50b0:	605c      	str	r4, [r3, #4]
  3b50b2:	465b      	mov	r3, fp
  3b50b4:	58e3      	ldr	r3, [r4, r3]
  3b50b6:	1c1d      	adds	r5, r3, #0
  3b50b8:	3501      	adds	r5, #1
  3b50ba:	4698      	mov	r8, r3
  3b50bc:	2d00      	cmp	r5, #0
  3b50be:	d0e7      	beq.n	3b5090 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x48>
  3b50c0:	9802      	ldr	r0, [sp, #8]
  3b50c2:	5823      	ldr	r3, [r4, r0]
  3b50c4:	429d      	cmp	r5, r3
  3b50c6:	dde3      	ble.n	3b5090 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x48>
  3b50c8:	1069      	asrs	r1, r5, #1
  3b50ca:	1949      	adds	r1, r1, r5
  3b50cc:	9805      	ldr	r0, [sp, #20]
  3b50ce:	f7fb fd93 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b50d2:	e7dd      	b.n	3b5090 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x48>
  3b50d4:	4644      	mov	r4, r8
  3b50d6:	9b03      	ldr	r3, [sp, #12]
  3b50d8:	4a31      	ldr	r2, [pc, #196]	(3b51a0 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x158>)
  3b50da:	6c21      	ldr	r1, [r4, #64]
  3b50dc:	1c20      	adds	r0, r4, #0
  3b50de:	189a      	adds	r2, r3, r2
  3b50e0:	2300      	movs	r3, #0
  3b50e2:	f7fc f9d7 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  3b50e6:	6843      	ldr	r3, [r0, #4]
  3b50e8:	1c05      	adds	r5, r0, #0
  3b50ea:	2b00      	cmp	r3, #0
  3b50ec:	dd14      	ble.n	3b5118 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0xd0>
  3b50ee:	2001      	movs	r0, #1
  3b50f0:	2400      	movs	r4, #0
  3b50f2:	27fa      	movs	r7, #250
  3b50f4:	4680      	mov	r8, r0
  3b50f6:	682b      	ldr	r3, [r5, #0]
  3b50f8:	00a6      	lsls	r6, r4, #2
  3b50fa:	2102      	movs	r1, #2
  3b50fc:	5998      	ldr	r0, [r3, r6]
  3b50fe:	6803      	ldr	r3, [r0, #0]
  3b5100:	689b      	ldr	r3, [r3, #8]
  3b5102:	4798      	blx	r3
  3b5104:	2800      	cmp	r0, #0
  3b5106:	d003      	beq.n	3b5110 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0xc8>
  3b5108:	682b      	ldr	r3, [r5, #0]
  3b510a:	4641      	mov	r1, r8
  3b510c:	599b      	ldr	r3, [r3, r6]
  3b510e:	55d9      	strb	r1, [r3, r7]
  3b5110:	686b      	ldr	r3, [r5, #4]
  3b5112:	3401      	adds	r4, #1
  3b5114:	429c      	cmp	r4, r3
  3b5116:	dbee      	blt.n	3b50f6 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0xae>
  3b5118:	9a03      	ldr	r2, [sp, #12]
  3b511a:	9804      	ldr	r0, [sp, #16]
  3b511c:	5813      	ldr	r3, [r2, r0]
  3b511e:	9a27      	ldr	r2, [sp, #156]
  3b5120:	681b      	ldr	r3, [r3, #0]
  3b5122:	429a      	cmp	r2, r3
  3b5124:	d135      	bne.n	3b5192 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x14a>
  3b5126:	b029      	add	sp, #164
  3b5128:	bc3c      	pop	{r2, r3, r4, r5}
  3b512a:	4690      	mov	r8, r2
  3b512c:	4699      	mov	r9, r3
  3b512e:	46a2      	mov	sl, r4
  3b5130:	46ab      	mov	fp, r5
  3b5132:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b5134:	4b1b      	ldr	r3, [pc, #108]	(3b51a4 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x15c>)
  3b5136:	9903      	ldr	r1, [sp, #12]
  3b5138:	2700      	movs	r7, #0
  3b513a:	a807      	add	r0, sp, #28
  3b513c:	18cb      	adds	r3, r1, r3
  3b513e:	22ab      	movs	r2, #171
  3b5140:	464d      	mov	r5, r9
  3b5142:	4683      	mov	fp, r0
  3b5144:	9302      	str	r3, [sp, #8]
  3b5146:	4692      	mov	sl, r2
  3b5148:	46b9      	mov	r9, r7
  3b514a:	46a0      	mov	r8, r4
  3b514c:	e010      	b.n	3b5170 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x128>
  3b514e:	6828      	ldr	r0, [r5, #0]
  3b5150:	1c21      	adds	r1, r4, #0
  3b5152:	3048      	adds	r0, #72
  3b5154:	f7c3 fe50 	bl	378df8 <_ZN7gameswf8weak_ptrINS_9characterEEaSEPS1_>
  3b5158:	4648      	mov	r0, r9
  3b515a:	4653      	mov	r3, sl
  3b515c:	54e0      	strb	r0, [r4, r3]
  3b515e:	6828      	ldr	r0, [r5, #0]
  3b5160:	6803      	ldr	r3, [r0, #0]
  3b5162:	689b      	ldr	r3, [r3, #8]
  3b5164:	4798      	blx	r3
  3b5166:	9901      	ldr	r1, [sp, #4]
  3b5168:	3701      	adds	r7, #1
  3b516a:	3504      	adds	r5, #4
  3b516c:	42b9      	cmp	r1, r7
  3b516e:	ddb1      	ble.n	3b50d4 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x8c>
  3b5170:	682e      	ldr	r6, [r5, #0]
  3b5172:	4640      	mov	r0, r8
  3b5174:	3608      	adds	r6, #8
  3b5176:	1c31      	adds	r1, r6, #0
  3b5178:	f7fc fb7a 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b517c:	1e04      	subs	r4, r0, #0
  3b517e:	d1e6      	bne.n	3b514e <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x106>
  3b5180:	4658      	mov	r0, fp
  3b5182:	9902      	ldr	r1, [sp, #8]
  3b5184:	1c32      	adds	r2, r6, #0
  3b5186:	f6c9 eeac 	blx	27eee0 <_stack+0x1feee0>
  3b518a:	4658      	mov	r0, fp
  3b518c:	f7fb fea8 	bl	3b0ee0 <_ZL11message_logPKc>
  3b5190:	e7e9      	b.n	3b5166 <_ZN6MenuFX14RegisterStatesEPPNS_5StateEi+0x11e>
  3b5192:	f6c9 eb5e 	blx	27e850 <_stack+0x1fe850>
  3b5196:	46c0      	nop			(mov r8, r8)
  3b5198:	002beb28 	.word	0x002beb28
  3b519c:	00002ec8 	.word	0x00002ec8
  3b51a0:	fff4feec 	.word	0xfff4feec
  3b51a4:	fff54644 	.word	0xfff54644
