/* _ZN17GameObjectManager4LoadEPc
 * GameObjectManager::Load(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70688
 * Address: 0x0029f109  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70688
 * Status: analysis listing
 */

0029f108 <_ZN17GameObjectManager4LoadEPc>:
  29f108:	b5f0      	push	{r4, r5, r6, r7, lr}
  29f10a:	465f      	mov	r7, fp
  29f10c:	4656      	mov	r6, sl
  29f10e:	464d      	mov	r5, r9
  29f110:	4644      	mov	r4, r8
  29f112:	b4f0      	push	{r4, r5, r6, r7}
  29f114:	4a46      	ldr	r2, [pc, #280]	(29f230 <_ZN17GameObjectManager4LoadEPc+0x128>)
  29f116:	4c47      	ldr	r4, [pc, #284]	(29f234 <_ZN17GameObjectManager4LoadEPc+0x12c>)
  29f118:	4b47      	ldr	r3, [pc, #284]	(29f238 <_ZN17GameObjectManager4LoadEPc+0x130>)
  29f11a:	4691      	mov	r9, r2
  29f11c:	44f9      	add	r9, pc
  29f11e:	44a5      	add	sp, r4
  29f120:	4680      	mov	r8, r0
  29f122:	4648      	mov	r0, r9
  29f124:	9301      	str	r3, [sp, #4]
  29f126:	58c3      	ldr	r3, [r0, r3]
  29f128:	4a44      	ldr	r2, [pc, #272]	(29f23c <_ZN17GameObjectManager4LoadEPc+0x134>)
  29f12a:	ac03      	add	r4, sp, #12
  29f12c:	681b      	ldr	r3, [r3, #0]
  29f12e:	446a      	add	r2, sp
  29f130:	6013      	str	r3, [r2, #0]
  29f132:	466b      	mov	r3, sp
  29f134:	331c      	adds	r3, #28
  29f136:	1c18      	adds	r0, r3, #0
  29f138:	2201      	movs	r2, #1
  29f13a:	9300      	str	r3, [sp, #0]
  29f13c:	f0ca feda 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  29f140:	9900      	ldr	r1, [sp, #0]
  29f142:	2200      	movs	r2, #0
  29f144:	1c20      	adds	r0, r4, #0
  29f146:	f0ca fc01 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  29f14a:	1c20      	adds	r0, r4, #0
  29f14c:	f0ca fa8a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29f150:	4b3b      	ldr	r3, [pc, #236]	(29f240 <_ZN17GameObjectManager4LoadEPc+0x138>)
  29f152:	4682      	mov	sl, r0
  29f154:	4648      	mov	r0, r9
  29f156:	58c3      	ldr	r3, [r0, r3]
  29f158:	4651      	mov	r1, sl
  29f15a:	681a      	ldr	r2, [r3, #0]
  29f15c:	4452      	add	r2, sl
  29f15e:	601a      	str	r2, [r3, #0]
  29f160:	2900      	cmp	r1, #0
  29f162:	dd41      	ble.n	29f1e8 <_ZN17GameObjectManager4LoadEPc+0xe0>
  29f164:	2201      	movs	r2, #1
  29f166:	2600      	movs	r6, #0
  29f168:	4693      	mov	fp, r2
  29f16a:	e022      	b.n	29f1b2 <_ZN17GameObjectManager4LoadEPc+0xaa>
  29f16c:	4640      	mov	r0, r8
  29f16e:	1c21      	adds	r1, r4, #0
  29f170:	f7ff fb76 	bl	29e860 <_ZN17GameObjectManager14LoadGameObjectER10DataStream>
  29f174:	1c05      	adds	r5, r0, #0
  29f176:	1c20      	adds	r0, r4, #0
  29f178:	f0ca fa48 	bl	36960c <_ZNK10DataStream4TellEv>
  29f17c:	4287      	cmp	r7, r0
  29f17e:	d004      	beq.n	29f18a <_ZN17GameObjectManager4LoadEPc+0x82>
  29f180:	1c20      	adds	r0, r4, #0
  29f182:	1c39      	adds	r1, r7, #0
  29f184:	2200      	movs	r2, #0
  29f186:	f0ca fa3b 	bl	369600 <_ZN10DataStream4SeekEii>
  29f18a:	2d00      	cmp	r5, #0
  29f18c:	d00e      	beq.n	29f1ac <_ZN17GameObjectManager4LoadEPc+0xa4>
  29f18e:	88ab      	ldrh	r3, [r5, #4]
  29f190:	4658      	mov	r0, fp
  29f192:	4203      	tst	r3, r0
  29f194:	d102      	bne.n	29f19c <_ZN17GameObjectManager4LoadEPc+0x94>
  29f196:	2102      	movs	r1, #2
  29f198:	420b      	tst	r3, r1
  29f19a:	d041      	beq.n	29f220 <_ZN17GameObjectManager4LoadEPc+0x118>
  29f19c:	1c28      	adds	r0, r5, #0
  29f19e:	f000 f9f3 	bl	29f588 <_ZNK11LevelObject15getFrameActionsEv>
  29f1a2:	1c29      	adds	r1, r5, #0
  29f1a4:	1c02      	adds	r2, r0, #0
  29f1a6:	4640      	mov	r0, r8
  29f1a8:	f7fe fc72 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  29f1ac:	3601      	adds	r6, #1
  29f1ae:	45b2      	cmp	sl, r6
  29f1b0:	dd1a      	ble.n	29f1e8 <_ZN17GameObjectManager4LoadEPc+0xe0>
  29f1b2:	1c20      	adds	r0, r4, #0
  29f1b4:	f0ca fa56 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29f1b8:	1c05      	adds	r5, r0, #0
  29f1ba:	1c20      	adds	r0, r4, #0
  29f1bc:	f0ca fa26 	bl	36960c <_ZNK10DataStream4TellEv>
  29f1c0:	1947      	adds	r7, r0, r5
  29f1c2:	1c20      	adds	r0, r4, #0
  29f1c4:	f0ca fb28 	bl	369818 <_ZN10DataStream5Peek4Ev>
  29f1c8:	380c      	subs	r0, #12
  29f1ca:	2801      	cmp	r0, #1
  29f1cc:	d8ce      	bhi.n	29f16c <_ZN17GameObjectManager4LoadEPc+0x64>
  29f1ce:	1c20      	adds	r0, r4, #0
  29f1d0:	f0ca fa1c 	bl	36960c <_ZNK10DataStream4TellEv>
  29f1d4:	4287      	cmp	r7, r0
  29f1d6:	d0e9      	beq.n	29f1ac <_ZN17GameObjectManager4LoadEPc+0xa4>
  29f1d8:	1c20      	adds	r0, r4, #0
  29f1da:	1c39      	adds	r1, r7, #0
  29f1dc:	2200      	movs	r2, #0
  29f1de:	3601      	adds	r6, #1
  29f1e0:	f0ca fa0e 	bl	369600 <_ZN10DataStream4SeekEii>
  29f1e4:	45b2      	cmp	sl, r6
  29f1e6:	dce4      	bgt.n	29f1b2 <_ZN17GameObjectManager4LoadEPc+0xaa>
  29f1e8:	4640      	mov	r0, r8
  29f1ea:	f7ff f97b 	bl	29e4e4 <_ZN17GameObjectManager20ConnectTeleportNodesEv>
  29f1ee:	4b15      	ldr	r3, [pc, #84]	(29f244 <_ZN17GameObjectManager4LoadEPc+0x13c>)
  29f1f0:	464a      	mov	r2, r9
  29f1f2:	9800      	ldr	r0, [sp, #0]
  29f1f4:	58d3      	ldr	r3, [r2, r3]
  29f1f6:	3308      	adds	r3, #8
  29f1f8:	9303      	str	r3, [sp, #12]
  29f1fa:	f0ca fee1 	bl	369fc0 <_ZN9ResStreamD1Ev>
  29f1fe:	9901      	ldr	r1, [sp, #4]
  29f200:	4648      	mov	r0, r9
  29f202:	5843      	ldr	r3, [r0, r1]
  29f204:	480d      	ldr	r0, [pc, #52]	(29f23c <_ZN17GameObjectManager4LoadEPc+0x134>)
  29f206:	4468      	add	r0, sp
  29f208:	6802      	ldr	r2, [r0, #0]
  29f20a:	681b      	ldr	r3, [r3, #0]
  29f20c:	429a      	cmp	r2, r3
  29f20e:	d10d      	bne.n	29f22c <_ZN17GameObjectManager4LoadEPc+0x124>
  29f210:	4b0d      	ldr	r3, [pc, #52]	(29f248 <_ZN17GameObjectManager4LoadEPc+0x140>)
  29f212:	449d      	add	sp, r3
  29f214:	bc3c      	pop	{r2, r3, r4, r5}
  29f216:	4690      	mov	r8, r2
  29f218:	4699      	mov	r9, r3
  29f21a:	46a2      	mov	sl, r4
  29f21c:	46ab      	mov	fp, r5
  29f21e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29f220:	4640      	mov	r0, r8
  29f222:	1c29      	adds	r1, r5, #0
  29f224:	2202      	movs	r2, #2
  29f226:	f7fe fc33 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  29f22a:	e7bf      	b.n	29f1ac <_ZN17GameObjectManager4LoadEPc+0xa4>
  29f22c:	f7df eb10 	blx	27e850 <_stack+0x1fe850>
  29f230:	003d4a68 	.word	0x003d4a68
  29f234:	fffffbbc 	.word	0xfffffbbc
  29f238:	00002ec8 	.word	0x00002ec8
  29f23c:	0000043c 	.word	0x0000043c
  29f240:	000013bc 	.word	0x000013bc
  29f244:	00002348 	.word	0x00002348
  29f248:	00000444 	.word	0x00000444
