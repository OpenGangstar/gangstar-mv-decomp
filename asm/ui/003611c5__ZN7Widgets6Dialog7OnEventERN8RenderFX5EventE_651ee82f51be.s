/* _ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE
 * Widgets::Dialog::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53653
 * Address: 0x003611c5  Size: 0x250
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53653
 * Status: analysis listing
 */

003611c4 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE>:
  3611c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3611c6:	4647      	mov	r7, r8
  3611c8:	b480      	push	{r7}
  3611ca:	4c7c      	ldr	r4, [pc, #496]	(3613bc <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x1f8>)
  3611cc:	4f7c      	ldr	r7, [pc, #496]	(3613c0 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x1fc>)
  3611ce:	b0a2      	sub	sp, #136
  3611d0:	447c      	add	r4, pc
  3611d2:	59e3      	ldr	r3, [r4, r7]
  3611d4:	1c0d      	adds	r5, r1, #0
  3611d6:	1c06      	adds	r6, r0, #0
  3611d8:	681b      	ldr	r3, [r3, #0]
  3611da:	9321      	str	r3, [sp, #132]
  3611dc:	f7fc ff24 	bl	35e028 <_ZN10MenuWidget7OnEventERN8RenderFX5EventE>
  3611e0:	68ab      	ldr	r3, [r5, #8]
  3611e2:	2b06      	cmp	r3, #6
  3611e4:	d009      	beq.n	3611fa <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x36>
  3611e6:	59e3      	ldr	r3, [r4, r7]
  3611e8:	9a21      	ldr	r2, [sp, #132]
  3611ea:	681b      	ldr	r3, [r3, #0]
  3611ec:	429a      	cmp	r2, r3
  3611ee:	d000      	beq.n	3611f2 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x2e>
  3611f0:	e087      	b.n	361302 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x13e>
  3611f2:	b022      	add	sp, #136
  3611f4:	bc04      	pop	{r2}
  3611f6:	4690      	mov	r8, r2
  3611f8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3611fa:	6873      	ldr	r3, [r6, #4]
  3611fc:	2244      	movs	r2, #68
  3611fe:	5699      	ldrsb	r1, [r3, r2]
  361200:	1c1a      	adds	r2, r3, #0
  361202:	3245      	adds	r2, #69
  361204:	3101      	adds	r1, #1
  361206:	d02a      	beq.n	36125e <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x9a>
  361208:	ab01      	add	r3, sp, #4
  36120a:	4698      	mov	r8, r3
  36120c:	496d      	ldr	r1, [pc, #436]	(3613c4 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x200>)
  36120e:	4b6e      	ldr	r3, [pc, #440]	(3613c8 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x204>)
  361210:	4640      	mov	r0, r8
  361212:	1861      	adds	r1, r4, r1
  361214:	18e3      	adds	r3, r4, r3
  361216:	f71d ee64 	blx	27eee0 <_stack+0x1feee0>
  36121a:	1c28      	adds	r0, r5, #0
  36121c:	f7fa fed0 	bl	35bfc0 <_ZN8RenderFX5Event16GetCharacterPathEv>
  361220:	4641      	mov	r1, r8
  361222:	f71d eef4 	blx	27f00c <_stack+0x1ff00c>
  361226:	4680      	mov	r8, r0
  361228:	1c28      	adds	r0, r5, #0
  36122a:	f7fa fec9 	bl	35bfc0 <_ZN8RenderFX5Event16GetCharacterPathEv>
  36122e:	4580      	cmp	r8, r0
  361230:	d1d9      	bne.n	3611e6 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x22>
  361232:	686b      	ldr	r3, [r5, #4]
  361234:	4965      	ldr	r1, [pc, #404]	(3613cc <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x208>)
  361236:	1c18      	adds	r0, r3, #0
  361238:	1861      	adds	r1, r4, r1
  36123a:	4698      	mov	r8, r3
  36123c:	f71d eb0e 	blx	27e85c <_stack+0x1fe85c>
  361240:	2800      	cmp	r0, #0
  361242:	d10e      	bne.n	361262 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x9e>
  361244:	61b0      	str	r0, [r6, #24]
  361246:	68f0      	ldr	r0, [r6, #12]
  361248:	2800      	cmp	r0, #0
  36124a:	d004      	beq.n	361256 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x92>
  36124c:	6803      	ldr	r3, [r0, #0]
  36124e:	1c31      	adds	r1, r6, #0
  361250:	2201      	movs	r2, #1
  361252:	6bdb      	ldr	r3, [r3, #60]
  361254:	4798      	blx	r3
  361256:	2201      	movs	r2, #1
  361258:	2324      	movs	r3, #36
  36125a:	54ea      	strb	r2, [r5, r3]
  36125c:	e7c3      	b.n	3611e6 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x22>
  36125e:	6d1a      	ldr	r2, [r3, #80]
  361260:	e7d2      	b.n	361208 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x44>
  361262:	495b      	ldr	r1, [pc, #364]	(3613d0 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x20c>)
  361264:	4640      	mov	r0, r8
  361266:	1861      	adds	r1, r4, r1
  361268:	f71d eaf8 	blx	27e85c <_stack+0x1fe85c>
  36126c:	2800      	cmp	r0, #0
  36126e:	d009      	beq.n	361284 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0xc0>
  361270:	4958      	ldr	r1, [pc, #352]	(3613d4 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x210>)
  361272:	4640      	mov	r0, r8
  361274:	1861      	adds	r1, r4, r1
  361276:	f71d eaf2 	blx	27e85c <_stack+0x1fe85c>
  36127a:	2800      	cmp	r0, #0
  36127c:	d105      	bne.n	36128a <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0xc6>
  36127e:	2302      	movs	r3, #2
  361280:	61b3      	str	r3, [r6, #24]
  361282:	e7e0      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  361284:	2301      	movs	r3, #1
  361286:	61b3      	str	r3, [r6, #24]
  361288:	e7dd      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  36128a:	4953      	ldr	r1, [pc, #332]	(3613d8 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x214>)
  36128c:	4640      	mov	r0, r8
  36128e:	1861      	adds	r1, r4, r1
  361290:	f71d eae4 	blx	27e85c <_stack+0x1fe85c>
  361294:	2800      	cmp	r0, #0
  361296:	d102      	bne.n	36129e <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0xda>
  361298:	2303      	movs	r3, #3
  36129a:	61b3      	str	r3, [r6, #24]
  36129c:	e7d3      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  36129e:	494f      	ldr	r1, [pc, #316]	(3613dc <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x218>)
  3612a0:	4640      	mov	r0, r8
  3612a2:	1861      	adds	r1, r4, r1
  3612a4:	f71d eada 	blx	27e85c <_stack+0x1fe85c>
  3612a8:	2800      	cmp	r0, #0
  3612aa:	d102      	bne.n	3612b2 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0xee>
  3612ac:	2304      	movs	r3, #4
  3612ae:	61b3      	str	r3, [r6, #24]
  3612b0:	e7c9      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  3612b2:	494b      	ldr	r1, [pc, #300]	(3613e0 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x21c>)
  3612b4:	4640      	mov	r0, r8
  3612b6:	1861      	adds	r1, r4, r1
  3612b8:	f71d ead0 	blx	27e85c <_stack+0x1fe85c>
  3612bc:	2800      	cmp	r0, #0
  3612be:	d102      	bne.n	3612c6 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x102>
  3612c0:	2305      	movs	r3, #5
  3612c2:	61b3      	str	r3, [r6, #24]
  3612c4:	e7bf      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  3612c6:	4947      	ldr	r1, [pc, #284]	(3613e4 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x220>)
  3612c8:	4640      	mov	r0, r8
  3612ca:	1861      	adds	r1, r4, r1
  3612cc:	f71d eac6 	blx	27e85c <_stack+0x1fe85c>
  3612d0:	2800      	cmp	r0, #0
  3612d2:	d102      	bne.n	3612da <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x116>
  3612d4:	2306      	movs	r3, #6
  3612d6:	61b3      	str	r3, [r6, #24]
  3612d8:	e7b5      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  3612da:	4943      	ldr	r1, [pc, #268]	(3613e8 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x224>)
  3612dc:	4640      	mov	r0, r8
  3612de:	1861      	adds	r1, r4, r1
  3612e0:	f71d eabc 	blx	27e85c <_stack+0x1fe85c>
  3612e4:	2800      	cmp	r0, #0
  3612e6:	d102      	bne.n	3612ee <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x12a>
  3612e8:	2307      	movs	r3, #7
  3612ea:	61b3      	str	r3, [r6, #24]
  3612ec:	e7ab      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  3612ee:	493f      	ldr	r1, [pc, #252]	(3613ec <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x228>)
  3612f0:	4640      	mov	r0, r8
  3612f2:	1861      	adds	r1, r4, r1
  3612f4:	f71d eab2 	blx	27e85c <_stack+0x1fe85c>
  3612f8:	2800      	cmp	r0, #0
  3612fa:	d104      	bne.n	361306 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x142>
  3612fc:	2308      	movs	r3, #8
  3612fe:	61b3      	str	r3, [r6, #24]
  361300:	e7a1      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  361302:	f71d eaa6 	blx	27e850 <_stack+0x1fe850>
  361306:	493a      	ldr	r1, [pc, #232]	(3613f0 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x22c>)
  361308:	4640      	mov	r0, r8
  36130a:	1861      	adds	r1, r4, r1
  36130c:	f71d eaa6 	blx	27e85c <_stack+0x1fe85c>
  361310:	2800      	cmp	r0, #0
  361312:	d102      	bne.n	36131a <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x156>
  361314:	2309      	movs	r3, #9
  361316:	61b3      	str	r3, [r6, #24]
  361318:	e795      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  36131a:	4936      	ldr	r1, [pc, #216]	(3613f4 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x230>)
  36131c:	4640      	mov	r0, r8
  36131e:	1861      	adds	r1, r4, r1
  361320:	f71d ea9c 	blx	27e85c <_stack+0x1fe85c>
  361324:	2800      	cmp	r0, #0
  361326:	d102      	bne.n	36132e <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x16a>
  361328:	230a      	movs	r3, #10
  36132a:	61b3      	str	r3, [r6, #24]
  36132c:	e78b      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  36132e:	4932      	ldr	r1, [pc, #200]	(3613f8 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x234>)
  361330:	4640      	mov	r0, r8
  361332:	1861      	adds	r1, r4, r1
  361334:	f71d ea92 	blx	27e85c <_stack+0x1fe85c>
  361338:	2800      	cmp	r0, #0
  36133a:	d102      	bne.n	361342 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x17e>
  36133c:	230b      	movs	r3, #11
  36133e:	61b3      	str	r3, [r6, #24]
  361340:	e781      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  361342:	492e      	ldr	r1, [pc, #184]	(3613fc <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x238>)
  361344:	4640      	mov	r0, r8
  361346:	1861      	adds	r1, r4, r1
  361348:	f71d ea88 	blx	27e85c <_stack+0x1fe85c>
  36134c:	2800      	cmp	r0, #0
  36134e:	d102      	bne.n	361356 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x192>
  361350:	230c      	movs	r3, #12
  361352:	61b3      	str	r3, [r6, #24]
  361354:	e777      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  361356:	492a      	ldr	r1, [pc, #168]	(361400 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x23c>)
  361358:	4640      	mov	r0, r8
  36135a:	1861      	adds	r1, r4, r1
  36135c:	f71d ea7e 	blx	27e85c <_stack+0x1fe85c>
  361360:	2800      	cmp	r0, #0
  361362:	d102      	bne.n	36136a <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x1a6>
  361364:	230d      	movs	r3, #13
  361366:	61b3      	str	r3, [r6, #24]
  361368:	e76d      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  36136a:	4926      	ldr	r1, [pc, #152]	(361404 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x240>)
  36136c:	4640      	mov	r0, r8
  36136e:	1861      	adds	r1, r4, r1
  361370:	f71d ea74 	blx	27e85c <_stack+0x1fe85c>
  361374:	2800      	cmp	r0, #0
  361376:	d102      	bne.n	36137e <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x1ba>
  361378:	230e      	movs	r3, #14
  36137a:	61b3      	str	r3, [r6, #24]
  36137c:	e763      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  36137e:	4922      	ldr	r1, [pc, #136]	(361408 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x244>)
  361380:	4640      	mov	r0, r8
  361382:	1861      	adds	r1, r4, r1
  361384:	f71d ea6a 	blx	27e85c <_stack+0x1fe85c>
  361388:	2800      	cmp	r0, #0
  36138a:	d102      	bne.n	361392 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x1ce>
  36138c:	230f      	movs	r3, #15
  36138e:	61b3      	str	r3, [r6, #24]
  361390:	e759      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  361392:	491e      	ldr	r1, [pc, #120]	(36140c <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x248>)
  361394:	4640      	mov	r0, r8
  361396:	1861      	adds	r1, r4, r1
  361398:	f71d ea60 	blx	27e85c <_stack+0x1fe85c>
  36139c:	2800      	cmp	r0, #0
  36139e:	d102      	bne.n	3613a6 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x1e2>
  3613a0:	2310      	movs	r3, #16
  3613a2:	61b3      	str	r3, [r6, #24]
  3613a4:	e74f      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  3613a6:	491a      	ldr	r1, [pc, #104]	(361410 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x24c>)
  3613a8:	4640      	mov	r0, r8
  3613aa:	1861      	adds	r1, r4, r1
  3613ac:	f71d ea56 	blx	27e85c <_stack+0x1fe85c>
  3613b0:	2800      	cmp	r0, #0
  3613b2:	d000      	beq.n	3613b6 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x1f2>
  3613b4:	e747      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  3613b6:	2311      	movs	r3, #17
  3613b8:	61b3      	str	r3, [r6, #24]
  3613ba:	e744      	b.n	361246 <_ZN7Widgets6Dialog7OnEventERN8RenderFX5EventE+0x82>
  3613bc:	003129b4 	.word	0x003129b4
  3613c0:	00002ec8 	.word	0x00002ec8
  3613c4:	fff4f930 	.word	0xfff4f930
  3613c8:	fff50a50 	.word	0xfff50a50
  3613cc:	fff50814 	.word	0xfff50814
  3613d0:	fff50a58 	.word	0xfff50a58
  3613d4:	fff50a60 	.word	0xfff50a60
  3613d8:	fff50a68 	.word	0xfff50a68
  3613dc:	fff50a74 	.word	0xfff50a74
  3613e0:	fff50a80 	.word	0xfff50a80
  3613e4:	fff50a8c 	.word	0xfff50a8c
  3613e8:	fff50a98 	.word	0xfff50a98
  3613ec:	fff50aa4 	.word	0xfff50aa4
  3613f0:	fff50ab8 	.word	0xfff50ab8
  3613f4:	fff50ac0 	.word	0xfff50ac0
  3613f8:	fff50acc 	.word	0xfff50acc
  3613fc:	fff50ad4 	.word	0xfff50ad4
  361400:	fff50ae0 	.word	0xfff50ae0
  361404:	fff50ae8 	.word	0xfff50ae8
  361408:	fff50af4 	.word	0xfff50af4
  36140c:	fff50b00 	.word	0xfff50b00
  361410:	fff50b0c 	.word	0xfff50b0c
