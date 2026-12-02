/* _ZN9GSLoading4ctorEPK12StateMachine
 * GSLoading::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52670
 * Address: 0x0029b1c1  Size: 0x1dc
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52670
 * Status: analysis listing
 */

0029b1c0 <_ZN9GSLoading4ctorEPK12StateMachine>:
  29b1c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  29b1c2:	4657      	mov	r7, sl
  29b1c4:	464e      	mov	r6, r9
  29b1c6:	4645      	mov	r5, r8
  29b1c8:	b4e0      	push	{r5, r6, r7}
  29b1ca:	4c63      	ldr	r4, [pc, #396]	(29b358 <_ZN9GSLoading4ctorEPK12StateMachine+0x198>)
  29b1cc:	4b63      	ldr	r3, [pc, #396]	(29b35c <_ZN9GSLoading4ctorEPK12StateMachine+0x19c>)
  29b1ce:	2201      	movs	r2, #1
  29b1d0:	447c      	add	r4, pc
  29b1d2:	58e3      	ldr	r3, [r4, r3]
  29b1d4:	b082      	sub	sp, #8
  29b1d6:	1c06      	adds	r6, r0, #0
  29b1d8:	701a      	strb	r2, [r3, #0]
  29b1da:	4b61      	ldr	r3, [pc, #388]	(29b360 <_ZN9GSLoading4ctorEPK12StateMachine+0x1a0>)
  29b1dc:	58e3      	ldr	r3, [r4, r3]
  29b1de:	6818      	ldr	r0, [r3, #0]
  29b1e0:	f0cc f82c 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29b1e4:	f0ba fe7a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b1e8:	f0b9 fdce 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29b1ec:	f7e7 f90c 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b1f0:	f7e7 f90a 	bl	282408 <_ZN11Application11GetInstanceEv>
  29b1f4:	4b5b      	ldr	r3, [pc, #364]	(29b364 <_ZN9GSLoading4ctorEPK12StateMachine+0x1a4>)
  29b1f6:	58c3      	ldr	r3, [r0, r3]
  29b1f8:	691a      	ldr	r2, [r3, #16]
  29b1fa:	23cc      	movs	r3, #204
  29b1fc:	58d3      	ldr	r3, [r2, r3]
  29b1fe:	4a5a      	ldr	r2, [pc, #360]	(29b368 <_ZN9GSLoading4ctorEPK12StateMachine+0x1a8>)
  29b200:	3b04      	subs	r3, #4
  29b202:	681b      	ldr	r3, [r3, #0]
  29b204:	58a5      	ldr	r5, [r4, r2]
  29b206:	4690      	mov	r8, r2
  29b208:	69d9      	ldr	r1, [r3, #28]
  29b20a:	695b      	ldr	r3, [r3, #20]
  29b20c:	468a      	mov	sl, r1
  29b20e:	4699      	mov	r9, r3
  29b210:	682b      	ldr	r3, [r5, #0]
  29b212:	2b00      	cmp	r3, #0
  29b214:	d05e      	beq.n	29b2d4 <_ZN9GSLoading4ctorEPK12StateMachine+0x114>
  29b216:	4b55      	ldr	r3, [pc, #340]	(29b36c <_ZN9GSLoading4ctorEPK12StateMachine+0x1ac>)
  29b218:	58e5      	ldr	r5, [r4, r3]
  29b21a:	682f      	ldr	r7, [r5, #0]
  29b21c:	2f00      	cmp	r7, #0
  29b21e:	d03d      	beq.n	29b29c <_ZN9GSLoading4ctorEPK12StateMachine+0xdc>
  29b220:	4641      	mov	r1, r8
  29b222:	5862      	ldr	r2, [r4, r1]
  29b224:	2500      	movs	r5, #0
  29b226:	2321      	movs	r3, #33
  29b228:	54fd      	strb	r5, [r7, r3]
  29b22a:	6812      	ldr	r2, [r2, #0]
  29b22c:	54d5      	strb	r5, [r2, r3]
  29b22e:	60b5      	str	r5, [r6, #8]
  29b230:	60f5      	str	r5, [r6, #12]
  29b232:	f0ba fe53 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b236:	22c0      	movs	r2, #192
  29b238:	01d2      	lsls	r2, r2, #7
  29b23a:	2107      	movs	r1, #7
  29b23c:	2300      	movs	r3, #0
  29b23e:	f0ba f819 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29b242:	4b4b      	ldr	r3, [pc, #300]	(29b370 <_ZN9GSLoading4ctorEPK12StateMachine+0x1b0>)
  29b244:	4668      	mov	r0, sp
  29b246:	4e4b      	ldr	r6, [pc, #300]	(29b374 <_ZN9GSLoading4ctorEPK12StateMachine+0x1b4>)
  29b248:	58e3      	ldr	r3, [r4, r3]
  29b24a:	19a6      	adds	r6, r4, r6
  29b24c:	701d      	strb	r5, [r3, #0]
  29b24e:	f030 fdfb 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  29b252:	f02f ffd3 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  29b256:	1c01      	adds	r1, r0, #0
  29b258:	4668      	mov	r0, sp
  29b25a:	f030 ff9d 	bl	2cc198 <_ZN8SaveGame12LoadAndApplyEPKc>
  29b25e:	f0ba fe3d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b262:	f0b9 fb85 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b266:	1c31      	adds	r1, r6, #0
  29b268:	2200      	movs	r2, #0
  29b26a:	f116 fb63 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b26e:	f0ba fe35 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b272:	f0b9 fb7d 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b276:	1c31      	adds	r1, r6, #0
  29b278:	2200      	movs	r2, #0
  29b27a:	f116 fb5b 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b27e:	4a3e      	ldr	r2, [pc, #248]	(29b378 <_ZN9GSLoading4ctorEPK12StateMachine+0x1b8>)
  29b280:	4b3e      	ldr	r3, [pc, #248]	(29b37c <_ZN9GSLoading4ctorEPK12StateMachine+0x1bc>)
  29b282:	4668      	mov	r0, sp
  29b284:	58a2      	ldr	r2, [r4, r2]
  29b286:	58e3      	ldr	r3, [r4, r3]
  29b288:	6812      	ldr	r2, [r2, #0]
  29b28a:	601a      	str	r2, [r3, #0]
  29b28c:	f030 fdb2 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  29b290:	b002      	add	sp, #8
  29b292:	bc1c      	pop	{r2, r3, r4}
  29b294:	4690      	mov	r8, r2
  29b296:	4699      	mov	r9, r3
  29b298:	46a2      	mov	sl, r4
  29b29a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29b29c:	4653      	mov	r3, sl
  29b29e:	4649      	mov	r1, r9
  29b2a0:	1a5a      	subs	r2, r3, r1
  29b2a2:	23f0      	movs	r3, #240
  29b2a4:	009b      	lsls	r3, r3, #2
  29b2a6:	429a      	cmp	r2, r3
  29b2a8:	d022      	beq.n	29b2f0 <_ZN9GSLoading4ctorEPK12StateMachine+0x130>
  29b2aa:	23c8      	movs	r3, #200
  29b2ac:	009b      	lsls	r3, r3, #2
  29b2ae:	429a      	cmp	r2, r3
  29b2b0:	d03f      	beq.n	29b332 <_ZN9GSLoading4ctorEPK12StateMachine+0x172>
  29b2b2:	4b33      	ldr	r3, [pc, #204]	(29b380 <_ZN9GSLoading4ctorEPK12StateMachine+0x1c0>)
  29b2b4:	429a      	cmp	r2, r3
  29b2b6:	d02e      	beq.n	29b316 <_ZN9GSLoading4ctorEPK12StateMachine+0x156>
  29b2b8:	4932      	ldr	r1, [pc, #200]	(29b384 <_ZN9GSLoading4ctorEPK12StateMachine+0x1c4>)
  29b2ba:	2265      	movs	r2, #101
  29b2bc:	2301      	movs	r3, #1
  29b2be:	1861      	adds	r1, r4, r1
  29b2c0:	2034      	movs	r0, #52
  29b2c2:	f7e6 f92d 	bl	281520 <_Z11CustomAllocjPKcii>
  29b2c6:	4930      	ldr	r1, [pc, #192]	(29b388 <_ZN9GSLoading4ctorEPK12StateMachine+0x1c8>)
  29b2c8:	1c07      	adds	r7, r0, #0
  29b2ca:	1861      	adds	r1, r4, r1
  29b2cc:	f0c9 fc2c 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29b2d0:	602f      	str	r7, [r5, #0]
  29b2d2:	e7a5      	b.n	29b220 <_ZN9GSLoading4ctorEPK12StateMachine+0x60>
  29b2d4:	492b      	ldr	r1, [pc, #172]	(29b384 <_ZN9GSLoading4ctorEPK12StateMachine+0x1c4>)
  29b2d6:	2250      	movs	r2, #80
  29b2d8:	2301      	movs	r3, #1
  29b2da:	1861      	adds	r1, r4, r1
  29b2dc:	2034      	movs	r0, #52
  29b2de:	f7e6 f91f 	bl	281520 <_Z11CustomAllocjPKcii>
  29b2e2:	492a      	ldr	r1, [pc, #168]	(29b38c <_ZN9GSLoading4ctorEPK12StateMachine+0x1cc>)
  29b2e4:	1c07      	adds	r7, r0, #0
  29b2e6:	1861      	adds	r1, r4, r1
  29b2e8:	f0c9 fc1e 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29b2ec:	602f      	str	r7, [r5, #0]
  29b2ee:	e792      	b.n	29b216 <_ZN9GSLoading4ctorEPK12StateMachine+0x56>
  29b2f0:	4924      	ldr	r1, [pc, #144]	(29b384 <_ZN9GSLoading4ctorEPK12StateMachine+0x1c4>)
  29b2f2:	2255      	movs	r2, #85
  29b2f4:	2301      	movs	r3, #1
  29b2f6:	1861      	adds	r1, r4, r1
  29b2f8:	2034      	movs	r0, #52
  29b2fa:	f7e6 f911 	bl	281520 <_Z11CustomAllocjPKcii>
  29b2fe:	4924      	ldr	r1, [pc, #144]	(29b390 <_ZN9GSLoading4ctorEPK12StateMachine+0x1d0>)
  29b300:	1c07      	adds	r7, r0, #0
  29b302:	1861      	adds	r1, r4, r1
  29b304:	f0c9 fc10 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29b308:	4b22      	ldr	r3, [pc, #136]	(29b394 <_ZN9GSLoading4ctorEPK12StateMachine+0x1d4>)
  29b30a:	22fc      	movs	r2, #252
  29b30c:	0592      	lsls	r2, r2, #22
  29b30e:	58e3      	ldr	r3, [r4, r3]
  29b310:	602f      	str	r7, [r5, #0]
  29b312:	601a      	str	r2, [r3, #0]
  29b314:	e784      	b.n	29b220 <_ZN9GSLoading4ctorEPK12StateMachine+0x60>
  29b316:	491b      	ldr	r1, [pc, #108]	(29b384 <_ZN9GSLoading4ctorEPK12StateMachine+0x1c4>)
  29b318:	225f      	movs	r2, #95
  29b31a:	2301      	movs	r3, #1
  29b31c:	1861      	adds	r1, r4, r1
  29b31e:	2034      	movs	r0, #52
  29b320:	f7e6 f8fe 	bl	281520 <_Z11CustomAllocjPKcii>
  29b324:	491c      	ldr	r1, [pc, #112]	(29b398 <_ZN9GSLoading4ctorEPK12StateMachine+0x1d8>)
  29b326:	1c07      	adds	r7, r0, #0
  29b328:	1861      	adds	r1, r4, r1
  29b32a:	f0c9 fbfd 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29b32e:	602f      	str	r7, [r5, #0]
  29b330:	e776      	b.n	29b220 <_ZN9GSLoading4ctorEPK12StateMachine+0x60>
  29b332:	4914      	ldr	r1, [pc, #80]	(29b384 <_ZN9GSLoading4ctorEPK12StateMachine+0x1c4>)
  29b334:	225a      	movs	r2, #90
  29b336:	2301      	movs	r3, #1
  29b338:	1861      	adds	r1, r4, r1
  29b33a:	2034      	movs	r0, #52
  29b33c:	f7e6 f8f0 	bl	281520 <_Z11CustomAllocjPKcii>
  29b340:	4911      	ldr	r1, [pc, #68]	(29b388 <_ZN9GSLoading4ctorEPK12StateMachine+0x1c8>)
  29b342:	1c07      	adds	r7, r0, #0
  29b344:	1861      	adds	r1, r4, r1
  29b346:	f0c9 fbef 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29b34a:	4b12      	ldr	r3, [pc, #72]	(29b394 <_ZN9GSLoading4ctorEPK12StateMachine+0x1d4>)
  29b34c:	22fe      	movs	r2, #254
  29b34e:	0592      	lsls	r2, r2, #22
  29b350:	58e3      	ldr	r3, [r4, r3]
  29b352:	602f      	str	r7, [r5, #0]
  29b354:	601a      	str	r2, [r3, #0]
  29b356:	e763      	b.n	29b220 <_ZN9GSLoading4ctorEPK12StateMachine+0x60>
  29b358:	003d89b4 	.word	0x003d89b4
  29b35c:	000025e0 	.word	0x000025e0
  29b360:	00000554 	.word	0x00000554
  29b364:	000179bc 	.word	0x000179bc
  29b368:	00000f60 	.word	0x00000f60
  29b36c:	000019ac 	.word	0x000019ac
  29b370:	00002068 	.word	0x00002068
  29b374:	fff451e8 	.word	0xfff451e8
  29b378:	0000155c 	.word	0x0000155c
  29b37c:	00001f14 	.word	0x00001f14
  29b380:	00000356 	.word	0x00000356
  29b384:	fff4521c 	.word	0xfff4521c
  29b388:	fff45188 	.word	0xfff45188
  29b38c:	fff451b0 	.word	0xfff451b0
  29b390:	fff4525c 	.word	0xfff4525c
  29b394:	0000174c 	.word	0x0000174c
  29b398:	fff4519c 	.word	0xfff4519c
