/* _ZN12SoundManager4stopEiif
 * SoundManager::stop(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50327
 * Address: 0x0036f651  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50327
 * Status: analysis listing
 */

0036f650 <_ZN12SoundManager4stopEiif>:
  36f650:	b5f0      	push	{r4, r5, r6, r7, lr}
  36f652:	4657      	mov	r7, sl
  36f654:	4646      	mov	r6, r8
  36f656:	b4c0      	push	{r6, r7}
  36f658:	4e2d      	ldr	r6, [pc, #180]	(36f710 <_ZN12SoundManager4stopEiif+0xc0>)
  36f65a:	4b2e      	ldr	r3, [pc, #184]	(36f714 <_ZN12SoundManager4stopEiif+0xc4>)
  36f65c:	b083      	sub	sp, #12
  36f65e:	447e      	add	r6, pc
  36f660:	58f3      	ldr	r3, [r6, r3]
  36f662:	1c07      	adds	r7, r0, #0
  36f664:	1c0d      	adds	r5, r1, #0
  36f666:	781b      	ldrb	r3, [r3, #0]
  36f668:	2b00      	cmp	r3, #0
  36f66a:	d03b      	beq.n	36f6e4 <_ZN12SoundManager4stopEiif+0x94>
  36f66c:	4b2a      	ldr	r3, [pc, #168]	(36f718 <_ZN12SoundManager4stopEiif+0xc8>)
  36f66e:	004a      	lsls	r2, r1, #1
  36f670:	58f3      	ldr	r3, [r6, r3]
  36f672:	5ed3      	ldrsh	r3, [r2, r3]
  36f674:	2b00      	cmp	r3, #0
  36f676:	d03a      	beq.n	36f6ee <_ZN12SoundManager4stopEiif+0x9e>
  36f678:	6884      	ldr	r4, [r0, #8]
  36f67a:	68c2      	ldr	r2, [r0, #12]
  36f67c:	4294      	cmp	r4, r2
  36f67e:	d103      	bne.n	36f688 <_ZN12SoundManager4stopEiif+0x38>
  36f680:	e030      	b.n	36f6e4 <_ZN12SoundManager4stopEiif+0x94>
  36f682:	3404      	adds	r4, #4
  36f684:	4294      	cmp	r4, r2
  36f686:	d02d      	beq.n	36f6e4 <_ZN12SoundManager4stopEiif+0x94>
  36f688:	6823      	ldr	r3, [r4, #0]
  36f68a:	681b      	ldr	r3, [r3, #0]
  36f68c:	42ab      	cmp	r3, r5
  36f68e:	d1f8      	bne.n	36f682 <_ZN12SoundManager4stopEiif+0x32>
  36f690:	20c8      	movs	r0, #200
  36f692:	f712 f819 	bl	2816c8 <_Znaj>
  36f696:	1c23      	adds	r3, r4, #0
  36f698:	3304      	adds	r3, #4
  36f69a:	4698      	mov	r8, r3
  36f69c:	3b04      	subs	r3, #4
  36f69e:	4682      	mov	sl, r0
  36f6a0:	cb01      	ldmia	r3!, {r0}
  36f6a2:	491e      	ldr	r1, [pc, #120]	(36f71c <_ZN12SoundManager4stopEiif+0xcc>)
  36f6a4:	6802      	ldr	r2, [r0, #0]
  36f6a6:	6843      	ldr	r3, [r0, #4]
  36f6a8:	6880      	ldr	r0, [r0, #8]
  36f6aa:	1871      	adds	r1, r6, r1
  36f6ac:	9000      	str	r0, [sp, #0]
  36f6ae:	4650      	mov	r0, sl
  36f6b0:	f70f ec16 	blx	27eee0 <_stack+0x1feee0>
  36f6b4:	4650      	mov	r0, sl
  36f6b6:	f711 feb5 	bl	281424 <_ZdlPv>
  36f6ba:	4b19      	ldr	r3, [pc, #100]	(36f720 <_ZN12SoundManager4stopEiif+0xd0>)
  36f6bc:	21fe      	movs	r1, #254
  36f6be:	00aa      	lsls	r2, r5, #2
  36f6c0:	58f3      	ldr	r3, [r6, r3]
  36f6c2:	0589      	lsls	r1, r1, #22
  36f6c4:	50d1      	str	r1, [r2, r3]
  36f6c6:	68fb      	ldr	r3, [r7, #12]
  36f6c8:	4598      	cmp	r8, r3
  36f6ca:	d004      	beq.n	36f6d6 <_ZN12SoundManager4stopEiif+0x86>
  36f6cc:	4641      	mov	r1, r8
  36f6ce:	1a5a      	subs	r2, r3, r1
  36f6d0:	2a00      	cmp	r2, #0
  36f6d2:	d116      	bne.n	36f702 <_ZN12SoundManager4stopEiif+0xb2>
  36f6d4:	4698      	mov	r8, r3
  36f6d6:	4643      	mov	r3, r8
  36f6d8:	3b04      	subs	r3, #4
  36f6da:	60fb      	str	r3, [r7, #12]
  36f6dc:	1c28      	adds	r0, r5, #0
  36f6de:	2100      	movs	r1, #0
  36f6e0:	f004 fc24 	bl	373f2c <nativeStopSound>
  36f6e4:	b003      	add	sp, #12
  36f6e6:	bc0c      	pop	{r2, r3}
  36f6e8:	4690      	mov	r8, r2
  36f6ea:	469a      	mov	sl, r3
  36f6ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36f6ee:	4b0d      	ldr	r3, [pc, #52]	(36f724 <_ZN12SoundManager4stopEiif+0xd4>)
  36f6f0:	00a9      	lsls	r1, r5, #2
  36f6f2:	1c28      	adds	r0, r5, #0
  36f6f4:	58f2      	ldr	r2, [r6, r3]
  36f6f6:	2301      	movs	r3, #1
  36f6f8:	425b      	negs	r3, r3
  36f6fa:	508b      	str	r3, [r1, r2]
  36f6fc:	f004 fc32 	bl	373f64 <nativeStopSoundBig>
  36f700:	e7f0      	b.n	36f6e4 <_ZN12SoundManager4stopEiif+0x94>
  36f702:	4641      	mov	r1, r8
  36f704:	1c20      	adds	r0, r4, #0
  36f706:	f70e ef18 	blx	27e538 <_stack+0x1fe538>
  36f70a:	68fb      	ldr	r3, [r7, #12]
  36f70c:	4698      	mov	r8, r3
  36f70e:	e7e2      	b.n	36f6d6 <_ZN12SoundManager4stopEiif+0x86>
  36f710:	00304526 	.word	0x00304526
  36f714:	00000a90 	.word	0x00000a90
  36f718:	000012a4 	.word	0x000012a4
  36f71c:	fff518a8 	.word	0xfff518a8
  36f720:	000012b4 	.word	0x000012b4
  36f724:	00001c7c 	.word	0x00001c7c
