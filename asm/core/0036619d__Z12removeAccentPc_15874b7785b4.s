/* _Z12removeAccentPc
 * removeAccent(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59827
 * Address: 0x0036619d  Size: 0x23a
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:removeAccent; source-marker subsystem differs:persistence
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59827
 * Status: analysis listing
 */

0036619c <_Z12removeAccentPc>:
  36619c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36619e:	465f      	mov	r7, fp
  3661a0:	4656      	mov	r6, sl
  3661a2:	464d      	mov	r5, r9
  3661a4:	4644      	mov	r4, r8
  3661a6:	b4f0      	push	{r4, r5, r6, r7}
  3661a8:	7803      	ldrb	r3, [r0, #0]
  3661aa:	1c07      	adds	r7, r0, #0
  3661ac:	2b00      	cmp	r3, #0
  3661ae:	d01d      	beq.n	3661ec <_Z12removeAccentPc+0x50>
  3661b0:	2201      	movs	r2, #1
  3661b2:	5682      	ldrsb	r2, [r0, r2]
  3661b4:	1c44      	adds	r4, r0, #1
  3661b6:	2a00      	cmp	r2, #0
  3661b8:	d018      	beq.n	3661ec <_Z12removeAccentPc+0x50>
  3661ba:	2200      	movs	r2, #0
  3661bc:	4690      	mov	r8, r2
  3661be:	2241      	movs	r2, #65
  3661c0:	4693      	mov	fp, r2
  3661c2:	2245      	movs	r2, #69
  3661c4:	1c06      	adds	r6, r0, #0
  3661c6:	2500      	movs	r5, #0
  3661c8:	4691      	mov	r9, r2
  3661ca:	e003      	b.n	3661d4 <_Z12removeAccentPc+0x38>
  3661cc:	7862      	ldrb	r2, [r4, #1]
  3661ce:	3401      	adds	r4, #1
  3661d0:	2a00      	cmp	r2, #0
  3661d2:	d00b      	beq.n	3661ec <_Z12removeAccentPc+0x50>
  3661d4:	2bc3      	cmp	r3, #195
  3661d6:	d010      	beq.n	3661fa <_Z12removeAccentPc+0x5e>
  3661d8:	2300      	movs	r3, #0
  3661da:	56f3      	ldrsb	r3, [r6, r3]
  3661dc:	333d      	adds	r3, #61
  3661de:	d01e      	beq.n	36621e <_Z12removeAccentPc+0x82>
  3661e0:	7823      	ldrb	r3, [r4, #0]
  3661e2:	3501      	adds	r5, #1
  3661e4:	46a8      	mov	r8, r5
  3661e6:	1c26      	adds	r6, r4, #0
  3661e8:	2b00      	cmp	r3, #0
  3661ea:	d1ef      	bne.n	3661cc <_Z12removeAccentPc+0x30>
  3661ec:	1c38      	adds	r0, r7, #0
  3661ee:	bc3c      	pop	{r2, r3, r4, r5}
  3661f0:	4690      	mov	r8, r2
  3661f2:	4699      	mov	r9, r3
  3661f4:	46a2      	mov	sl, r4
  3661f6:	46ab      	mov	fp, r5
  3661f8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3661fa:	4640      	mov	r0, r8
  3661fc:	3001      	adds	r0, #1
  3661fe:	1838      	adds	r0, r7, r0
  366200:	2300      	movs	r3, #0
  366202:	56c3      	ldrsb	r3, [r0, r3]
  366204:	337e      	adds	r3, #126
  366206:	d1e7      	bne.n	3661d8 <_Z12removeAccentPc+0x3c>
  366208:	4641      	mov	r1, r8
  36620a:	465b      	mov	r3, fp
  36620c:	3102      	adds	r1, #2
  36620e:	7033      	strb	r3, [r6, #0]
  366210:	1879      	adds	r1, r7, r1
  366212:	f718 ebf6 	blx	27ea00 <_stack+0x1fea00>
  366216:	2300      	movs	r3, #0
  366218:	56f3      	ldrsb	r3, [r6, r3]
  36621a:	333d      	adds	r3, #61
  36621c:	d1e0      	bne.n	3661e0 <_Z12removeAccentPc+0x44>
  36621e:	4643      	mov	r3, r8
  366220:	3301      	adds	r3, #1
  366222:	19db      	adds	r3, r3, r7
  366224:	781a      	ldrb	r2, [r3, #0]
  366226:	469a      	mov	sl, r3
  366228:	0613      	lsls	r3, r2, #24
  36622a:	2a80      	cmp	r2, #128
  36622c:	d100      	bne.n	366230 <_Z12removeAccentPc+0x94>
  36622e:	e0c1      	b.n	3663b4 <_Z12removeAccentPc+0x218>
  366230:	161a      	asrs	r2, r3, #24
  366232:	3277      	adds	r2, #119
  366234:	d100      	bne.n	366238 <_Z12removeAccentPc+0x9c>
  366236:	e0ac      	b.n	366392 <_Z12removeAccentPc+0x1f6>
  366238:	161a      	asrs	r2, r3, #24
  36623a:	3278      	adds	r2, #120
  36623c:	d100      	bne.n	366240 <_Z12removeAccentPc+0xa4>
  36623e:	e097      	b.n	366370 <_Z12removeAccentPc+0x1d4>
  366240:	161a      	asrs	r2, r3, #24
  366242:	3275      	adds	r2, #117
  366244:	d100      	bne.n	366248 <_Z12removeAccentPc+0xac>
  366246:	e082      	b.n	36634e <_Z12removeAccentPc+0x1b2>
  366248:	161a      	asrs	r2, r3, #24
  36624a:	3276      	adds	r2, #118
  36624c:	d06e      	beq.n	36632c <_Z12removeAccentPc+0x190>
  36624e:	161a      	asrs	r2, r3, #24
  366250:	3272      	adds	r2, #114
  366252:	d05a      	beq.n	36630a <_Z12removeAccentPc+0x16e>
  366254:	161a      	asrs	r2, r3, #24
  366256:	3271      	adds	r2, #113
  366258:	d046      	beq.n	3662e8 <_Z12removeAccentPc+0x14c>
  36625a:	161a      	asrs	r2, r3, #24
  36625c:	326c      	adds	r2, #108
  36625e:	d032      	beq.n	3662c6 <_Z12removeAccentPc+0x12a>
  366260:	161a      	asrs	r2, r3, #24
  366262:	3267      	adds	r2, #103
  366264:	d01e      	beq.n	3662a4 <_Z12removeAccentPc+0x108>
  366266:	161a      	asrs	r2, r3, #24
  366268:	3265      	adds	r2, #101
  36626a:	d00b      	beq.n	366284 <_Z12removeAccentPc+0xe8>
  36626c:	161b      	asrs	r3, r3, #24
  36626e:	3379      	adds	r3, #121
  366270:	d1b6      	bne.n	3661e0 <_Z12removeAccentPc+0x44>
  366272:	4641      	mov	r1, r8
  366274:	2243      	movs	r2, #67
  366276:	3102      	adds	r1, #2
  366278:	7032      	strb	r2, [r6, #0]
  36627a:	1879      	adds	r1, r7, r1
  36627c:	4650      	mov	r0, sl
  36627e:	f718 ebc0 	blx	27ea00 <_stack+0x1fea00>
  366282:	e7ad      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  366284:	4641      	mov	r1, r8
  366286:	2255      	movs	r2, #85
  366288:	3102      	adds	r1, #2
  36628a:	7032      	strb	r2, [r6, #0]
  36628c:	1879      	adds	r1, r7, r1
  36628e:	4650      	mov	r0, sl
  366290:	f718 ebb6 	blx	27ea00 <_stack+0x1fea00>
  366294:	2300      	movs	r3, #0
  366296:	56f3      	ldrsb	r3, [r6, r3]
  366298:	333d      	adds	r3, #61
  36629a:	d1a1      	bne.n	3661e0 <_Z12removeAccentPc+0x44>
  36629c:	4653      	mov	r3, sl
  36629e:	781a      	ldrb	r2, [r3, #0]
  3662a0:	0613      	lsls	r3, r2, #24
  3662a2:	e7e3      	b.n	36626c <_Z12removeAccentPc+0xd0>
  3662a4:	4641      	mov	r1, r8
  3662a6:	2255      	movs	r2, #85
  3662a8:	3102      	adds	r1, #2
  3662aa:	7032      	strb	r2, [r6, #0]
  3662ac:	1879      	adds	r1, r7, r1
  3662ae:	4650      	mov	r0, sl
  3662b0:	f718 eba6 	blx	27ea00 <_stack+0x1fea00>
  3662b4:	2300      	movs	r3, #0
  3662b6:	56f3      	ldrsb	r3, [r6, r3]
  3662b8:	333d      	adds	r3, #61
  3662ba:	d000      	beq.n	3662be <_Z12removeAccentPc+0x122>
  3662bc:	e790      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  3662be:	4653      	mov	r3, sl
  3662c0:	781a      	ldrb	r2, [r3, #0]
  3662c2:	0613      	lsls	r3, r2, #24
  3662c4:	e7cf      	b.n	366266 <_Z12removeAccentPc+0xca>
  3662c6:	4641      	mov	r1, r8
  3662c8:	224f      	movs	r2, #79
  3662ca:	3102      	adds	r1, #2
  3662cc:	7032      	strb	r2, [r6, #0]
  3662ce:	1879      	adds	r1, r7, r1
  3662d0:	4650      	mov	r0, sl
  3662d2:	f718 eb96 	blx	27ea00 <_stack+0x1fea00>
  3662d6:	2300      	movs	r3, #0
  3662d8:	56f3      	ldrsb	r3, [r6, r3]
  3662da:	333d      	adds	r3, #61
  3662dc:	d000      	beq.n	3662e0 <_Z12removeAccentPc+0x144>
  3662de:	e77f      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  3662e0:	4653      	mov	r3, sl
  3662e2:	781a      	ldrb	r2, [r3, #0]
  3662e4:	0613      	lsls	r3, r2, #24
  3662e6:	e7bb      	b.n	366260 <_Z12removeAccentPc+0xc4>
  3662e8:	4641      	mov	r1, r8
  3662ea:	2249      	movs	r2, #73
  3662ec:	3102      	adds	r1, #2
  3662ee:	7032      	strb	r2, [r6, #0]
  3662f0:	1879      	adds	r1, r7, r1
  3662f2:	4650      	mov	r0, sl
  3662f4:	f718 eb84 	blx	27ea00 <_stack+0x1fea00>
  3662f8:	2300      	movs	r3, #0
  3662fa:	56f3      	ldrsb	r3, [r6, r3]
  3662fc:	333d      	adds	r3, #61
  3662fe:	d000      	beq.n	366302 <_Z12removeAccentPc+0x166>
  366300:	e76e      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  366302:	4653      	mov	r3, sl
  366304:	781a      	ldrb	r2, [r3, #0]
  366306:	0613      	lsls	r3, r2, #24
  366308:	e7a7      	b.n	36625a <_Z12removeAccentPc+0xbe>
  36630a:	4641      	mov	r1, r8
  36630c:	2249      	movs	r2, #73
  36630e:	3102      	adds	r1, #2
  366310:	7032      	strb	r2, [r6, #0]
  366312:	1879      	adds	r1, r7, r1
  366314:	4650      	mov	r0, sl
  366316:	f718 eb74 	blx	27ea00 <_stack+0x1fea00>
  36631a:	2300      	movs	r3, #0
  36631c:	56f3      	ldrsb	r3, [r6, r3]
  36631e:	333d      	adds	r3, #61
  366320:	d000      	beq.n	366324 <_Z12removeAccentPc+0x188>
  366322:	e75d      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  366324:	4653      	mov	r3, sl
  366326:	781a      	ldrb	r2, [r3, #0]
  366328:	0613      	lsls	r3, r2, #24
  36632a:	e793      	b.n	366254 <_Z12removeAccentPc+0xb8>
  36632c:	4641      	mov	r1, r8
  36632e:	464a      	mov	r2, r9
  366330:	3102      	adds	r1, #2
  366332:	7032      	strb	r2, [r6, #0]
  366334:	1879      	adds	r1, r7, r1
  366336:	4650      	mov	r0, sl
  366338:	f718 eb62 	blx	27ea00 <_stack+0x1fea00>
  36633c:	2300      	movs	r3, #0
  36633e:	56f3      	ldrsb	r3, [r6, r3]
  366340:	333d      	adds	r3, #61
  366342:	d000      	beq.n	366346 <_Z12removeAccentPc+0x1aa>
  366344:	e74c      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  366346:	4653      	mov	r3, sl
  366348:	781a      	ldrb	r2, [r3, #0]
  36634a:	0613      	lsls	r3, r2, #24
  36634c:	e77f      	b.n	36624e <_Z12removeAccentPc+0xb2>
  36634e:	4641      	mov	r1, r8
  366350:	464a      	mov	r2, r9
  366352:	3102      	adds	r1, #2
  366354:	7032      	strb	r2, [r6, #0]
  366356:	1879      	adds	r1, r7, r1
  366358:	4650      	mov	r0, sl
  36635a:	f718 eb52 	blx	27ea00 <_stack+0x1fea00>
  36635e:	2300      	movs	r3, #0
  366360:	56f3      	ldrsb	r3, [r6, r3]
  366362:	333d      	adds	r3, #61
  366364:	d000      	beq.n	366368 <_Z12removeAccentPc+0x1cc>
  366366:	e73b      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  366368:	4653      	mov	r3, sl
  36636a:	781a      	ldrb	r2, [r3, #0]
  36636c:	0613      	lsls	r3, r2, #24
  36636e:	e76b      	b.n	366248 <_Z12removeAccentPc+0xac>
  366370:	4641      	mov	r1, r8
  366372:	464a      	mov	r2, r9
  366374:	3102      	adds	r1, #2
  366376:	7032      	strb	r2, [r6, #0]
  366378:	1879      	adds	r1, r7, r1
  36637a:	4650      	mov	r0, sl
  36637c:	f718 eb40 	blx	27ea00 <_stack+0x1fea00>
  366380:	2300      	movs	r3, #0
  366382:	56f3      	ldrsb	r3, [r6, r3]
  366384:	333d      	adds	r3, #61
  366386:	d000      	beq.n	36638a <_Z12removeAccentPc+0x1ee>
  366388:	e72a      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  36638a:	4653      	mov	r3, sl
  36638c:	781a      	ldrb	r2, [r3, #0]
  36638e:	0613      	lsls	r3, r2, #24
  366390:	e756      	b.n	366240 <_Z12removeAccentPc+0xa4>
  366392:	4641      	mov	r1, r8
  366394:	464a      	mov	r2, r9
  366396:	3102      	adds	r1, #2
  366398:	7032      	strb	r2, [r6, #0]
  36639a:	1879      	adds	r1, r7, r1
  36639c:	4650      	mov	r0, sl
  36639e:	f718 eb30 	blx	27ea00 <_stack+0x1fea00>
  3663a2:	2300      	movs	r3, #0
  3663a4:	56f3      	ldrsb	r3, [r6, r3]
  3663a6:	333d      	adds	r3, #61
  3663a8:	d000      	beq.n	3663ac <_Z12removeAccentPc+0x210>
  3663aa:	e719      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  3663ac:	4653      	mov	r3, sl
  3663ae:	781a      	ldrb	r2, [r3, #0]
  3663b0:	0613      	lsls	r3, r2, #24
  3663b2:	e741      	b.n	366238 <_Z12removeAccentPc+0x9c>
  3663b4:	4641      	mov	r1, r8
  3663b6:	465a      	mov	r2, fp
  3663b8:	3102      	adds	r1, #2
  3663ba:	7032      	strb	r2, [r6, #0]
  3663bc:	1879      	adds	r1, r7, r1
  3663be:	4650      	mov	r0, sl
  3663c0:	f718 eb1e 	blx	27ea00 <_stack+0x1fea00>
  3663c4:	2300      	movs	r3, #0
  3663c6:	56f3      	ldrsb	r3, [r6, r3]
  3663c8:	333d      	adds	r3, #61
  3663ca:	d000      	beq.n	3663ce <_Z12removeAccentPc+0x232>
  3663cc:	e708      	b.n	3661e0 <_Z12removeAccentPc+0x44>
  3663ce:	4653      	mov	r3, sl
  3663d0:	781a      	ldrb	r2, [r3, #0]
  3663d2:	0613      	lsls	r3, r2, #24
  3663d4:	e72c      	b.n	366230 <_Z12removeAccentPc+0x94>
