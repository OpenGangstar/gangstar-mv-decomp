/* _ZN10AnimObject11UpdateFrameEf
 * AnimObject::UpdateFrame(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65545
 * Address: 0x0036329d  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65545
 * Status: analysis listing
 */

0036329c <_ZN10AnimObject11UpdateFrameEf>:
  36329c:	b570      	push	{r4, r5, r6, lr}
  36329e:	1c04      	adds	r4, r0, #0
  3632a0:	6a80      	ldr	r0, [r0, #40]
  3632a2:	1c0d      	adds	r5, r1, #0
  3632a4:	2800      	cmp	r0, #0
  3632a6:	d029      	beq.n	3632fc <_ZN10AnimObject11UpdateFrameEf+0x60>
  3632a8:	6921      	ldr	r1, [r4, #16]
  3632aa:	2900      	cmp	r1, #0
  3632ac:	db26      	blt.n	3632fc <_ZN10AnimObject11UpdateFrameEf+0x60>
  3632ae:	f000 fb11 	bl	3638d4 <_ZN7ASprite15GetAnimDurationEi>
  3632b2:	f71b ed6e 	blx	27ed90 <_stack+0x1fed90>
  3632b6:	491b      	ldr	r1, [pc, #108]	(363324 <_ZN10AnimObject11UpdateFrameEf+0x88>)
  3632b8:	1c06      	adds	r6, r0, #0
  3632ba:	1c28      	adds	r0, r5, #0
  3632bc:	f71b eefa 	blx	27f0b4 <_stack+0x1ff0b4>
  3632c0:	69e1      	ldr	r1, [r4, #28]
  3632c2:	f71b ef64 	blx	27f18c <_stack+0x1ff18c>
  3632c6:	6961      	ldr	r1, [r4, #20]
  3632c8:	f71b ee88 	blx	27efdc <_stack+0x1fefdc>
  3632cc:	69a3      	ldr	r3, [r4, #24]
  3632ce:	1c02      	adds	r2, r0, #0
  3632d0:	2b00      	cmp	r3, #0
  3632d2:	d114      	bne.n	3632fe <_ZN10AnimObject11UpdateFrameEf+0x62>
  3632d4:	1c31      	adds	r1, r6, #0
  3632d6:	2000      	movs	r0, #0
  3632d8:	f7ff fe98 	bl	36300c <_Z18PlayPolicy_Onetimefff>
  3632dc:	1c05      	adds	r5, r0, #0
  3632de:	6160      	str	r0, [r4, #20]
  3632e0:	1c31      	adds	r1, r6, #0
  3632e2:	1c28      	adds	r0, r5, #0
  3632e4:	f71b eb4a 	blx	27e97c <_stack+0x1fe97c>
  3632e8:	2800      	cmp	r0, #0
  3632ea:	d114      	bne.n	363316 <_ZN10AnimObject11UpdateFrameEf+0x7a>
  3632ec:	2600      	movs	r6, #0
  3632ee:	1c28      	adds	r0, r5, #0
  3632f0:	1c31      	adds	r1, r6, #0
  3632f2:	f71b ec76 	blx	27ebe0 <_stack+0x1febe0>
  3632f6:	2800      	cmp	r0, #0
  3632f8:	d000      	beq.n	3632fc <_ZN10AnimObject11UpdateFrameEf+0x60>
  3632fa:	6166      	str	r6, [r4, #20]
  3632fc:	bd70      	pop	{r4, r5, r6, pc}
  3632fe:	1c31      	adds	r1, r6, #0
  363300:	2000      	movs	r0, #0
  363302:	f7ff ffa7 	bl	363254 <_Z15PlayPolicy_Loopfff>
  363306:	1c05      	adds	r5, r0, #0
  363308:	6160      	str	r0, [r4, #20]
  36330a:	1c31      	adds	r1, r6, #0
  36330c:	1c28      	adds	r0, r5, #0
  36330e:	f71b eb36 	blx	27e97c <_stack+0x1fe97c>
  363312:	2800      	cmp	r0, #0
  363314:	d0ea      	beq.n	3632ec <_ZN10AnimObject11UpdateFrameEf+0x50>
  363316:	21fe      	movs	r1, #254
  363318:	1c30      	adds	r0, r6, #0
  36331a:	0589      	lsls	r1, r1, #22
  36331c:	f71b eac2 	blx	27e8a4 <_stack+0x1fe8a4>
  363320:	6160      	str	r0, [r4, #20]
  363322:	e7eb      	b.n	3632fc <_ZN10AnimObject11UpdateFrameEf+0x60>
  363324:	42480000 	.word	0x42480000
