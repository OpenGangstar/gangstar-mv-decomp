/* _ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE
 * EnvZoneMgr::Update(int, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57052
 * Address: 0x00321111  Size: 0x250
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57052
 * Status: analysis listing
 */

00321110 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE>:
  321110:	b5f0      	push	{r4, r5, r6, r7, lr}
  321112:	4657      	mov	r7, sl
  321114:	464e      	mov	r6, r9
  321116:	4645      	mov	r5, r8
  321118:	b4e0      	push	{r5, r6, r7}
  32111a:	1c04      	adds	r4, r0, #0
  32111c:	b088      	sub	sp, #32
  32111e:	6810      	ldr	r0, [r2, #0]
  321120:	4689      	mov	r9, r1
  321122:	6a21      	ldr	r1, [r4, #32]
  321124:	1c16      	adds	r6, r2, #0
  321126:	f75d ebbe 	blx	27e8a4 <_stack+0x1fe8a4>
  32112a:	6a61      	ldr	r1, [r4, #36]
  32112c:	1c05      	adds	r5, r0, #0
  32112e:	6870      	ldr	r0, [r6, #4]
  321130:	f75d ebb8 	blx	27e8a4 <_stack+0x1fe8a4>
  321134:	6aa1      	ldr	r1, [r4, #40]
  321136:	4680      	mov	r8, r0
  321138:	68b0      	ldr	r0, [r6, #8]
  32113a:	f75d ebb4 	blx	27e8a4 <_stack+0x1fe8a4>
  32113e:	1c29      	adds	r1, r5, #0
  321140:	4682      	mov	sl, r0
  321142:	1c28      	adds	r0, r5, #0
  321144:	f75e e822 	blx	27f18c <_stack+0x1ff18c>
  321148:	4641      	mov	r1, r8
  32114a:	1c05      	adds	r5, r0, #0
  32114c:	4640      	mov	r0, r8
  32114e:	f75e e81e 	blx	27f18c <_stack+0x1ff18c>
  321152:	1c01      	adds	r1, r0, #0
  321154:	1c28      	adds	r0, r5, #0
  321156:	f75d ef42 	blx	27efdc <_stack+0x1fefdc>
  32115a:	4651      	mov	r1, sl
  32115c:	1c05      	adds	r5, r0, #0
  32115e:	4650      	mov	r0, sl
  321160:	f75e e814 	blx	27f18c <_stack+0x1ff18c>
  321164:	1c01      	adds	r1, r0, #0
  321166:	1c28      	adds	r0, r5, #0
  321168:	f75d ef38 	blx	27efdc <_stack+0x1fefdc>
  32116c:	f75d edb6 	blx	27ecdc <_stack+0x1fecdc>
  321170:	f75d eade 	blx	27e730 <_stack+0x1fe730>
  321174:	9002      	str	r0, [sp, #8]
  321176:	9103      	str	r1, [sp, #12]
  321178:	6833      	ldr	r3, [r6, #0]
  32117a:	4f6e      	ldr	r7, [pc, #440]	(321334 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x224>)
  32117c:	6860      	ldr	r0, [r4, #4]
  32117e:	6223      	str	r3, [r4, #32]
  321180:	6873      	ldr	r3, [r6, #4]
  321182:	447f      	add	r7, pc
  321184:	6263      	str	r3, [r4, #36]
  321186:	68b3      	ldr	r3, [r6, #8]
  321188:	62a3      	str	r3, [r4, #40]
  32118a:	2800      	cmp	r0, #0
  32118c:	d004      	beq.n	321198 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x88>
  32118e:	1c31      	adds	r1, r6, #0
  321190:	f7ff fdb2 	bl	320cf8 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE>
  321194:	2800      	cmp	r0, #0
  321196:	d112      	bne.n	3211be <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xae>
  321198:	6965      	ldr	r5, [r4, #20]
  32119a:	69a3      	ldr	r3, [r4, #24]
  32119c:	429d      	cmp	r5, r3
  32119e:	d104      	bne.n	3211aa <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x9a>
  3211a0:	e00d      	b.n	3211be <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xae>
  3211a2:	69a3      	ldr	r3, [r4, #24]
  3211a4:	3504      	adds	r5, #4
  3211a6:	429d      	cmp	r5, r3
  3211a8:	d009      	beq.n	3211be <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xae>
  3211aa:	682a      	ldr	r2, [r5, #0]
  3211ac:	1c31      	adds	r1, r6, #0
  3211ae:	1c10      	adds	r0, r2, #0
  3211b0:	4690      	mov	r8, r2
  3211b2:	f7ff fda1 	bl	320cf8 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE>
  3211b6:	2800      	cmp	r0, #0
  3211b8:	d0f3      	beq.n	3211a2 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x92>
  3211ba:	4646      	mov	r6, r8
  3211bc:	e000      	b.n	3211c0 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xb0>
  3211be:	2600      	movs	r6, #0
  3211c0:	4b5d      	ldr	r3, [pc, #372]	(321338 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x228>)
  3211c2:	58f8      	ldr	r0, [r7, r3]
  3211c4:	469a      	mov	sl, r3
  3211c6:	f7fe fd03 	bl	31fbd0 <_ZNK7DayTime7getTimeEv>
  3211ca:	4b5c      	ldr	r3, [pc, #368]	(32133c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x22c>)
  3211cc:	1c05      	adds	r5, r0, #0
  3211ce:	58fb      	ldr	r3, [r7, r3]
  3211d0:	6819      	ldr	r1, [r3, #0]
  3211d2:	f75d ebd4 	blx	27e97c <_stack+0x1fe97c>
  3211d6:	2201      	movs	r2, #1
  3211d8:	4690      	mov	r8, r2
  3211da:	2800      	cmp	r0, #0
  3211dc:	d10e      	bne.n	3211fc <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xec>
  3211de:	2300      	movs	r3, #0
  3211e0:	4698      	mov	r8, r3
  3211e2:	4b57      	ldr	r3, [pc, #348]	(321340 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x230>)
  3211e4:	1c28      	adds	r0, r5, #0
  3211e6:	58fb      	ldr	r3, [r7, r3]
  3211e8:	6819      	ldr	r1, [r3, #0]
  3211ea:	f75d ecfa 	blx	27ebe0 <_stack+0x1febe0>
  3211ee:	2800      	cmp	r0, #0
  3211f0:	d000      	beq.n	3211f4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xe4>
  3211f2:	e094      	b.n	32131e <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x20e>
  3211f4:	4642      	mov	r2, r8
  3211f6:	0613      	lsls	r3, r2, #24
  3211f8:	0e1b      	lsrs	r3, r3, #24
  3211fa:	4698      	mov	r8, r3
  3211fc:	2e00      	cmp	r6, #0
  3211fe:	d02f      	beq.n	321260 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x150>
  321200:	6865      	ldr	r5, [r4, #4]
  321202:	42b5      	cmp	r5, r6
  321204:	d02d      	beq.n	321262 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x152>
  321206:	2300      	movs	r3, #0
  321208:	60a3      	str	r3, [r4, #8]
  32120a:	4b4e      	ldr	r3, [pc, #312]	(321344 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x234>)
  32120c:	58fb      	ldr	r3, [r7, r3]
  32120e:	681b      	ldr	r3, [r3, #0]
  321210:	60e3      	str	r3, [r4, #12]
  321212:	9802      	ldr	r0, [sp, #8]
  321214:	9903      	ldr	r1, [sp, #12]
  321216:	f75d ecc6 	blx	27eba4 <_stack+0x1feba4>
  32121a:	494b      	ldr	r1, [pc, #300]	(321348 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x238>)
  32121c:	f75d eb0c 	blx	27e838 <_stack+0x1fe838>
  321220:	2800      	cmp	r0, #0
  321222:	d000      	beq.n	321226 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x116>
  321224:	e068      	b.n	3212f8 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x1e8>
  321226:	6025      	str	r5, [r4, #0]
  321228:	6066      	str	r6, [r4, #4]
  32122a:	2d00      	cmp	r5, #0
  32122c:	d00d      	beq.n	32124a <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x13a>
  32122e:	4643      	mov	r3, r8
  321230:	2b00      	cmp	r3, #0
  321232:	d064      	beq.n	3212fe <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x1ee>
  321234:	6d6a      	ldr	r2, [r5, #84]
  321236:	6d73      	ldr	r3, [r6, #84]
  321238:	429a      	cmp	r2, r3
  32123a:	d064      	beq.n	321306 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x1f6>
  32123c:	68e1      	ldr	r1, [r4, #12]
  32123e:	1c28      	adds	r0, r5, #0
  321240:	f7ff fe84 	bl	320f4c <_ZN7EnvZone10DeactivateEi>
  321244:	6865      	ldr	r5, [r4, #4]
  321246:	1e2e      	subs	r6, r5, #0
  321248:	d00b      	beq.n	321262 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x152>
  32124a:	68e1      	ldr	r1, [r4, #12]
  32124c:	1c30      	adds	r0, r6, #0
  32124e:	2201      	movs	r2, #1
  321250:	f7ff fea8 	bl	320fa4 <_ZN7EnvZone8ActivateEib>
  321254:	6863      	ldr	r3, [r4, #4]
  321256:	4652      	mov	r2, sl
  321258:	58b8      	ldr	r0, [r7, r2]
  32125a:	6e19      	ldr	r1, [r3, #96]
  32125c:	f7fe ffe8 	bl	320230 <_ZN7DayTime19setAmbientLightNameEPKc>
  321260:	6865      	ldr	r5, [r4, #4]
  321262:	7c23      	ldrb	r3, [r4, #16]
  321264:	4543      	cmp	r3, r8
  321266:	d006      	beq.n	321276 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x166>
  321268:	4643      	mov	r3, r8
  32126a:	1c28      	adds	r0, r5, #0
  32126c:	7423      	strb	r3, [r4, #16]
  32126e:	4641      	mov	r1, r8
  321270:	f7ff ff14 	bl	32109c <_ZN7EnvZone18SwitchAmbientSoundEb>
  321274:	6865      	ldr	r5, [r4, #4]
  321276:	68a0      	ldr	r0, [r4, #8]
  321278:	68e6      	ldr	r6, [r4, #12]
  32127a:	464a      	mov	r2, r9
  32127c:	1813      	adds	r3, r2, r0
  32127e:	42b3      	cmp	r3, r6
  321280:	dd00      	ble.n	321284 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x174>
  321282:	1c33      	adds	r3, r6, #0
  321284:	60a3      	str	r3, [r4, #8]
  321286:	2d00      	cmp	r5, #0
  321288:	d04e      	beq.n	321328 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x218>
  32128a:	f75d ed82 	blx	27ed90 <_stack+0x1fed90>
  32128e:	6824      	ldr	r4, [r4, #0]
  321290:	46a2      	mov	sl, r4
  321292:	1c04      	adds	r4, r0, #0
  321294:	1c30      	adds	r0, r6, #0
  321296:	f75d ed7c 	blx	27ed90 <_stack+0x1fed90>
  32129a:	1c01      	adds	r1, r0, #0
  32129c:	1c20      	adds	r0, r4, #0
  32129e:	f75d ef0a 	blx	27f0b4 <_stack+0x1ff0b4>
  3212a2:	ac07      	add	r4, sp, #28
  3212a4:	ab05      	add	r3, sp, #20
  3212a6:	1c02      	adds	r2, r0, #0
  3212a8:	ae06      	add	r6, sp, #24
  3212aa:	4698      	mov	r8, r3
  3212ac:	9301      	str	r3, [sp, #4]
  3212ae:	1c28      	adds	r0, r5, #0
  3212b0:	4651      	mov	r1, sl
  3212b2:	1c23      	adds	r3, r4, #0
  3212b4:	9600      	str	r6, [sp, #0]
  3212b6:	f7ff ff09 	bl	3210cc <_ZN7EnvZone3MixEPS_fRN6glitch5video6SColorES4_S4_>
  3212ba:	4b24      	ldr	r3, [pc, #144]	(32134c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x23c>)
  3212bc:	58fb      	ldr	r3, [r7, r3]
  3212be:	781b      	ldrb	r3, [r3, #0]
  3212c0:	2b00      	cmp	r3, #0
  3212c2:	d02f      	beq.n	321324 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x214>
  3212c4:	4b22      	ldr	r3, [pc, #136]	(321350 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x240>)
  3212c6:	4a23      	ldr	r2, [pc, #140]	(321354 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x244>)
  3212c8:	58fb      	ldr	r3, [r7, r3]
  3212ca:	58ba      	ldr	r2, [r7, r2]
  3212cc:	681b      	ldr	r3, [r3, #0]
  3212ce:	6812      	ldr	r2, [r2, #0]
  3212d0:	9307      	str	r3, [sp, #28]
  3212d2:	4b21      	ldr	r3, [pc, #132]	(321358 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x248>)
  3212d4:	9205      	str	r2, [sp, #20]
  3212d6:	58fb      	ldr	r3, [r7, r3]
  3212d8:	1c32      	adds	r2, r6, #0
  3212da:	1c21      	adds	r1, r4, #0
  3212dc:	681b      	ldr	r3, [r3, #0]
  3212de:	9306      	str	r3, [sp, #24]
  3212e0:	4b1e      	ldr	r3, [pc, #120]	(32135c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x24c>)
  3212e2:	58fb      	ldr	r3, [r7, r3]
  3212e4:	6818      	ldr	r0, [r3, #0]
  3212e6:	4643      	mov	r3, r8
  3212e8:	f794 fa38 	bl	2b575c <_ZN11CHudManager11retroEffectERKN6glitch5video6SColorES4_S4_>
  3212ec:	b008      	add	sp, #32
  3212ee:	bc1c      	pop	{r2, r3, r4}
  3212f0:	4690      	mov	r8, r2
  3212f2:	4699      	mov	r9, r3
  3212f4:	46a2      	mov	sl, r4
  3212f6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3212f8:	2301      	movs	r3, #1
  3212fa:	60e3      	str	r3, [r4, #12]
  3212fc:	e793      	b.n	321226 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x116>
  3212fe:	6d2a      	ldr	r2, [r5, #80]
  321300:	6d33      	ldr	r3, [r6, #80]
  321302:	429a      	cmp	r2, r3
  321304:	d19a      	bne.n	32123c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x12c>
  321306:	6deb      	ldr	r3, [r5, #92]
  321308:	65f3      	str	r3, [r6, #92]
  32130a:	6822      	ldr	r2, [r4, #0]
  32130c:	6863      	ldr	r3, [r4, #4]
  32130e:	6d92      	ldr	r2, [r2, #88]
  321310:	659a      	str	r2, [r3, #88]
  321312:	6822      	ldr	r2, [r4, #0]
  321314:	2301      	movs	r3, #1
  321316:	425b      	negs	r3, r3
  321318:	65d3      	str	r3, [r2, #92]
  32131a:	6593      	str	r3, [r2, #88]
  32131c:	e792      	b.n	321244 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x134>
  32131e:	2201      	movs	r2, #1
  321320:	4690      	mov	r8, r2
  321322:	e767      	b.n	3211f4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xe4>
  321324:	4b0c      	ldr	r3, [pc, #48]	(321358 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x248>)
  321326:	e7d6      	b.n	3212d6 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x1c6>
  321328:	ab05      	add	r3, sp, #20
  32132a:	ac07      	add	r4, sp, #28
  32132c:	ae06      	add	r6, sp, #24
  32132e:	4698      	mov	r8, r3
  321330:	e7c3      	b.n	3212ba <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x1aa>
  321332:	46c0      	nop			(mov r8, r8)
  321334:	00352a02 	.word	0x00352a02
  321338:	000005c4 	.word	0x000005c4
  32133c:	000023e0 	.word	0x000023e0
  321340:	00002b74 	.word	0x00002b74
  321344:	00000da0 	.word	0x00000da0
  321348:	43fa0000 	.word	0x43fa0000
  32134c:	00002820 	.word	0x00002820
  321350:	0000355c 	.word	0x0000355c
  321354:	00002ae0 	.word	0x00002ae0
  321358:	00001e04 	.word	0x00001e04
  32135c:	000034a4 	.word	0x000034a4
