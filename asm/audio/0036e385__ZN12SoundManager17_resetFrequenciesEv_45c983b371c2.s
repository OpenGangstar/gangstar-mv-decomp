/* _ZN12SoundManager17_resetFrequenciesEv
 * SoundManager::_resetFrequencies()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71185
 * Address: 0x0036e385  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71185
 * Status: analysis listing
 */

0036e384 <_ZN12SoundManager17_resetFrequenciesEv>:
  36e384:	b5f0      	push	{r4, r5, r6, r7, lr}
  36e386:	4657      	mov	r7, sl
  36e388:	4646      	mov	r6, r8
  36e38a:	b4c0      	push	{r6, r7}
  36e38c:	4924      	ldr	r1, [pc, #144]	(36e420 <_ZN12SoundManager17_resetFrequenciesEv+0x9c>)
  36e38e:	4a25      	ldr	r2, [pc, #148]	(36e424 <_ZN12SoundManager17_resetFrequenciesEv+0xa0>)
  36e390:	468a      	mov	sl, r1
  36e392:	44fa      	add	sl, pc
  36e394:	4694      	mov	ip, r2
  36e396:	4653      	mov	r3, sl
  36e398:	4463      	add	r3, ip
  36e39a:	681a      	ldr	r2, [r3, #0]
  36e39c:	2100      	movs	r1, #0
  36e39e:	6815      	ldr	r5, [r2, #0]
  36e3a0:	2200      	movs	r2, #0
  36e3a2:	2d00      	cmp	r5, #0
  36e3a4:	dd09      	ble.n	36e3ba <_ZN12SoundManager17_resetFrequenciesEv+0x36>
  36e3a6:	2692      	movs	r6, #146
  36e3a8:	00b6      	lsls	r6, r6, #2
  36e3aa:	2700      	movs	r7, #0
  36e3ac:	5981      	ldr	r1, [r0, r6]
  36e3ae:	0094      	lsls	r4, r2, #2
  36e3b0:	3201      	adds	r2, #1
  36e3b2:	5067      	str	r7, [r4, r1]
  36e3b4:	42aa      	cmp	r2, r5
  36e3b6:	d1f9      	bne.n	36e3ac <_ZN12SoundManager17_resetFrequenciesEv+0x28>
  36e3b8:	1c29      	adds	r1, r5, #0
  36e3ba:	4654      	mov	r4, sl
  36e3bc:	4464      	add	r4, ip
  36e3be:	6822      	ldr	r2, [r4, #0]
  36e3c0:	6856      	ldr	r6, [r2, #4]
  36e3c2:	19ae      	adds	r6, r5, r6
  36e3c4:	428e      	cmp	r6, r1
  36e3c6:	dd10      	ble.n	36e3ea <_ZN12SoundManager17_resetFrequenciesEv+0x66>
  36e3c8:	2792      	movs	r7, #146
  36e3ca:	2501      	movs	r5, #1
  36e3cc:	008c      	lsls	r4, r1, #2
  36e3ce:	1c0a      	adds	r2, r1, #0
  36e3d0:	00bf      	lsls	r7, r7, #2
  36e3d2:	46a8      	mov	r8, r5
  36e3d4:	59c5      	ldr	r5, [r0, r7]
  36e3d6:	4643      	mov	r3, r8
  36e3d8:	3201      	adds	r2, #1
  36e3da:	512b      	str	r3, [r5, r4]
  36e3dc:	3404      	adds	r4, #4
  36e3de:	4296      	cmp	r6, r2
  36e3e0:	dcf8      	bgt.n	36e3d4 <_ZN12SoundManager17_resetFrequenciesEv+0x50>
  36e3e2:	1c4a      	adds	r2, r1, #1
  36e3e4:	43c9      	mvns	r1, r1
  36e3e6:	1989      	adds	r1, r1, r6
  36e3e8:	1851      	adds	r1, r2, r1
  36e3ea:	4654      	mov	r4, sl
  36e3ec:	4464      	add	r4, ip
  36e3ee:	6823      	ldr	r3, [r4, #0]
  36e3f0:	689b      	ldr	r3, [r3, #8]
  36e3f2:	18f6      	adds	r6, r6, r3
  36e3f4:	428e      	cmp	r6, r1
  36e3f6:	dd09      	ble.n	36e40c <_ZN12SoundManager17_resetFrequenciesEv+0x88>
  36e3f8:	2492      	movs	r4, #146
  36e3fa:	008b      	lsls	r3, r1, #2
  36e3fc:	00a4      	lsls	r4, r4, #2
  36e3fe:	2502      	movs	r5, #2
  36e400:	5902      	ldr	r2, [r0, r4]
  36e402:	3101      	adds	r1, #1
  36e404:	50d5      	str	r5, [r2, r3]
  36e406:	3304      	adds	r3, #4
  36e408:	428e      	cmp	r6, r1
  36e40a:	dcf9      	bgt.n	36e400 <_ZN12SoundManager17_resetFrequenciesEv+0x7c>
  36e40c:	2290      	movs	r2, #144
  36e40e:	0092      	lsls	r2, r2, #2
  36e410:	5882      	ldr	r2, [r0, r2]
  36e412:	2391      	movs	r3, #145
  36e414:	009b      	lsls	r3, r3, #2
  36e416:	50c2      	str	r2, [r0, r3]
  36e418:	bc0c      	pop	{r2, r3}
  36e41a:	4690      	mov	r8, r2
  36e41c:	469a      	mov	sl, r3
  36e41e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36e420:	003057f2 	.word	0x003057f2
  36e424:	00002e40 	.word	0x00002e40
