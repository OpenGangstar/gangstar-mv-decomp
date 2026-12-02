/* _ZN9SoundFade13InitFadeGainsEi
 * SoundFade::InitFadeGains(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53180
 * Address: 0x0036b359  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundFade
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53180
 * Status: analysis listing
 */

0036b358 <_ZN9SoundFade13InitFadeGainsEi>:
  36b358:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36b35a:	465f      	mov	r7, fp
  36b35c:	4656      	mov	r6, sl
  36b35e:	464d      	mov	r5, r9
  36b360:	4644      	mov	r4, r8
  36b362:	b4f0      	push	{r4, r5, r6, r7}
  36b364:	4a22      	ldr	r2, [pc, #136]	(36b3f0 <_ZN9SoundFade13InitFadeGainsEi+0x98>)
  36b366:	4b23      	ldr	r3, [pc, #140]	(36b3f4 <_ZN9SoundFade13InitFadeGainsEi+0x9c>)
  36b368:	4690      	mov	r8, r2
  36b36a:	44f8      	add	r8, pc
  36b36c:	4642      	mov	r2, r8
  36b36e:	58d3      	ldr	r3, [r2, r3]
  36b370:	6018      	str	r0, [r3, #0]
  36b372:	1c83      	adds	r3, r0, #2
  36b374:	3001      	adds	r0, #1
  36b376:	469a      	mov	sl, r3
  36b378:	f713 ed0a 	blx	27ed90 <_stack+0x1fed90>
  36b37c:	1c01      	adds	r1, r0, #0
  36b37e:	481e      	ldr	r0, [pc, #120]	(36b3f8 <_ZN9SoundFade13InitFadeGainsEi+0xa0>)
  36b380:	f713 ee98 	blx	27f0b4 <_stack+0x1ff0b4>
  36b384:	491d      	ldr	r1, [pc, #116]	(36b3fc <_ZN9SoundFade13InitFadeGainsEi+0xa4>)
  36b386:	4652      	mov	r2, sl
  36b388:	2302      	movs	r3, #2
  36b38a:	4683      	mov	fp, r0
  36b38c:	4441      	add	r1, r8
  36b38e:	0090      	lsls	r0, r2, #2
  36b390:	4a1b      	ldr	r2, [pc, #108]	(36b400 <_ZN9SoundFade13InitFadeGainsEi+0xa8>)
  36b392:	f716 f8c5 	bl	281520 <_Z11CustomAllocjPKcii>
  36b396:	4b1b      	ldr	r3, [pc, #108]	(36b404 <_ZN9SoundFade13InitFadeGainsEi+0xac>)
  36b398:	4642      	mov	r2, r8
  36b39a:	1c06      	adds	r6, r0, #0
  36b39c:	4699      	mov	r9, r3
  36b39e:	444a      	add	r2, r9
  36b3a0:	6813      	ldr	r3, [r2, #0]
  36b3a2:	6018      	str	r0, [r3, #0]
  36b3a4:	4653      	mov	r3, sl
  36b3a6:	2b00      	cmp	r3, #0
  36b3a8:	dd1b      	ble.n	36b3e2 <_ZN9SoundFade13InitFadeGainsEi+0x8a>
  36b3aa:	4817      	ldr	r0, [pc, #92]	(36b408 <_ZN9SoundFade13InitFadeGainsEi+0xb0>)
  36b3ac:	2400      	movs	r4, #0
  36b3ae:	4d17      	ldr	r5, [pc, #92]	(36b40c <_ZN9SoundFade13InitFadeGainsEi+0xb4>)
  36b3b0:	e00a      	b.n	36b3c8 <_ZN9SoundFade13InitFadeGainsEi+0x70>
  36b3b2:	1c28      	adds	r0, r5, #0
  36b3b4:	4659      	mov	r1, fp
  36b3b6:	f713 ee12 	blx	27efdc <_stack+0x1fefdc>
  36b3ba:	4642      	mov	r2, r8
  36b3bc:	444a      	add	r2, r9
  36b3be:	6813      	ldr	r3, [r2, #0]
  36b3c0:	1c05      	adds	r5, r0, #0
  36b3c2:	681e      	ldr	r6, [r3, #0]
  36b3c4:	f713 edaa 	blx	27ef1c <_stack+0x1fef1c>
  36b3c8:	21fe      	movs	r1, #254
  36b3ca:	0589      	lsls	r1, r1, #22
  36b3cc:	f713 ee06 	blx	27efdc <_stack+0x1fefdc>
  36b3d0:	21fc      	movs	r1, #252
  36b3d2:	0589      	lsls	r1, r1, #22
  36b3d4:	f713 eeda 	blx	27f18c <_stack+0x1ff18c>
  36b3d8:	00a7      	lsls	r7, r4, #2
  36b3da:	3401      	adds	r4, #1
  36b3dc:	51b8      	str	r0, [r7, r6]
  36b3de:	4554      	cmp	r4, sl
  36b3e0:	d1e7      	bne.n	36b3b2 <_ZN9SoundFade13InitFadeGainsEi+0x5a>
  36b3e2:	bc3c      	pop	{r2, r3, r4, r5}
  36b3e4:	4690      	mov	r8, r2
  36b3e6:	4699      	mov	r9, r3
  36b3e8:	46a2      	mov	sl, r4
  36b3ea:	46ab      	mov	fp, r5
  36b3ec:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36b3ee:	46c0      	nop			(mov r8, r8)
  36b3f0:	0030881a 	.word	0x0030881a
  36b3f4:	00000b14 	.word	0x00000b14
  36b3f8:	40490fdb 	.word	0x40490fdb
  36b3fc:	fff514b8 	.word	0xfff514b8
  36b400:	00000107 	.word	0x00000107
  36b404:	00001fbc 	.word	0x00001fbc
  36b408:	bf800000 	.word	0xbf800000
  36b40c:	bfc90fdb 	.word	0xbfc90fdb
