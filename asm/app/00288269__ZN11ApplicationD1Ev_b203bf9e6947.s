/* _ZN11ApplicationD1Ev
 * Application::~Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47095
 * Address: 0x00288269  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47095
 * Status: analysis listing
 */

00288268 <_ZN11ApplicationD1Ev>:
  288268:	b5f0      	push	{r4, r5, r6, r7, lr}
  28826a:	4647      	mov	r7, r8
  28826c:	b480      	push	{r7}
  28826e:	4f4c      	ldr	r7, [pc, #304]	(2883a0 <_ZN11ApplicationD1Ev+0x138>)
  288270:	4b4c      	ldr	r3, [pc, #304]	(2883a4 <_ZN11ApplicationD1Ev+0x13c>)
  288272:	4c4d      	ldr	r4, [pc, #308]	(2883a8 <_ZN11ApplicationD1Ev+0x140>)
  288274:	447f      	add	r7, pc
  288276:	58fb      	ldr	r3, [r7, r3]
  288278:	1c05      	adds	r5, r0, #0
  28827a:	1c1a      	adds	r2, r3, #0
  28827c:	3208      	adds	r2, #8
  28827e:	6002      	str	r2, [r0, #0]
  288280:	4a4a      	ldr	r2, [pc, #296]	(2883ac <_ZN11ApplicationD1Ev+0x144>)
  288282:	3360      	adds	r3, #96
  288284:	5083      	str	r3, [r0, r2]
  288286:	593b      	ldr	r3, [r7, r4]
  288288:	6818      	ldr	r0, [r3, #0]
  28828a:	2800      	cmp	r0, #0
  28828c:	d002      	beq.n	288294 <_ZN11ApplicationD1Ev+0x2c>
  28828e:	6803      	ldr	r3, [r0, #0]
  288290:	685b      	ldr	r3, [r3, #4]
  288292:	4798      	blx	r3
  288294:	593b      	ldr	r3, [r7, r4]
  288296:	4c46      	ldr	r4, [pc, #280]	(2883b0 <_ZN11ApplicationD1Ev+0x148>)
  288298:	2200      	movs	r2, #0
  28829a:	601a      	str	r2, [r3, #0]
  28829c:	593b      	ldr	r3, [r7, r4]
  28829e:	6818      	ldr	r0, [r3, #0]
  2882a0:	2800      	cmp	r0, #0
  2882a2:	d002      	beq.n	2882aa <_ZN11ApplicationD1Ev+0x42>
  2882a4:	6803      	ldr	r3, [r0, #0]
  2882a6:	685b      	ldr	r3, [r3, #4]
  2882a8:	4798      	blx	r3
  2882aa:	593b      	ldr	r3, [r7, r4]
  2882ac:	4e41      	ldr	r6, [pc, #260]	(2883b4 <_ZN11ApplicationD1Ev+0x14c>)
  2882ae:	2200      	movs	r2, #0
  2882b0:	601a      	str	r2, [r3, #0]
  2882b2:	59bb      	ldr	r3, [r7, r6]
  2882b4:	6818      	ldr	r0, [r3, #0]
  2882b6:	2800      	cmp	r0, #0
  2882b8:	d002      	beq.n	2882c0 <_ZN11ApplicationD1Ev+0x58>
  2882ba:	6803      	ldr	r3, [r0, #0]
  2882bc:	685b      	ldr	r3, [r3, #4]
  2882be:	4798      	blx	r3
  2882c0:	59bb      	ldr	r3, [r7, r6]
  2882c2:	4c3d      	ldr	r4, [pc, #244]	(2883b8 <_ZN11ApplicationD1Ev+0x150>)
  2882c4:	2200      	movs	r2, #0
  2882c6:	601a      	str	r2, [r3, #0]
  2882c8:	593b      	ldr	r3, [r7, r4]
  2882ca:	6818      	ldr	r0, [r3, #0]
  2882cc:	2800      	cmp	r0, #0
  2882ce:	d002      	beq.n	2882d6 <_ZN11ApplicationD1Ev+0x6e>
  2882d0:	6803      	ldr	r3, [r0, #0]
  2882d2:	685b      	ldr	r3, [r3, #4]
  2882d4:	4798      	blx	r3
  2882d6:	593c      	ldr	r4, [r7, r4]
  2882d8:	4b38      	ldr	r3, [pc, #224]	(2883bc <_ZN11ApplicationD1Ev+0x154>)
  2882da:	2200      	movs	r2, #0
  2882dc:	6022      	str	r2, [r4, #0]
  2882de:	4690      	mov	r8, r2
  2882e0:	58e8      	ldr	r0, [r5, r3]
  2882e2:	f7f9 ff03 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2882e6:	f7f9 fed1 	bl	28208c <_ZN11FileManager7DestroyEv>
  2882ea:	4643      	mov	r3, r8
  2882ec:	6023      	str	r3, [r4, #0]
  2882ee:	59bb      	ldr	r3, [r7, r6]
  2882f0:	4642      	mov	r2, r8
  2882f2:	601a      	str	r2, [r3, #0]
  2882f4:	4b32      	ldr	r3, [pc, #200]	(2883c0 <_ZN11ApplicationD1Ev+0x158>)
  2882f6:	58e8      	ldr	r0, [r5, r3]
  2882f8:	2800      	cmp	r0, #0
  2882fa:	d001      	beq.n	288300 <_ZN11ApplicationD1Ev+0x98>
  2882fc:	f7f9 fef6 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  288300:	4b30      	ldr	r3, [pc, #192]	(2883c4 <_ZN11ApplicationD1Ev+0x15c>)
  288302:	58e8      	ldr	r0, [r5, r3]
  288304:	18ee      	adds	r6, r5, r3
  288306:	4286      	cmp	r6, r0
  288308:	d101      	bne.n	28830e <_ZN11ApplicationD1Ev+0xa6>
  28830a:	e006      	b.n	28831a <_ZN11ApplicationD1Ev+0xb2>
  28830c:	1c20      	adds	r0, r4, #0
  28830e:	6804      	ldr	r4, [r0, #0]
  288310:	2100      	movs	r1, #0
  288312:	f7f9 f851 	bl	2813b8 <_Z10CustomFreePvi>
  288316:	42a6      	cmp	r6, r4
  288318:	d1f8      	bne.n	28830c <_ZN11ApplicationD1Ev+0xa4>
  28831a:	4a2b      	ldr	r2, [pc, #172]	(2883c8 <_ZN11ApplicationD1Ev+0x160>)
  28831c:	4b29      	ldr	r3, [pc, #164]	(2883c4 <_ZN11ApplicationD1Ev+0x15c>)
  28831e:	58a8      	ldr	r0, [r5, r2]
  288320:	50ee      	str	r6, [r5, r3]
  288322:	3304      	adds	r3, #4
  288324:	50ee      	str	r6, [r5, r3]
  288326:	18ae      	adds	r6, r5, r2
  288328:	4286      	cmp	r6, r0
  28832a:	d101      	bne.n	288330 <_ZN11ApplicationD1Ev+0xc8>
  28832c:	e006      	b.n	28833c <_ZN11ApplicationD1Ev+0xd4>
  28832e:	1c20      	adds	r0, r4, #0
  288330:	6804      	ldr	r4, [r0, #0]
  288332:	2100      	movs	r1, #0
  288334:	f7f9 f840 	bl	2813b8 <_Z10CustomFreePvi>
  288338:	42a6      	cmp	r6, r4
  28833a:	d1f8      	bne.n	28832e <_ZN11ApplicationD1Ev+0xc6>
  28833c:	4b22      	ldr	r3, [pc, #136]	(2883c8 <_ZN11ApplicationD1Ev+0x160>)
  28833e:	50ee      	str	r6, [r5, r3]
  288340:	3304      	adds	r3, #4
  288342:	50ee      	str	r6, [r5, r3]
  288344:	3b0c      	subs	r3, #12
  288346:	58e8      	ldr	r0, [r5, r3]
  288348:	18ee      	adds	r6, r5, r3
  28834a:	4286      	cmp	r6, r0
  28834c:	d101      	bne.n	288352 <_ZN11ApplicationD1Ev+0xea>
  28834e:	e006      	b.n	28835e <_ZN11ApplicationD1Ev+0xf6>
  288350:	1c20      	adds	r0, r4, #0
  288352:	6804      	ldr	r4, [r0, #0]
  288354:	2100      	movs	r1, #0
  288356:	f7f9 f82f 	bl	2813b8 <_Z10CustomFreePvi>
  28835a:	42a6      	cmp	r6, r4
  28835c:	d1f8      	bne.n	288350 <_ZN11ApplicationD1Ev+0xe8>
  28835e:	4a1b      	ldr	r2, [pc, #108]	(2883cc <_ZN11ApplicationD1Ev+0x164>)
  288360:	4b1b      	ldr	r3, [pc, #108]	(2883d0 <_ZN11ApplicationD1Ev+0x168>)
  288362:	58a8      	ldr	r0, [r5, r2]
  288364:	50ee      	str	r6, [r5, r3]
  288366:	3304      	adds	r3, #4
  288368:	50ee      	str	r6, [r5, r3]
  28836a:	18ae      	adds	r6, r5, r2
  28836c:	4286      	cmp	r6, r0
  28836e:	d101      	bne.n	288374 <_ZN11ApplicationD1Ev+0x10c>
  288370:	e006      	b.n	288380 <_ZN11ApplicationD1Ev+0x118>
  288372:	1c20      	adds	r0, r4, #0
  288374:	6804      	ldr	r4, [r0, #0]
  288376:	2100      	movs	r1, #0
  288378:	f7f9 f81e 	bl	2813b8 <_Z10CustomFreePvi>
  28837c:	42a6      	cmp	r6, r4
  28837e:	d1f8      	bne.n	288372 <_ZN11ApplicationD1Ev+0x10a>
  288380:	4b12      	ldr	r3, [pc, #72]	(2883cc <_ZN11ApplicationD1Ev+0x164>)
  288382:	4a0a      	ldr	r2, [pc, #40]	(2883ac <_ZN11ApplicationD1Ev+0x144>)
  288384:	1c28      	adds	r0, r5, #0
  288386:	50ee      	str	r6, [r5, r3]
  288388:	3304      	adds	r3, #4
  28838a:	50ee      	str	r6, [r5, r3]
  28838c:	4b11      	ldr	r3, [pc, #68]	(2883d4 <_ZN11ApplicationD1Ev+0x16c>)
  28838e:	58fb      	ldr	r3, [r7, r3]
  288390:	3308      	adds	r3, #8
  288392:	50ab      	str	r3, [r5, r2]
  288394:	f28c fff4 	bl	515380 <_ZN3glf3AppD2Ev>
  288398:	1c28      	adds	r0, r5, #0
  28839a:	bc04      	pop	{r2}
  28839c:	4690      	mov	r8, r2
  28839e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2883a0:	003eb910 	.word	0x003eb910
  2883a4:	00000ab0 	.word	0x00000ab0
  2883a8:	0000215c 	.word	0x0000215c
  2883ac:	00017998 	.word	0x00017998
  2883b0:	00001620 	.word	0x00001620
  2883b4:	000022a0 	.word	0x000022a0
  2883b8:	00002c0c 	.word	0x00002c0c
  2883bc:	000179bc 	.word	0x000179bc
  2883c0:	00017a04 	.word	0x00017a04
  2883c4:	000179b4 	.word	0x000179b4
  2883c8:	000179ac 	.word	0x000179ac
  2883cc:	0001799c 	.word	0x0001799c
  2883d0:	000179a4 	.word	0x000179a4
  2883d4:	00001c70 	.word	0x00001c70
