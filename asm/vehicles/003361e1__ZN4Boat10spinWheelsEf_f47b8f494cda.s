/* _ZN4Boat10spinWheelsEf
 * Boat::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64346
 * Address: 0x003361e1  Size: 0x11c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64346
 * Status: analysis listing
 */

003361e0 <_ZN4Boat10spinWheelsEf>:
  3361e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3361e2:	4657      	mov	r7, sl
  3361e4:	4646      	mov	r6, r8
  3361e6:	b4c0      	push	{r6, r7}
  3361e8:	4b40      	ldr	r3, [pc, #256]	(3362ec <_ZN4Boat10spinWheelsEf+0x10c>)
  3361ea:	b089      	sub	sp, #36
  3361ec:	1c04      	adds	r4, r0, #0
  3361ee:	58c3      	ldr	r3, [r0, r3]
  3361f0:	1c0e      	adds	r6, r1, #0
  3361f2:	2b00      	cmp	r3, #0
  3361f4:	d004      	beq.n	336200 <_ZN4Boat10spinWheelsEf+0x20>
  3361f6:	2589      	movs	r5, #137
  3361f8:	00ed      	lsls	r5, r5, #3
  3361fa:	5943      	ldr	r3, [r0, r5]
  3361fc:	2b00      	cmp	r3, #0
  3361fe:	d104      	bne.n	33620a <_ZN4Boat10spinWheelsEf+0x2a>
  336200:	b009      	add	sp, #36
  336202:	bc0c      	pop	{r2, r3}
  336204:	4690      	mov	r8, r2
  336206:	469a      	mov	sl, r3
  336208:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33620a:	f74e fec7 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  33620e:	5963      	ldr	r3, [r4, r5]
  336210:	2b01      	cmp	r3, #1
  336212:	d049      	beq.n	3362a8 <_ZN4Boat10spinWheelsEf+0xc8>
  336214:	2b03      	cmp	r3, #3
  336216:	d024      	beq.n	336262 <_ZN4Boat10spinWheelsEf+0x82>
  336218:	4b35      	ldr	r3, [pc, #212]	(3362f0 <_ZN4Boat10spinWheelsEf+0x110>)
  33621a:	58e7      	ldr	r7, [r4, r3]
  33621c:	1c39      	adds	r1, r7, #0
  33621e:	1c30      	adds	r0, r6, #0
  336220:	f748 efb4 	blx	27f18c <_stack+0x1ff18c>
  336224:	25f6      	movs	r5, #246
  336226:	00ad      	lsls	r5, r5, #2
  336228:	1c01      	adds	r1, r0, #0
  33622a:	5960      	ldr	r0, [r4, r5]
  33622c:	f748 eed6 	blx	27efdc <_stack+0x1fefdc>
  336230:	5160      	str	r0, [r4, r5]
  336232:	1c01      	adds	r1, r0, #0
  336234:	20fe      	movs	r0, #254
  336236:	2300      	movs	r3, #0
  336238:	ad01      	add	r5, sp, #4
  33623a:	aa05      	add	r2, sp, #20
  33623c:	0580      	lsls	r0, r0, #22
  33623e:	606b      	str	r3, [r5, #4]
  336240:	60ab      	str	r3, [r5, #8]
  336242:	60e8      	str	r0, [r5, #12]
  336244:	9301      	str	r3, [sp, #4]
  336246:	6050      	str	r0, [r2, #4]
  336248:	6093      	str	r3, [r2, #8]
  33624a:	1c28      	adds	r0, r5, #0
  33624c:	9305      	str	r3, [sp, #20]
  33624e:	f76e ff19 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  336252:	4b26      	ldr	r3, [pc, #152]	(3362ec <_ZN4Boat10spinWheelsEf+0x10c>)
  336254:	1c29      	adds	r1, r5, #0
  336256:	58e0      	ldr	r0, [r4, r3]
  336258:	239c      	movs	r3, #156
  33625a:	6802      	ldr	r2, [r0, #0]
  33625c:	58d3      	ldr	r3, [r2, r3]
  33625e:	4798      	blx	r3
  336260:	e7ce      	b.n	336200 <_ZN4Boat10spinWheelsEf+0x20>
  336262:	4a23      	ldr	r2, [pc, #140]	(3362f0 <_ZN4Boat10spinWheelsEf+0x110>)
  336264:	4923      	ldr	r1, [pc, #140]	(3362f4 <_ZN4Boat10spinWheelsEf+0x114>)
  336266:	1c30      	adds	r0, r6, #0
  336268:	4690      	mov	r8, r2
  33626a:	f748 ef24 	blx	27f0b4 <_stack+0x1ff0b4>
  33626e:	4b22      	ldr	r3, [pc, #136]	(3362f8 <_ZN4Boat10spinWheelsEf+0x118>)
  336270:	58e1      	ldr	r1, [r4, r3]
  336272:	f748 ef8c 	blx	27f18c <_stack+0x1ff18c>
  336276:	21bf      	movs	r1, #191
  336278:	0609      	lsls	r1, r1, #24
  33627a:	f748 ef88 	blx	27f18c <_stack+0x1ff18c>
  33627e:	4643      	mov	r3, r8
  336280:	58e1      	ldr	r1, [r4, r3]
  336282:	f748 eeac 	blx	27efdc <_stack+0x1fefdc>
  336286:	2300      	movs	r3, #0
  336288:	4642      	mov	r2, r8
  33628a:	50a0      	str	r0, [r4, r2]
  33628c:	1c19      	adds	r1, r3, #0
  33628e:	1c07      	adds	r7, r0, #0
  336290:	469a      	mov	sl, r3
  336292:	f748 ed9c 	blx	27edcc <_stack+0x1fedcc>
  336296:	2800      	cmp	r0, #0
  336298:	d0c0      	beq.n	33621c <_ZN4Boat10spinWheelsEf+0x3c>
  33629a:	4653      	mov	r3, sl
  33629c:	4642      	mov	r2, r8
  33629e:	50a3      	str	r3, [r4, r2]
  3362a0:	2300      	movs	r3, #0
  3362a2:	5163      	str	r3, [r4, r5]
  3362a4:	4657      	mov	r7, sl
  3362a6:	e7b9      	b.n	33621c <_ZN4Boat10spinWheelsEf+0x3c>
  3362a8:	4f13      	ldr	r7, [pc, #76]	(3362f8 <_ZN4Boat10spinWheelsEf+0x118>)
  3362aa:	4a11      	ldr	r2, [pc, #68]	(3362f0 <_ZN4Boat10spinWheelsEf+0x110>)
  3362ac:	1c30      	adds	r0, r6, #0
  3362ae:	59e1      	ldr	r1, [r4, r7]
  3362b0:	4692      	mov	sl, r2
  3362b2:	f748 ef6c 	blx	27f18c <_stack+0x1ff18c>
  3362b6:	490f      	ldr	r1, [pc, #60]	(3362f4 <_ZN4Boat10spinWheelsEf+0x114>)
  3362b8:	f748 eefc 	blx	27f0b4 <_stack+0x1ff0b4>
  3362bc:	21fc      	movs	r1, #252
  3362be:	0589      	lsls	r1, r1, #22
  3362c0:	f748 ef64 	blx	27f18c <_stack+0x1ff18c>
  3362c4:	4653      	mov	r3, sl
  3362c6:	58e1      	ldr	r1, [r4, r3]
  3362c8:	f748 ee88 	blx	27efdc <_stack+0x1fefdc>
  3362cc:	59e7      	ldr	r7, [r4, r7]
  3362ce:	4652      	mov	r2, sl
  3362d0:	50a0      	str	r0, [r4, r2]
  3362d2:	1c39      	adds	r1, r7, #0
  3362d4:	4680      	mov	r8, r0
  3362d6:	f748 eb52 	blx	27e97c <_stack+0x1fe97c>
  3362da:	2800      	cmp	r0, #0
  3362dc:	d101      	bne.n	3362e2 <_ZN4Boat10spinWheelsEf+0x102>
  3362de:	4647      	mov	r7, r8
  3362e0:	e79c      	b.n	33621c <_ZN4Boat10spinWheelsEf+0x3c>
  3362e2:	4653      	mov	r3, sl
  3362e4:	50e7      	str	r7, [r4, r3]
  3362e6:	2302      	movs	r3, #2
  3362e8:	5163      	str	r3, [r4, r5]
  3362ea:	e797      	b.n	33621c <_ZN4Boat10spinWheelsEf+0x3c>
  3362ec:	00000424 	.word	0x00000424
  3362f0:	0000044c 	.word	0x0000044c
  3362f4:	447a0000 	.word	0x447a0000
  3362f8:	00000444 	.word	0x00000444
