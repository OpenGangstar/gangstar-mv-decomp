/* _ZN17AccelerometerBase5movedEfff
 * AccelerometerBase::moved(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51915
 * Address: 0x003687cd  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51915
 * Status: analysis listing
 */

003687cc <_ZN17AccelerometerBase5movedEfff>:
  3687cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3687ce:	4657      	mov	r7, sl
  3687d0:	4646      	mov	r6, r8
  3687d2:	b4c0      	push	{r6, r7}
  3687d4:	60c3      	str	r3, [r0, #12]
  3687d6:	4698      	mov	r8, r3
  3687d8:	69c3      	ldr	r3, [r0, #28]
  3687da:	4d2d      	ldr	r5, [pc, #180]	(368890 <_ZN17AccelerometerBase5movedEfff+0xc4>)
  3687dc:	1c04      	adds	r4, r0, #0
  3687de:	b087      	sub	sp, #28
  3687e0:	6061      	str	r1, [r4, #4]
  3687e2:	60a2      	str	r2, [r4, #8]
  3687e4:	1c18      	adds	r0, r3, #0
  3687e6:	447d      	add	r5, pc
  3687e8:	1c0e      	adds	r6, r1, #0
  3687ea:	1c17      	adds	r7, r2, #0
  3687ec:	469a      	mov	sl, r3
  3687ee:	f716 e824 	blx	27e838 <_stack+0x1fe838>
  3687f2:	2800      	cmp	r0, #0
  3687f4:	d000      	beq.n	3687f8 <_ZN17AccelerometerBase5movedEfff+0x2c>
  3687f6:	46b2      	mov	sl, r6
  3687f8:	4653      	mov	r3, sl
  3687fa:	61e3      	str	r3, [r4, #28]
  3687fc:	6aa3      	ldr	r3, [r4, #40]
  3687fe:	1c31      	adds	r1, r6, #0
  368800:	1c18      	adds	r0, r3, #0
  368802:	469a      	mov	sl, r3
  368804:	f716 e9ec 	blx	27ebe0 <_stack+0x1febe0>
  368808:	2800      	cmp	r0, #0
  36880a:	d100      	bne.n	36880e <_ZN17AccelerometerBase5movedEfff+0x42>
  36880c:	4656      	mov	r6, sl
  36880e:	62a6      	str	r6, [r4, #40]
  368810:	6a26      	ldr	r6, [r4, #32]
  368812:	1c39      	adds	r1, r7, #0
  368814:	1c30      	adds	r0, r6, #0
  368816:	f716 e810 	blx	27e838 <_stack+0x1fe838>
  36881a:	2800      	cmp	r0, #0
  36881c:	d000      	beq.n	368820 <_ZN17AccelerometerBase5movedEfff+0x54>
  36881e:	1c3e      	adds	r6, r7, #0
  368820:	6226      	str	r6, [r4, #32]
  368822:	6ae6      	ldr	r6, [r4, #44]
  368824:	1c39      	adds	r1, r7, #0
  368826:	1c30      	adds	r0, r6, #0
  368828:	f716 e9da 	blx	27ebe0 <_stack+0x1febe0>
  36882c:	2800      	cmp	r0, #0
  36882e:	d100      	bne.n	368832 <_ZN17AccelerometerBase5movedEfff+0x66>
  368830:	1c37      	adds	r7, r6, #0
  368832:	6a66      	ldr	r6, [r4, #36]
  368834:	62e7      	str	r7, [r4, #44]
  368836:	4641      	mov	r1, r8
  368838:	1c30      	adds	r0, r6, #0
  36883a:	f715 effe 	blx	27e838 <_stack+0x1fe838>
  36883e:	2800      	cmp	r0, #0
  368840:	d000      	beq.n	368844 <_ZN17AccelerometerBase5movedEfff+0x78>
  368842:	4646      	mov	r6, r8
  368844:	6266      	str	r6, [r4, #36]
  368846:	6b26      	ldr	r6, [r4, #48]
  368848:	4641      	mov	r1, r8
  36884a:	1c30      	adds	r0, r6, #0
  36884c:	f716 e9c8 	blx	27ebe0 <_stack+0x1febe0>
  368850:	2800      	cmp	r0, #0
  368852:	d100      	bne.n	368856 <_ZN17AccelerometerBase5movedEfff+0x8a>
  368854:	46b0      	mov	r8, r6
  368856:	4643      	mov	r3, r8
  368858:	6323      	str	r3, [r4, #48]
  36885a:	1c20      	adds	r0, r4, #0
  36885c:	f7ff ff3a 	bl	3686d4 <_ZN17AccelerometerBase11_calcAnglesEv>
  368860:	4b0c      	ldr	r3, [pc, #48]	(368894 <_ZN17AccelerometerBase5movedEfff+0xc8>)
  368862:	a901      	add	r1, sp, #4
  368864:	6867      	ldr	r7, [r4, #4]
  368866:	58eb      	ldr	r3, [r5, r3]
  368868:	68a6      	ldr	r6, [r4, #8]
  36886a:	68e2      	ldr	r2, [r4, #12]
  36886c:	6818      	ldr	r0, [r3, #0]
  36886e:	2306      	movs	r3, #6
  368870:	604b      	str	r3, [r1, #4]
  368872:	4b09      	ldr	r3, [pc, #36]	(368898 <_ZN17AccelerometerBase5movedEfff+0xcc>)
  368874:	608f      	str	r7, [r1, #8]
  368876:	60ce      	str	r6, [r1, #12]
  368878:	58eb      	ldr	r3, [r5, r3]
  36887a:	610a      	str	r2, [r1, #16]
  36887c:	3308      	adds	r3, #8
  36887e:	9301      	str	r3, [sp, #4]
  368880:	f008 fbbc 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  368884:	b007      	add	sp, #28
  368886:	bc0c      	pop	{r2, r3}
  368888:	4690      	mov	r8, r2
  36888a:	469a      	mov	sl, r3
  36888c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36888e:	46c0      	nop			(mov r8, r8)
  368890:	0030b39e 	.word	0x0030b39e
  368894:	00000504 	.word	0x00000504
  368898:	00002988 	.word	0x00002988
