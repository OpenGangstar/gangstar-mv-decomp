/* _ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE
 * DP_Bike::onKeyboardInput(glitch::SEvent::SKeyInput)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65646
 * Address: 0x0037221d  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Bike; source-marker subsystem differs:core
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65646
 * Status: analysis listing
 */

0037221c <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE>:
  37221c:	b5f0      	push	{r4, r5, r6, r7, lr}
  37221e:	b089      	sub	sp, #36
  372220:	af05      	add	r7, sp, #20
  372222:	60bb      	str	r3, [r7, #8]
  372224:	9105      	str	r1, [sp, #20]
  372226:	7a3e      	ldrb	r6, [r7, #8]
  372228:	607a      	str	r2, [r7, #4]
  37222a:	1c15      	adds	r5, r2, #0
  37222c:	4c3f      	ldr	r4, [pc, #252]	(37232c <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x110>)
  37222e:	f000 fcbd 	bl	372bac <_ZN12DebugProfile15onKeyboardInputEN6glitch6SEvent9SKeyInputE>
  372232:	2301      	movs	r3, #1
  372234:	4073      	eors	r3, r6
  372236:	061b      	lsls	r3, r3, #24
  372238:	3d31      	subs	r5, #49
  37223a:	447c      	add	r4, pc
  37223c:	0e1b      	lsrs	r3, r3, #24
  37223e:	2d37      	cmp	r5, #55
  372240:	d81b      	bhi.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  372242:	4a3b      	ldr	r2, [pc, #236]	(372330 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x114>)
  372244:	00ad      	lsls	r5, r5, #2
  372246:	18a2      	adds	r2, r4, r2
  372248:	5951      	ldr	r1, [r2, r5]
  37224a:	188a      	adds	r2, r1, r2
  37224c:	4697      	mov	pc, r2
  37224e:	4b39      	ldr	r3, [pc, #228]	(372334 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x118>)
  372250:	4939      	ldr	r1, [pc, #228]	(372338 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x11c>)
  372252:	27fe      	movs	r7, #254
  372254:	58e6      	ldr	r6, [r4, r3]
  372256:	05bf      	lsls	r7, r7, #22
  372258:	6830      	ldr	r0, [r6, #0]
  37225a:	f70c eec0 	blx	27efdc <_stack+0x1fefdc>
  37225e:	1c39      	adds	r1, r7, #0
  372260:	6030      	str	r0, [r6, #0]
  372262:	1c05      	adds	r5, r0, #0
  372264:	f70c eae8 	blx	27e838 <_stack+0x1fe838>
  372268:	2800      	cmp	r0, #0
  37226a:	d001      	beq.n	372270 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x54>
  37226c:	6037      	str	r7, [r6, #0]
  37226e:	1c3d      	adds	r5, r7, #0
  372270:	4b32      	ldr	r3, [pc, #200]	(37233c <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x120>)
  372272:	58e3      	ldr	r3, [r4, r3]
  372274:	681a      	ldr	r2, [r3, #0]
  372276:	4b32      	ldr	r3, [pc, #200]	(372340 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x124>)
  372278:	50d5      	str	r5, [r2, r3]
  37227a:	b009      	add	sp, #36
  37227c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  37227e:	2b00      	cmp	r3, #0
  372280:	d0fb      	beq.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  372282:	204b      	movs	r0, #75
  372284:	f7bb fa7a 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  372288:	e7f7      	b.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  37228a:	2e00      	cmp	r6, #0
  37228c:	d0f5      	beq.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  37228e:	4b2b      	ldr	r3, [pc, #172]	(37233c <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x120>)
  372290:	58e4      	ldr	r4, [r4, r3]
  372292:	6820      	ldr	r0, [r4, #0]
  372294:	6803      	ldr	r3, [r0, #0]
  372296:	6c5b      	ldr	r3, [r3, #68]
  372298:	4798      	blx	r3
  37229a:	1c05      	adds	r5, r0, #0
  37229c:	6820      	ldr	r0, [r4, #0]
  37229e:	6803      	ldr	r3, [r0, #0]
  3722a0:	6c5b      	ldr	r3, [r3, #68]
  3722a2:	4798      	blx	r3
  3722a4:	238a      	movs	r3, #138
  3722a6:	00db      	lsls	r3, r3, #3
  3722a8:	5cc1      	ldrb	r1, [r0, r3]
  3722aa:	2201      	movs	r2, #1
  3722ac:	404a      	eors	r2, r1
  3722ae:	54ea      	strb	r2, [r5, r3]
  3722b0:	e7e3      	b.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  3722b2:	4b20      	ldr	r3, [pc, #128]	(372334 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x118>)
  3722b4:	4920      	ldr	r1, [pc, #128]	(372338 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x11c>)
  3722b6:	4f23      	ldr	r7, [pc, #140]	(372344 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x128>)
  3722b8:	58e6      	ldr	r6, [r4, r3]
  3722ba:	6830      	ldr	r0, [r6, #0]
  3722bc:	f70c eaf2 	blx	27e8a4 <_stack+0x1fe8a4>
  3722c0:	1c39      	adds	r1, r7, #0
  3722c2:	6030      	str	r0, [r6, #0]
  3722c4:	1c05      	adds	r5, r0, #0
  3722c6:	f70c ec8c 	blx	27ebe0 <_stack+0x1febe0>
  3722ca:	2800      	cmp	r0, #0
  3722cc:	d1ce      	bne.n	37226c <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x50>
  3722ce:	e7cf      	b.n	372270 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x54>
  3722d0:	2b00      	cmp	r3, #0
  3722d2:	d0d2      	beq.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  3722d4:	2042      	movs	r0, #66
  3722d6:	f7bb fa51 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  3722da:	e7ce      	b.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  3722dc:	2b00      	cmp	r3, #0
  3722de:	d0cc      	beq.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  3722e0:	2089      	movs	r0, #137
  3722e2:	f7bb fa4b 	bl	32d77c <_ZN10SpawnPoint5spawnEi>
  3722e6:	e7c8      	b.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  3722e8:	4b14      	ldr	r3, [pc, #80]	(37233c <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x120>)
  3722ea:	2106      	movs	r1, #6
  3722ec:	58e5      	ldr	r5, [r4, r3]
  3722ee:	682b      	ldr	r3, [r5, #0]
  3722f0:	685a      	ldr	r2, [r3, #4]
  3722f2:	9100      	str	r1, [sp, #0]
  3722f4:	217d      	movs	r1, #125
  3722f6:	9101      	str	r1, [sp, #4]
  3722f8:	1d18      	adds	r0, r3, #4
  3722fa:	2100      	movs	r1, #0
  3722fc:	23c4      	movs	r3, #196
  3722fe:	9102      	str	r1, [sp, #8]
  372300:	005b      	lsls	r3, r3, #1
  372302:	58d6      	ldr	r6, [r2, r3]
  372304:	22fe      	movs	r2, #254
  372306:	219c      	movs	r1, #156
  372308:	0592      	lsls	r2, r2, #22
  37230a:	2300      	movs	r3, #0
  37230c:	47b0      	blx	r6
  37230e:	4b09      	ldr	r3, [pc, #36]	(372334 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x118>)
  372310:	6828      	ldr	r0, [r5, #0]
  372312:	219c      	movs	r1, #156
  372314:	58e2      	ldr	r2, [r4, r3]
  372316:	2300      	movs	r3, #0
  372318:	3004      	adds	r0, #4
  37231a:	6013      	str	r3, [r2, #0]
  37231c:	4a0a      	ldr	r2, [pc, #40]	(372348 <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x12c>)
  37231e:	58a2      	ldr	r2, [r4, r2]
  372320:	6013      	str	r3, [r2, #0]
  372322:	1c1a      	adds	r2, r3, #0
  372324:	f79c ffba 	bl	30f29c <_ZN9Character4leanEiff>
  372328:	e7a7      	b.n	37227a <_ZN7DP_Bike15onKeyboardInputEN6glitch6SEvent9SKeyInputE+0x5e>
  37232a:	46c0      	nop			(mov r8, r8)
  37232c:	0030194a 	.word	0x0030194a
  372330:	fff51c1c 	.word	0xfff51c1c
  372334:	00000a78 	.word	0x00000a78
  372338:	3d4ccccd 	.word	0x3d4ccccd
  37233c:	00002844 	.word	0x00002844
  372340:	0000044c 	.word	0x0000044c
  372344:	bf800000 	.word	0xbf800000
  372348:	000017ec 	.word	0x000017ec
