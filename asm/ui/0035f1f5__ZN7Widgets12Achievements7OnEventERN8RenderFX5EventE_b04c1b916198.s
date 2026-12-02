/* _ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE
 * Widgets::Achievements::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65138
 * Address: 0x0035f1f5  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65138
 * Status: analysis listing
 */

0035f1f4 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE>:
  35f1f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  35f1f6:	4647      	mov	r7, r8
  35f1f8:	b480      	push	{r7}
  35f1fa:	4e64      	ldr	r6, [pc, #400]	(35f38c <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x198>)
  35f1fc:	1c04      	adds	r4, r0, #0
  35f1fe:	1c0d      	adds	r5, r1, #0
  35f200:	6848      	ldr	r0, [r1, #4]
  35f202:	4963      	ldr	r1, [pc, #396]	(35f390 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x19c>)
  35f204:	447e      	add	r6, pc
  35f206:	1871      	adds	r1, r6, r1
  35f208:	f71f eb28 	blx	27e85c <_stack+0x1fe85c>
  35f20c:	2800      	cmp	r0, #0
  35f20e:	d10d      	bne.n	35f22c <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x38>
  35f210:	4b60      	ldr	r3, [pc, #384]	(35f394 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x1a0>)
  35f212:	2201      	movs	r2, #1
  35f214:	58f3      	ldr	r3, [r6, r3]
  35f216:	701a      	strb	r2, [r3, #0]
  35f218:	68ab      	ldr	r3, [r5, #8]
  35f21a:	2b05      	cmp	r3, #5
  35f21c:	d022      	beq.n	35f264 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x70>
  35f21e:	2b06      	cmp	r3, #6
  35f220:	d007      	beq.n	35f232 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x3e>
  35f222:	2b01      	cmp	r3, #1
  35f224:	d009      	beq.n	35f23a <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x46>
  35f226:	2201      	movs	r2, #1
  35f228:	2324      	movs	r3, #36
  35f22a:	54ea      	strb	r2, [r5, r3]
  35f22c:	bc04      	pop	{r2}
  35f22e:	4690      	mov	r8, r2
  35f230:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35f232:	f7f6 fe53 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35f236:	f7f6 ff85 	bl	356144 <_ZN11MenuManager10clearFocusEv>
  35f23a:	6aa0      	ldr	r0, [r4, #40]
  35f23c:	2398      	movs	r3, #152
  35f23e:	6802      	ldr	r2, [r0, #0]
  35f240:	58d3      	ldr	r3, [r2, r3]
  35f242:	4798      	blx	r3
  35f244:	2800      	cmp	r0, #0
  35f246:	d16d      	bne.n	35f324 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x130>
  35f248:	2301      	movs	r3, #1
  35f24a:	425b      	negs	r3, r3
  35f24c:	61a3      	str	r3, [r4, #24]
  35f24e:	238c      	movs	r3, #140
  35f250:	58e3      	ldr	r3, [r4, r3]
  35f252:	2100      	movs	r1, #0
  35f254:	2b00      	cmp	r3, #0
  35f256:	d156      	bne.n	35f306 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x112>
  35f258:	4b4f      	ldr	r3, [pc, #316]	(35f398 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x1a4>)
  35f25a:	2201      	movs	r2, #1
  35f25c:	6161      	str	r1, [r4, #20]
  35f25e:	58f3      	ldr	r3, [r6, r3]
  35f260:	701a      	strb	r2, [r3, #0]
  35f262:	e7e0      	b.n	35f226 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x32>
  35f264:	6828      	ldr	r0, [r5, #0]
  35f266:	f019 fab1 	bl	3787cc <_ZN7gameswf9character16get_world_matrixEv>
  35f26a:	6943      	ldr	r3, [r0, #20]
  35f26c:	6906      	ldr	r6, [r0, #16]
  35f26e:	68c1      	ldr	r1, [r0, #12]
  35f270:	68e8      	ldr	r0, [r5, #12]
  35f272:	4698      	mov	r8, r3
  35f274:	f71f ef8a 	blx	27f18c <_stack+0x1ff18c>
  35f278:	1c31      	adds	r1, r6, #0
  35f27a:	1c07      	adds	r7, r0, #0
  35f27c:	6928      	ldr	r0, [r5, #16]
  35f27e:	f71f ef86 	blx	27f18c <_stack+0x1ff18c>
  35f282:	1c01      	adds	r1, r0, #0
  35f284:	1c38      	adds	r0, r7, #0
  35f286:	f71f eeaa 	blx	27efdc <_stack+0x1fefdc>
  35f28a:	1c01      	adds	r1, r0, #0
  35f28c:	4640      	mov	r0, r8
  35f28e:	f71f eea6 	blx	27efdc <_stack+0x1fefdc>
  35f292:	1c06      	adds	r6, r0, #0
  35f294:	69a0      	ldr	r0, [r4, #24]
  35f296:	1c43      	adds	r3, r0, #1
  35f298:	d05c      	beq.n	35f354 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x160>
  35f29a:	6963      	ldr	r3, [r4, #20]
  35f29c:	4698      	mov	r8, r3
  35f29e:	f71f ed78 	blx	27ed90 <_stack+0x1fed90>
  35f2a2:	493e      	ldr	r1, [pc, #248]	(35f39c <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x1a8>)
  35f2a4:	1c07      	adds	r7, r0, #0
  35f2a6:	1c30      	adds	r0, r6, #0
  35f2a8:	f71f ef04 	blx	27f0b4 <_stack+0x1ff0b4>
  35f2ac:	1c01      	adds	r1, r0, #0
  35f2ae:	1c38      	adds	r0, r7, #0
  35f2b0:	f71f ee94 	blx	27efdc <_stack+0x1fefdc>
  35f2b4:	f71f eb6e 	blx	27e994 <_stack+0x1fe994>
  35f2b8:	2146      	movs	r1, #70
  35f2ba:	1c06      	adds	r6, r0, #0
  35f2bc:	f71f ea9e 	blx	27e7fc <_stack+0x1fe7fc>
  35f2c0:	0ff3      	lsrs	r3, r6, #31
  35f2c2:	1ac0      	subs	r0, r0, r3
  35f2c4:	238c      	movs	r3, #140
  35f2c6:	58e3      	ldr	r3, [r4, r3]
  35f2c8:	2100      	movs	r1, #0
  35f2ca:	2b00      	cmp	r3, #0
  35f2cc:	d004      	beq.n	35f2d8 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0xe4>
  35f2ce:	69e2      	ldr	r2, [r4, #28]
  35f2d0:	1c99      	adds	r1, r3, #2
  35f2d2:	1880      	adds	r0, r0, r2
  35f2d4:	f71f ed2c 	blx	27ed30 <_stack+0x1fed30>
  35f2d8:	4541      	cmp	r1, r8
  35f2da:	d006      	beq.n	35f2ea <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0xf6>
  35f2dc:	6161      	str	r1, [r4, #20]
  35f2de:	2900      	cmp	r1, #0
  35f2e0:	db32      	blt.n	35f348 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x154>
  35f2e2:	6823      	ldr	r3, [r4, #0]
  35f2e4:	1c20      	adds	r0, r4, #0
  35f2e6:	699b      	ldr	r3, [r3, #24]
  35f2e8:	4798      	blx	r3
  35f2ea:	2e00      	cmp	r6, #0
  35f2ec:	db21      	blt.n	35f332 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x13e>
  35f2ee:	1c30      	adds	r0, r6, #0
  35f2f0:	2146      	movs	r1, #70
  35f2f2:	f71f ed1e 	blx	27ed30 <_stack+0x1fed30>
  35f2f6:	1c0a      	adds	r2, r1, #0
  35f2f8:	6221      	str	r1, [r4, #32]
  35f2fa:	68a0      	ldr	r0, [r4, #8]
  35f2fc:	6aa1      	ldr	r1, [r4, #40]
  35f2fe:	2300      	movs	r3, #0
  35f300:	f051 fb84 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  35f304:	e78f      	b.n	35f226 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x32>
  35f306:	68a8      	ldr	r0, [r5, #8]
  35f308:	1c99      	adds	r1, r3, #2
  35f30a:	3806      	subs	r0, #6
  35f30c:	1e42      	subs	r2, r0, #1
  35f30e:	4190      	sbcs	r0, r2
  35f310:	6962      	ldr	r2, [r4, #20]
  35f312:	1880      	adds	r0, r0, r2
  35f314:	f71f ed0c 	blx	27ed30 <_stack+0x1fed30>
  35f318:	4b1f      	ldr	r3, [pc, #124]	(35f398 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x1a4>)
  35f31a:	2201      	movs	r2, #1
  35f31c:	6161      	str	r1, [r4, #20]
  35f31e:	58f3      	ldr	r3, [r6, r3]
  35f320:	701a      	strb	r2, [r3, #0]
  35f322:	e780      	b.n	35f226 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x32>
  35f324:	68a0      	ldr	r0, [r4, #8]
  35f326:	6aa1      	ldr	r1, [r4, #40]
  35f328:	6a22      	ldr	r2, [r4, #32]
  35f32a:	2301      	movs	r3, #1
  35f32c:	f051 fb6e 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  35f330:	e78a      	b.n	35f248 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x54>
  35f332:	1c30      	adds	r0, r6, #0
  35f334:	2146      	movs	r1, #70
  35f336:	f71f ecfc 	blx	27ed30 <_stack+0x1fed30>
  35f33a:	17cb      	asrs	r3, r1, #31
  35f33c:	18c9      	adds	r1, r1, r3
  35f33e:	4059      	eors	r1, r3
  35f340:	2245      	movs	r2, #69
  35f342:	1a52      	subs	r2, r2, r1
  35f344:	6222      	str	r2, [r4, #32]
  35f346:	e7d8      	b.n	35f2fa <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x106>
  35f348:	238c      	movs	r3, #140
  35f34a:	58e3      	ldr	r3, [r4, r3]
  35f34c:	3302      	adds	r3, #2
  35f34e:	1859      	adds	r1, r3, r1
  35f350:	6161      	str	r1, [r4, #20]
  35f352:	e7c6      	b.n	35f2e2 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0xee>
  35f354:	6aa0      	ldr	r0, [r4, #40]
  35f356:	239c      	movs	r3, #156
  35f358:	005b      	lsls	r3, r3, #1
  35f35a:	6802      	ldr	r2, [r0, #0]
  35f35c:	58d3      	ldr	r3, [r2, r3]
  35f35e:	4798      	blx	r3
  35f360:	490f      	ldr	r1, [pc, #60]	(35f3a0 <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0x1ac>)
  35f362:	1c07      	adds	r7, r0, #0
  35f364:	1c30      	adds	r0, r6, #0
  35f366:	f71f eea6 	blx	27f0b4 <_stack+0x1ff0b4>
  35f36a:	4680      	mov	r8, r0
  35f36c:	1c38      	adds	r0, r7, #0
  35f36e:	f71f ed10 	blx	27ed90 <_stack+0x1fed90>
  35f372:	1c01      	adds	r1, r0, #0
  35f374:	4640      	mov	r0, r8
  35f376:	f71f ee32 	blx	27efdc <_stack+0x1fefdc>
  35f37a:	f71f eb0c 	blx	27e994 <_stack+0x1fe994>
  35f37e:	6963      	ldr	r3, [r4, #20]
  35f380:	61a0      	str	r0, [r4, #24]
  35f382:	4698      	mov	r8, r3
  35f384:	3b01      	subs	r3, #1
  35f386:	61e3      	str	r3, [r4, #28]
  35f388:	e789      	b.n	35f29e <_ZN7Widgets12Achievements7OnEventERN8RenderFX5EventE+0xaa>
  35f38a:	46c0      	nop			(mov r8, r8)
  35f38c:	00314980 	.word	0x00314980
  35f390:	fff5040c 	.word	0xfff5040c
  35f394:	00000b5c 	.word	0x00000b5c
  35f398:	00000610 	.word	0x00000610
  35f39c:	c1a00000 	.word	0xc1a00000
  35f3a0:	41a00000 	.word	0x41a00000
