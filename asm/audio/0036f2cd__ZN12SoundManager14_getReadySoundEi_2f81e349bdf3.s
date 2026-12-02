/* _ZN12SoundManager14_getReadySoundEi
 * SoundManager::_getReadySound(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60781
 * Address: 0x0036f2cd  Size: 0x114
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60781
 * Status: analysis listing
 */

0036f2cc <_ZN12SoundManager14_getReadySoundEi>:
  36f2cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  36f2ce:	465f      	mov	r7, fp
  36f2d0:	4656      	mov	r6, sl
  36f2d2:	464d      	mov	r5, r9
  36f2d4:	4644      	mov	r4, r8
  36f2d6:	b4f0      	push	{r4, r5, r6, r7}
  36f2d8:	4a3d      	ldr	r2, [pc, #244]	(36f3d0 <_ZN12SoundManager14_getReadySoundEi+0x104>)
  36f2da:	b099      	sub	sp, #100
  36f2dc:	4688      	mov	r8, r1
  36f2de:	447a      	add	r2, pc
  36f2e0:	2194      	movs	r1, #148
  36f2e2:	9201      	str	r2, [sp, #4]
  36f2e4:	4647      	mov	r7, r8
  36f2e6:	0089      	lsls	r1, r1, #2
  36f2e8:	5843      	ldr	r3, [r0, r1]
  36f2ea:	00fa      	lsls	r2, r7, #3
  36f2ec:	1bd2      	subs	r2, r2, r7
  36f2ee:	00d2      	lsls	r2, r2, #3
  36f2f0:	189b      	adds	r3, r3, r2
  36f2f2:	013f      	lsls	r7, r7, #4
  36f2f4:	685c      	ldr	r4, [r3, #4]
  36f2f6:	1c05      	adds	r5, r0, #0
  36f2f8:	46ba      	mov	sl, r7
  36f2fa:	2000      	movs	r0, #0
  36f2fc:	2759      	movs	r7, #89
  36f2fe:	4684      	mov	ip, r0
  36f300:	4683      	mov	fp, r0
  36f302:	46b9      	mov	r9, r7
  36f304:	3401      	adds	r4, #1
  36f306:	605c      	str	r4, [r3, #4]
  36f308:	586b      	ldr	r3, [r5, r1]
  36f30a:	189b      	adds	r3, r3, r2
  36f30c:	685c      	ldr	r4, [r3, #4]
  36f30e:	2c03      	cmp	r4, #3
  36f310:	dd04      	ble.n	36f31c <_ZN12SoundManager14_getReadySoundEi+0x50>
  36f312:	4658      	mov	r0, fp
  36f314:	6058      	str	r0, [r3, #4]
  36f316:	586b      	ldr	r3, [r5, r1]
  36f318:	189b      	adds	r3, r3, r2
  36f31a:	685c      	ldr	r4, [r3, #4]
  36f31c:	69e8      	ldr	r0, [r5, #28]
  36f31e:	00a6      	lsls	r6, r4, #2
  36f320:	4657      	mov	r7, sl
  36f322:	1980      	adds	r0, r0, r6
  36f324:	59c0      	ldr	r0, [r0, r7]
  36f326:	2800      	cmp	r0, #0
  36f328:	d017      	beq.n	36f35a <_ZN12SoundManager14_getReadySoundEi+0x8e>
  36f32a:	464f      	mov	r7, r9
  36f32c:	5dc6      	ldrb	r6, [r0, r7]
  36f32e:	2e00      	cmp	r6, #0
  36f330:	d00b      	beq.n	36f34a <_ZN12SoundManager14_getReadySoundEi+0x7e>
  36f332:	6803      	ldr	r3, [r0, #0]
  36f334:	2100      	movs	r1, #0
  36f336:	68db      	ldr	r3, [r3, #12]
  36f338:	4798      	blx	r3
  36f33a:	b019      	add	sp, #100
  36f33c:	1c20      	adds	r0, r4, #0
  36f33e:	bc3c      	pop	{r2, r3, r4, r5}
  36f340:	4690      	mov	r8, r2
  36f342:	4699      	mov	r9, r3
  36f344:	46a2      	mov	sl, r4
  36f346:	46ab      	mov	fp, r5
  36f348:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36f34a:	2701      	movs	r7, #1
  36f34c:	44bc      	add	ip, r7
  36f34e:	4660      	mov	r0, ip
  36f350:	2804      	cmp	r0, #4
  36f352:	d1d7      	bne.n	36f304 <_ZN12SoundManager14_getReadySoundEi+0x38>
  36f354:	2401      	movs	r4, #1
  36f356:	4264      	negs	r4, r4
  36f358:	e7ef      	b.n	36f33a <_ZN12SoundManager14_getReadySoundEi+0x6e>
  36f35a:	f1da f849 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36f35e:	aa0e      	add	r2, sp, #56
  36f360:	1c10      	adds	r0, r2, #0
  36f362:	2300      	movs	r3, #0
  36f364:	4691      	mov	r9, r2
  36f366:	1c29      	adds	r1, r5, #0
  36f368:	4642      	mov	r2, r8
  36f36a:	f7ff fefd 	bl	36f168 <_ZN12SoundManager14_getDataHandleEib>
  36f36e:	6a6b      	ldr	r3, [r5, #36]
  36f370:	2b00      	cmp	r3, #0
  36f372:	d021      	beq.n	36f3b8 <_ZN12SoundManager14_getReadySoundEi+0xec>
  36f374:	1e5a      	subs	r2, r3, #1
  36f376:	3309      	adds	r3, #9
  36f378:	009b      	lsls	r3, r3, #2
  36f37a:	595f      	ldr	r7, [r3, r5]
  36f37c:	626a      	str	r2, [r5, #36]
  36f37e:	aa04      	add	r2, sp, #16
  36f380:	1c10      	adds	r0, r2, #0
  36f382:	4649      	mov	r1, r9
  36f384:	4693      	mov	fp, r2
  36f386:	f1dd fac7 	bl	54c918 <_ZN3vox10DataHandleC1ERKS0_>
  36f38a:	9801      	ldr	r0, [sp, #4]
  36f38c:	4b11      	ldr	r3, [pc, #68]	(36f3d4 <_ZN12SoundManager14_getReadySoundEi+0x108>)
  36f38e:	4641      	mov	r1, r8
  36f390:	58c3      	ldr	r3, [r0, r3]
  36f392:	6818      	ldr	r0, [r3, #0]
  36f394:	f712 fab6 	bl	281904 <_ZN11FileManager11_GetDvdNameEi>
  36f398:	4659      	mov	r1, fp
  36f39a:	1c02      	adds	r2, r0, #0
  36f39c:	1c38      	adds	r0, r7, #0
  36f39e:	f7fe fae9 	bl	36d974 <_ZN6CSound4InitEN3vox10DataHandleEPKc>
  36f3a2:	4658      	mov	r0, fp
  36f3a4:	f1de fd5e 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36f3a8:	69eb      	ldr	r3, [r5, #28]
  36f3aa:	4652      	mov	r2, sl
  36f3ac:	4648      	mov	r0, r9
  36f3ae:	199e      	adds	r6, r3, r6
  36f3b0:	50b7      	str	r7, [r6, r2]
  36f3b2:	f1de fd57 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36f3b6:	e7c0      	b.n	36f33a <_ZN12SoundManager14_getReadySoundEi+0x6e>
  36f3b8:	9801      	ldr	r0, [sp, #4]
  36f3ba:	4907      	ldr	r1, [pc, #28]	(36f3d8 <_ZN12SoundManager14_getReadySoundEi+0x10c>)
  36f3bc:	4a07      	ldr	r2, [pc, #28]	(36f3dc <_ZN12SoundManager14_getReadySoundEi+0x110>)
  36f3be:	2301      	movs	r3, #1
  36f3c0:	1841      	adds	r1, r0, r1
  36f3c2:	2080      	movs	r0, #128
  36f3c4:	f712 f8ac 	bl	281520 <_Z11CustomAllocjPKcii>
  36f3c8:	1c07      	adds	r7, r0, #0
  36f3ca:	f7fe f8a5 	bl	36d518 <_ZN6CSoundC1Ev>
  36f3ce:	e7d6      	b.n	36f37e <_ZN12SoundManager14_getReadySoundEi+0xb2>
  36f3d0:	003048a6 	.word	0x003048a6
  36f3d4:	00002900 	.word	0x00002900
  36f3d8:	fff51844 	.word	0xfff51844
  36f3dc:	000021e3 	.word	0x000021e3
