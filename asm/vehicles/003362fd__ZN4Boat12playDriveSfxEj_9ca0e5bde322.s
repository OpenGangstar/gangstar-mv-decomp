/* _ZN4Boat12playDriveSfxEj
 * Boat::playDriveSfx(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67477
 * Address: 0x003362fd  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67477
 * Status: analysis listing
 */

003362fc <_ZN4Boat12playDriveSfxEj>:
  3362fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3362fe:	4657      	mov	r7, sl
  336300:	4646      	mov	r6, r8
  336302:	b4c0      	push	{r6, r7}
  336304:	22c0      	movs	r2, #192
  336306:	0052      	lsls	r2, r2, #1
  336308:	4b29      	ldr	r3, [pc, #164]	(3363b0 <_ZN4Boat12playDriveSfxEj+0xb4>)
  33630a:	5882      	ldr	r2, [r0, r2]
  33630c:	b087      	sub	sp, #28
  33630e:	447b      	add	r3, pc
  336310:	1c04      	adds	r4, r0, #0
  336312:	1c0d      	adds	r5, r1, #0
  336314:	06d1      	lsls	r1, r2, #27
  336316:	d50c      	bpl.n	336332 <_ZN4Boat12playDriveSfxEj+0x36>
  336318:	22a0      	movs	r2, #160
  33631a:	0092      	lsls	r2, r2, #2
  33631c:	5881      	ldr	r1, [r0, r2]
  33631e:	4a25      	ldr	r2, [pc, #148]	(3363b4 <_ZN4Boat12playDriveSfxEj+0xb8>)
  336320:	589b      	ldr	r3, [r3, r2]
  336322:	681a      	ldr	r2, [r3, #0]
  336324:	1d13      	adds	r3, r2, #4
  336326:	1e50      	subs	r0, r2, #1
  336328:	4182      	sbcs	r2, r0
  33632a:	4252      	negs	r2, r2
  33632c:	4013      	ands	r3, r2
  33632e:	428b      	cmp	r3, r1
  336330:	d004      	beq.n	33633c <_ZN4Boat12playDriveSfxEj+0x40>
  336332:	b007      	add	sp, #28
  336334:	bc0c      	pop	{r2, r3}
  336336:	4690      	mov	r8, r2
  336338:	469a      	mov	sl, r3
  33633a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33633c:	1c20      	adds	r0, r4, #0
  33633e:	f010 f8eb 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  336342:	2800      	cmp	r0, #0
  336344:	d028      	beq.n	336398 <_ZN4Boat12playDriveSfxEj+0x9c>
  336346:	23d4      	movs	r3, #212
  336348:	005b      	lsls	r3, r3, #1
  33634a:	5ce3      	ldrb	r3, [r4, r3]
  33634c:	2b00      	cmp	r3, #0
  33634e:	d123      	bne.n	336398 <_ZN4Boat12playDriveSfxEj+0x9c>
  336350:	2389      	movs	r3, #137
  336352:	009b      	lsls	r3, r3, #2
  336354:	2201      	movs	r2, #1
  336356:	54e2      	strb	r2, [r4, r3]
  336358:	1c20      	adds	r0, r4, #0
  33635a:	f010 f90f 	bl	34657c <_ZNK7Vehicle13hasAWheelDownEv>
  33635e:	2800      	cmp	r0, #0
  336360:	d01f      	beq.n	3363a2 <_ZN4Boat12playDriveSfxEj+0xa6>
  336362:	2389      	movs	r3, #137
  336364:	009b      	lsls	r3, r3, #2
  336366:	2600      	movs	r6, #0
  336368:	54e6      	strb	r6, [r4, r3]
  33636a:	f74e fe17 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33636e:	6822      	ldr	r2, [r4, #0]
  336370:	23d4      	movs	r3, #212
  336372:	4680      	mov	r8, r0
  336374:	58d3      	ldr	r3, [r2, r3]
  336376:	1c20      	adds	r0, r4, #0
  336378:	4798      	blx	r3
  33637a:	6823      	ldr	r3, [r4, #0]
  33637c:	af03      	add	r7, sp, #12
  33637e:	4682      	mov	sl, r0
  336380:	1c21      	adds	r1, r4, #0
  336382:	1c38      	adds	r0, r7, #0
  336384:	6ddb      	ldr	r3, [r3, #92]
  336386:	4798      	blx	r3
  336388:	4640      	mov	r0, r8
  33638a:	4651      	mov	r1, sl
  33638c:	1c3a      	adds	r2, r7, #0
  33638e:	2300      	movs	r3, #0
  336390:	9600      	str	r6, [sp, #0]
  336392:	f038 facb 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  336396:	e004      	b.n	3363a2 <_ZN4Boat12playDriveSfxEj+0xa6>
  336398:	2389      	movs	r3, #137
  33639a:	009b      	lsls	r3, r3, #2
  33639c:	5ce3      	ldrb	r3, [r4, r3]
  33639e:	2b00      	cmp	r3, #0
  3363a0:	d1da      	bne.n	336358 <_ZN4Boat12playDriveSfxEj+0x5c>
  3363a2:	2d01      	cmp	r5, #1
  3363a4:	d9c5      	bls.n	336332 <_ZN4Boat12playDriveSfxEj+0x36>
  3363a6:	1c20      	adds	r0, r4, #0
  3363a8:	1c29      	adds	r1, r5, #0
  3363aa:	f00f fbdd 	bl	345b68 <_ZN7Vehicle18_adjustEnginePitchEj>
  3363ae:	e7c0      	b.n	336332 <_ZN4Boat12playDriveSfxEj+0x36>
  3363b0:	0033d876 	.word	0x0033d876
  3363b4:	00002844 	.word	0x00002844
