/* _ZN3Car12playDriveSfxEj
 * Car::playDriveSfx(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69523
 * Address: 0x0033a06d  Size: 0x208
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69523
 * Status: analysis listing
 */

0033a06c <_ZN3Car12playDriveSfxEj>:
  33a06c:	b5f0      	push	{r4, r5, r6, r7, lr}
  33a06e:	4657      	mov	r7, sl
  33a070:	4646      	mov	r6, r8
  33a072:	b4c0      	push	{r6, r7}
  33a074:	22c0      	movs	r2, #192
  33a076:	0052      	lsls	r2, r2, #1
  33a078:	4b79      	ldr	r3, [pc, #484]	(33a260 <_ZN3Car12playDriveSfxEj+0x1f4>)
  33a07a:	5882      	ldr	r2, [r0, r2]
  33a07c:	b08b      	sub	sp, #44
  33a07e:	447b      	add	r3, pc
  33a080:	1c04      	adds	r4, r0, #0
  33a082:	1c0e      	adds	r6, r1, #0
  33a084:	06d1      	lsls	r1, r2, #27
  33a086:	d50c      	bpl.n	33a0a2 <_ZN3Car12playDriveSfxEj+0x36>
  33a088:	22a0      	movs	r2, #160
  33a08a:	0092      	lsls	r2, r2, #2
  33a08c:	5881      	ldr	r1, [r0, r2]
  33a08e:	4a75      	ldr	r2, [pc, #468]	(33a264 <_ZN3Car12playDriveSfxEj+0x1f8>)
  33a090:	589b      	ldr	r3, [r3, r2]
  33a092:	681a      	ldr	r2, [r3, #0]
  33a094:	1d13      	adds	r3, r2, #4
  33a096:	1e50      	subs	r0, r2, #1
  33a098:	4182      	sbcs	r2, r0
  33a09a:	4252      	negs	r2, r2
  33a09c:	4013      	ands	r3, r2
  33a09e:	428b      	cmp	r3, r1
  33a0a0:	d004      	beq.n	33a0ac <_ZN3Car12playDriveSfxEj+0x40>
  33a0a2:	b00b      	add	sp, #44
  33a0a4:	bc0c      	pop	{r2, r3}
  33a0a6:	4690      	mov	r8, r2
  33a0a8:	469a      	mov	sl, r3
  33a0aa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33a0ac:	2399      	movs	r3, #153
  33a0ae:	009b      	lsls	r3, r3, #2
  33a0b0:	58e0      	ldr	r0, [r4, r3]
  33a0b2:	2100      	movs	r1, #0
  33a0b4:	f744 ebc0 	blx	27e838 <_stack+0x1fe838>
  33a0b8:	2800      	cmp	r0, #0
  33a0ba:	d166      	bne.n	33a18a <_ZN3Car12playDriveSfxEj+0x11e>
  33a0bc:	2700      	movs	r7, #0
  33a0be:	f74a ff6d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33a0c2:	4969      	ldr	r1, [pc, #420]	(33a268 <_ZN3Car12playDriveSfxEj+0x1fc>)
  33a0c4:	f034 feca 	bl	36ee5c <_ZN12SoundManager14isSoundPlayingEi>
  33a0c8:	1e05      	subs	r5, r0, #0
  33a0ca:	d102      	bne.n	33a0d2 <_ZN3Car12playDriveSfxEj+0x66>
  33a0cc:	23e4      	movs	r3, #228
  33a0ce:	009b      	lsls	r3, r3, #2
  33a0d0:	54e5      	strb	r5, [r4, r3]
  33a0d2:	2f00      	cmp	r7, #0
  33a0d4:	d168      	bne.n	33a1a8 <_ZN3Car12playDriveSfxEj+0x13c>
  33a0d6:	2d00      	cmp	r5, #0
  33a0d8:	d16d      	bne.n	33a1b6 <_ZN3Car12playDriveSfxEj+0x14a>
  33a0da:	23c0      	movs	r3, #192
  33a0dc:	005b      	lsls	r3, r3, #1
  33a0de:	58e3      	ldr	r3, [r4, r3]
  33a0e0:	0799      	lsls	r1, r3, #30
  33a0e2:	d55f      	bpl.n	33a1a4 <_ZN3Car12playDriveSfxEj+0x138>
  33a0e4:	2388      	movs	r3, #136
  33a0e6:	58e3      	ldr	r3, [r4, r3]
  33a0e8:	1c1a      	adds	r2, r3, #0
  33a0ea:	32c4      	adds	r2, #196
  33a0ec:	7812      	ldrb	r2, [r2, #0]
  33a0ee:	2a00      	cmp	r2, #0
  33a0f0:	d104      	bne.n	33a0fc <_ZN3Car12playDriveSfxEj+0x90>
  33a0f2:	330d      	adds	r3, #13
  33a0f4:	33ff      	adds	r3, #255
  33a0f6:	781b      	ldrb	r3, [r3, #0]
  33a0f8:	2b00      	cmp	r3, #0
  33a0fa:	d053      	beq.n	33a1a4 <_ZN3Car12playDriveSfxEj+0x138>
  33a0fc:	6e67      	ldr	r7, [r4, #100]
  33a0fe:	3f01      	subs	r7, #1
  33a100:	427b      	negs	r3, r7
  33a102:	415f      	adcs	r7, r3
  33a104:	f74a ff4a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33a108:	218d      	movs	r1, #141
  33a10a:	0049      	lsls	r1, r1, #1
  33a10c:	f034 fea6 	bl	36ee5c <_ZN12SoundManager14isSoundPlayingEi>
  33a110:	1e05      	subs	r5, r0, #0
  33a112:	d101      	bne.n	33a118 <_ZN3Car12playDriveSfxEj+0xac>
  33a114:	4b55      	ldr	r3, [pc, #340]	(33a26c <_ZN3Car12playDriveSfxEj+0x200>)
  33a116:	54e5      	strb	r5, [r4, r3]
  33a118:	2f00      	cmp	r7, #0
  33a11a:	d15c      	bne.n	33a1d6 <_ZN3Car12playDriveSfxEj+0x16a>
  33a11c:	2d00      	cmp	r5, #0
  33a11e:	d161      	bne.n	33a1e4 <_ZN3Car12playDriveSfxEj+0x178>
  33a120:	1c20      	adds	r0, r4, #0
  33a122:	f00c f9f9 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  33a126:	2800      	cmp	r0, #0
  33a128:	d036      	beq.n	33a198 <_ZN3Car12playDriveSfxEj+0x12c>
  33a12a:	23d4      	movs	r3, #212
  33a12c:	005b      	lsls	r3, r3, #1
  33a12e:	5ce3      	ldrb	r3, [r4, r3]
  33a130:	2b00      	cmp	r3, #0
  33a132:	d131      	bne.n	33a198 <_ZN3Car12playDriveSfxEj+0x12c>
  33a134:	2389      	movs	r3, #137
  33a136:	009b      	lsls	r3, r3, #2
  33a138:	2201      	movs	r2, #1
  33a13a:	54e2      	strb	r2, [r4, r3]
  33a13c:	1c20      	adds	r0, r4, #0
  33a13e:	f00c fa1d 	bl	34657c <_ZNK7Vehicle13hasAWheelDownEv>
  33a142:	2800      	cmp	r0, #0
  33a144:	d019      	beq.n	33a17a <_ZN3Car12playDriveSfxEj+0x10e>
  33a146:	2389      	movs	r3, #137
  33a148:	009b      	lsls	r3, r3, #2
  33a14a:	2500      	movs	r5, #0
  33a14c:	54e5      	strb	r5, [r4, r3]
  33a14e:	f74a ff25 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33a152:	6822      	ldr	r2, [r4, #0]
  33a154:	23d4      	movs	r3, #212
  33a156:	4680      	mov	r8, r0
  33a158:	58d3      	ldr	r3, [r2, r3]
  33a15a:	1c20      	adds	r0, r4, #0
  33a15c:	4798      	blx	r3
  33a15e:	6823      	ldr	r3, [r4, #0]
  33a160:	af07      	add	r7, sp, #28
  33a162:	4682      	mov	sl, r0
  33a164:	6ddb      	ldr	r3, [r3, #92]
  33a166:	1c38      	adds	r0, r7, #0
  33a168:	1c21      	adds	r1, r4, #0
  33a16a:	4798      	blx	r3
  33a16c:	4640      	mov	r0, r8
  33a16e:	4651      	mov	r1, sl
  33a170:	1c3a      	adds	r2, r7, #0
  33a172:	2300      	movs	r3, #0
  33a174:	9500      	str	r5, [sp, #0]
  33a176:	f034 fbd9 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  33a17a:	2e01      	cmp	r6, #1
  33a17c:	d800      	bhi.n	33a180 <_ZN3Car12playDriveSfxEj+0x114>
  33a17e:	e790      	b.n	33a0a2 <_ZN3Car12playDriveSfxEj+0x36>
  33a180:	1c20      	adds	r0, r4, #0
  33a182:	1c31      	adds	r1, r6, #0
  33a184:	f00b fcf0 	bl	345b68 <_ZN7Vehicle18_adjustEnginePitchEj>
  33a188:	e78b      	b.n	33a0a2 <_ZN3Car12playDriveSfxEj+0x36>
  33a18a:	1c20      	adds	r0, r4, #0
  33a18c:	f00c f9dc 	bl	346548 <_ZNK7Vehicle20isCompletelyGroundedEv>
  33a190:	2701      	movs	r7, #1
  33a192:	2800      	cmp	r0, #0
  33a194:	d193      	bne.n	33a0be <_ZN3Car12playDriveSfxEj+0x52>
  33a196:	e791      	b.n	33a0bc <_ZN3Car12playDriveSfxEj+0x50>
  33a198:	2389      	movs	r3, #137
  33a19a:	009b      	lsls	r3, r3, #2
  33a19c:	5ce3      	ldrb	r3, [r4, r3]
  33a19e:	2b00      	cmp	r3, #0
  33a1a0:	d0eb      	beq.n	33a17a <_ZN3Car12playDriveSfxEj+0x10e>
  33a1a2:	e7cb      	b.n	33a13c <_ZN3Car12playDriveSfxEj+0xd0>
  33a1a4:	2700      	movs	r7, #0
  33a1a6:	e7ad      	b.n	33a104 <_ZN3Car12playDriveSfxEj+0x98>
  33a1a8:	2d00      	cmp	r5, #0
  33a1aa:	d02b      	beq.n	33a204 <_ZN3Car12playDriveSfxEj+0x198>
  33a1ac:	2389      	movs	r3, #137
  33a1ae:	009b      	lsls	r3, r3, #2
  33a1b0:	5ce3      	ldrb	r3, [r4, r3]
  33a1b2:	2b00      	cmp	r3, #0
  33a1b4:	d091      	beq.n	33a0da <_ZN3Car12playDriveSfxEj+0x6e>
  33a1b6:	23e4      	movs	r3, #228
  33a1b8:	009b      	lsls	r3, r3, #2
  33a1ba:	5ce2      	ldrb	r2, [r4, r3]
  33a1bc:	2a00      	cmp	r2, #0
  33a1be:	d18c      	bne.n	33a0da <_ZN3Car12playDriveSfxEj+0x6e>
  33a1c0:	2201      	movs	r2, #1
  33a1c2:	54e2      	strb	r2, [r4, r3]
  33a1c4:	f74a feea 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33a1c8:	2201      	movs	r2, #1
  33a1ca:	4927      	ldr	r1, [pc, #156]	(33a268 <_ZN3Car12playDriveSfxEj+0x1fc>)
  33a1cc:	4252      	negs	r2, r2
  33a1ce:	4b28      	ldr	r3, [pc, #160]	(33a270 <_ZN3Car12playDriveSfxEj+0x204>)
  33a1d0:	f035 fa3e 	bl	36f650 <_ZN12SoundManager4stopEiif>
  33a1d4:	e781      	b.n	33a0da <_ZN3Car12playDriveSfxEj+0x6e>
  33a1d6:	2d00      	cmp	r5, #0
  33a1d8:	d02a      	beq.n	33a230 <_ZN3Car12playDriveSfxEj+0x1c4>
  33a1da:	2389      	movs	r3, #137
  33a1dc:	009b      	lsls	r3, r3, #2
  33a1de:	5ce3      	ldrb	r3, [r4, r3]
  33a1e0:	2b00      	cmp	r3, #0
  33a1e2:	d09d      	beq.n	33a120 <_ZN3Car12playDriveSfxEj+0xb4>
  33a1e4:	4b21      	ldr	r3, [pc, #132]	(33a26c <_ZN3Car12playDriveSfxEj+0x200>)
  33a1e6:	5ce2      	ldrb	r2, [r4, r3]
  33a1e8:	2a00      	cmp	r2, #0
  33a1ea:	d199      	bne.n	33a120 <_ZN3Car12playDriveSfxEj+0xb4>
  33a1ec:	2201      	movs	r2, #1
  33a1ee:	54e2      	strb	r2, [r4, r3]
  33a1f0:	f74a fed4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33a1f4:	218d      	movs	r1, #141
  33a1f6:	2201      	movs	r2, #1
  33a1f8:	0049      	lsls	r1, r1, #1
  33a1fa:	4252      	negs	r2, r2
  33a1fc:	4b1c      	ldr	r3, [pc, #112]	(33a270 <_ZN3Car12playDriveSfxEj+0x204>)
  33a1fe:	f035 fa27 	bl	36f650 <_ZN12SoundManager4stopEiif>
  33a202:	e78d      	b.n	33a120 <_ZN3Car12playDriveSfxEj+0xb4>
  33a204:	f74a feca 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33a208:	279f      	movs	r7, #159
  33a20a:	23fe      	movs	r3, #254
  33a20c:	2201      	movs	r2, #1
  33a20e:	059b      	lsls	r3, r3, #22
  33a210:	00bf      	lsls	r7, r7, #2
  33a212:	55c2      	strb	r2, [r0, r7]
  33a214:	4680      	mov	r8, r0
  33a216:	9300      	str	r3, [sp, #0]
  33a218:	9202      	str	r2, [sp, #8]
  33a21a:	9303      	str	r3, [sp, #12]
  33a21c:	2200      	movs	r2, #0
  33a21e:	4912      	ldr	r1, [pc, #72]	(33a268 <_ZN3Car12playDriveSfxEj+0x1fc>)
  33a220:	2301      	movs	r3, #1
  33a222:	9501      	str	r5, [sp, #4]
  33a224:	9504      	str	r5, [sp, #16]
  33a226:	f036 f997 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  33a22a:	4642      	mov	r2, r8
  33a22c:	55d5      	strb	r5, [r2, r7]
  33a22e:	e754      	b.n	33a0da <_ZN3Car12playDriveSfxEj+0x6e>
  33a230:	f74a feb4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33a234:	279f      	movs	r7, #159
  33a236:	23fe      	movs	r3, #254
  33a238:	2201      	movs	r2, #1
  33a23a:	059b      	lsls	r3, r3, #22
  33a23c:	00bf      	lsls	r7, r7, #2
  33a23e:	218d      	movs	r1, #141
  33a240:	55c2      	strb	r2, [r0, r7]
  33a242:	4680      	mov	r8, r0
  33a244:	9300      	str	r3, [sp, #0]
  33a246:	9202      	str	r2, [sp, #8]
  33a248:	9303      	str	r3, [sp, #12]
  33a24a:	2200      	movs	r2, #0
  33a24c:	0049      	lsls	r1, r1, #1
  33a24e:	2301      	movs	r3, #1
  33a250:	9501      	str	r5, [sp, #4]
  33a252:	9504      	str	r5, [sp, #16]
  33a254:	f036 f980 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  33a258:	4642      	mov	r2, r8
  33a25a:	55d5      	strb	r5, [r2, r7]
  33a25c:	e760      	b.n	33a120 <_ZN3Car12playDriveSfxEj+0xb4>
  33a25e:	46c0      	nop			(mov r8, r8)
  33a260:	00339b06 	.word	0x00339b06
  33a264:	00002844 	.word	0x00002844
  33a268:	0000012b 	.word	0x0000012b
  33a26c:	00000391 	.word	0x00000391
  33a270:	43fa0000 	.word	0x43fa0000
