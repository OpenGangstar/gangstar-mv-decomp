/* _ZN9Character12resetTurningEb
 * Character::resetTurning(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56486
 * Address: 0x0030d299  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56486
 * Status: analysis listing
 */

0030d298 <_ZN9Character12resetTurningEb>:
  30d298:	b5f0      	push	{r4, r5, r6, r7, lr}
  30d29a:	465f      	mov	r7, fp
  30d29c:	4656      	mov	r6, sl
  30d29e:	464d      	mov	r5, r9
  30d2a0:	4644      	mov	r4, r8
  30d2a2:	b4f0      	push	{r4, r5, r6, r7}
  30d2a4:	b08f      	sub	sp, #60
  30d2a6:	1c04      	adds	r4, r0, #0
  30d2a8:	2900      	cmp	r1, #0
  30d2aa:	d04d      	beq.n	30d348 <_ZN9Character12resetTurningEb+0xb0>
  30d2ac:	4b34      	ldr	r3, [pc, #208]	(30d380 <_ZN9Character12resetTurningEb+0xe8>)
  30d2ae:	2500      	movs	r5, #0
  30d2b0:	27fe      	movs	r7, #254
  30d2b2:	58c3      	ldr	r3, [r0, r3]
  30d2b4:	ae01      	add	r6, sp, #4
  30d2b6:	1c29      	adds	r1, r5, #0
  30d2b8:	469a      	mov	sl, r3
  30d2ba:	23cb      	movs	r3, #203
  30d2bc:	00db      	lsls	r3, r3, #3
  30d2be:	58c3      	ldr	r3, [r0, r3]
  30d2c0:	05bf      	lsls	r7, r7, #22
  30d2c2:	4699      	mov	r9, r3
  30d2c4:	4b2f      	ldr	r3, [pc, #188]	(30d384 <_ZN9Character12resetTurningEb+0xec>)
  30d2c6:	58c3      	ldr	r3, [r0, r3]
  30d2c8:	2080      	movs	r0, #128
  30d2ca:	0600      	lsls	r0, r0, #24
  30d2cc:	18c0      	adds	r0, r0, r3
  30d2ce:	4683      	mov	fp, r0
  30d2d0:	4650      	mov	r0, sl
  30d2d2:	9501      	str	r5, [sp, #4]
  30d2d4:	6075      	str	r5, [r6, #4]
  30d2d6:	60b5      	str	r5, [r6, #8]
  30d2d8:	60f7      	str	r7, [r6, #12]
  30d2da:	f771 ef58 	blx	27f18c <_stack+0x1ff18c>
  30d2de:	1c01      	adds	r1, r0, #0
  30d2e0:	4648      	mov	r0, r9
  30d2e2:	f771 ee7c 	blx	27efdc <_stack+0x1fefdc>
  30d2e6:	1c29      	adds	r1, r5, #0
  30d2e8:	4680      	mov	r8, r0
  30d2ea:	4658      	mov	r0, fp
  30d2ec:	f771 ef4e 	blx	27f18c <_stack+0x1ff18c>
  30d2f0:	1c01      	adds	r1, r0, #0
  30d2f2:	4640      	mov	r0, r8
  30d2f4:	f771 ee72 	blx	27efdc <_stack+0x1fefdc>
  30d2f8:	4a23      	ldr	r2, [pc, #140]	(30d388 <_ZN9Character12resetTurningEb+0xf0>)
  30d2fa:	1c11      	adds	r1, r2, #0
  30d2fc:	4690      	mov	r8, r2
  30d2fe:	f771 ed66 	blx	27edcc <_stack+0x1fedcc>
  30d302:	2800      	cmp	r0, #0
  30d304:	d132      	bne.n	30d36c <_ZN9Character12resetTurningEb+0xd4>
  30d306:	4650      	mov	r0, sl
  30d308:	9005      	str	r0, [sp, #20]
  30d30a:	2080      	movs	r0, #128
  30d30c:	a908      	add	r1, sp, #32
  30d30e:	4643      	mov	r3, r8
  30d310:	0600      	lsls	r0, r0, #24
  30d312:	604b      	str	r3, [r1, #4]
  30d314:	1c03      	adds	r3, r0, #0
  30d316:	aa05      	add	r2, sp, #20
  30d318:	444b      	add	r3, r9
  30d31a:	6053      	str	r3, [r2, #4]
  30d31c:	465b      	mov	r3, fp
  30d31e:	608d      	str	r5, [r1, #8]
  30d320:	6093      	str	r3, [r2, #8]
  30d322:	1c30      	adds	r0, r6, #0
  30d324:	9508      	str	r5, [sp, #32]
  30d326:	f79b fb27 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  30d32a:	1c30      	adds	r0, r6, #0
  30d32c:	f782 fd54 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  30d330:	6920      	ldr	r0, [r4, #16]
  30d332:	239c      	movs	r3, #156
  30d334:	1c31      	adds	r1, r6, #0
  30d336:	6802      	ldr	r2, [r0, #0]
  30d338:	58d3      	ldr	r3, [r2, r3]
  30d33a:	4798      	blx	r3
  30d33c:	6920      	ldr	r0, [r4, #16]
  30d33e:	23b8      	movs	r3, #184
  30d340:	2100      	movs	r1, #0
  30d342:	6802      	ldr	r2, [r0, #0]
  30d344:	58d3      	ldr	r3, [r2, r3]
  30d346:	4798      	blx	r3
  30d348:	4b10      	ldr	r3, [pc, #64]	(30d38c <_ZN9Character12resetTurningEb+0xf4>)
  30d34a:	2200      	movs	r2, #0
  30d34c:	b00f      	add	sp, #60
  30d34e:	54e2      	strb	r2, [r4, r3]
  30d350:	4a0b      	ldr	r2, [pc, #44]	(30d380 <_ZN9Character12resetTurningEb+0xe8>)
  30d352:	2300      	movs	r3, #0
  30d354:	50a3      	str	r3, [r4, r2]
  30d356:	22cb      	movs	r2, #203
  30d358:	00d2      	lsls	r2, r2, #3
  30d35a:	50a3      	str	r3, [r4, r2]
  30d35c:	4a09      	ldr	r2, [pc, #36]	(30d384 <_ZN9Character12resetTurningEb+0xec>)
  30d35e:	50a3      	str	r3, [r4, r2]
  30d360:	bc3c      	pop	{r2, r3, r4, r5}
  30d362:	4690      	mov	r8, r2
  30d364:	4699      	mov	r9, r3
  30d366:	46a2      	mov	sl, r4
  30d368:	46ab      	mov	fp, r5
  30d36a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30d36c:	aa0b      	add	r2, sp, #44
  30d36e:	6055      	str	r5, [r2, #4]
  30d370:	6097      	str	r7, [r2, #8]
  30d372:	1c30      	adds	r0, r6, #0
  30d374:	4906      	ldr	r1, [pc, #24]	(30d390 <_ZN9Character12resetTurningEb+0xf8>)
  30d376:	950b      	str	r5, [sp, #44]
  30d378:	f797 fe84 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  30d37c:	e7d5      	b.n	30d32a <_ZN9Character12resetTurningEb+0x92>
  30d37e:	46c0      	nop			(mov r8, r8)
  30d380:	00000654 	.word	0x00000654
  30d384:	0000065c 	.word	0x0000065c
  30d388:	bf800000 	.word	0xbf800000
  30d38c:	00000664 	.word	0x00000664
  30d390:	40490fdb 	.word	0x40490fdb
