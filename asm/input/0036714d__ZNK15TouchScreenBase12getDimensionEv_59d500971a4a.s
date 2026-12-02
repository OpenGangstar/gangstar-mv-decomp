/* _ZNK15TouchScreenBase12getDimensionEv
 * TouchScreenBase::getDimension() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70766
 * Address: 0x0036714d  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70766
 * Status: analysis listing
 */

0036714c <_ZNK15TouchScreenBase12getDimensionEv>:
  36714c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36714e:	4657      	mov	r7, sl
  367150:	4646      	mov	r6, r8
  367152:	b4c0      	push	{r6, r7}
  367154:	680b      	ldr	r3, [r1, #0]
  367156:	1c04      	adds	r4, r0, #0
  367158:	1c08      	adds	r0, r1, #0
  36715a:	68db      	ldr	r3, [r3, #12]
  36715c:	1c0d      	adds	r5, r1, #0
  36715e:	4798      	blx	r3
  367160:	682b      	ldr	r3, [r5, #0]
  367162:	0400      	lsls	r0, r0, #16
  367164:	0c00      	lsrs	r0, r0, #16
  367166:	4680      	mov	r8, r0
  367168:	695b      	ldr	r3, [r3, #20]
  36716a:	1c28      	adds	r0, r5, #0
  36716c:	4798      	blx	r3
  36716e:	682b      	ldr	r3, [r5, #0]
  367170:	0400      	lsls	r0, r0, #16
  367172:	0c00      	lsrs	r0, r0, #16
  367174:	4682      	mov	sl, r0
  367176:	691b      	ldr	r3, [r3, #16]
  367178:	1c28      	adds	r0, r5, #0
  36717a:	4798      	blx	r3
  36717c:	682b      	ldr	r3, [r5, #0]
  36717e:	0407      	lsls	r7, r0, #16
  367180:	1c28      	adds	r0, r5, #0
  367182:	699b      	ldr	r3, [r3, #24]
  367184:	4798      	blx	r3
  367186:	4e19      	ldr	r6, [pc, #100]	(3671ec <_ZNK15TouchScreenBase12getDimensionEv+0xa0>)
  367188:	4b19      	ldr	r3, [pc, #100]	(3671f0 <_ZNK15TouchScreenBase12getDimensionEv+0xa4>)
  36718a:	0c3f      	lsrs	r7, r7, #16
  36718c:	447e      	add	r6, pc
  36718e:	58f3      	ldr	r3, [r6, r3]
  367190:	0400      	lsls	r0, r0, #16
  367192:	0c00      	lsrs	r0, r0, #16
  367194:	3308      	adds	r3, #8
  367196:	6023      	str	r3, [r4, #0]
  367198:	4643      	mov	r3, r8
  36719a:	80a3      	strh	r3, [r4, #4]
  36719c:	4653      	mov	r3, sl
  36719e:	80e3      	strh	r3, [r4, #6]
  3671a0:	4643      	mov	r3, r8
  3671a2:	041d      	lsls	r5, r3, #16
  3671a4:	043b      	lsls	r3, r7, #16
  3671a6:	1429      	asrs	r1, r5, #16
  3671a8:	141a      	asrs	r2, r3, #16
  3671aa:	8127      	strh	r7, [r4, #8]
  3671ac:	8160      	strh	r0, [r4, #10]
  3671ae:	4291      	cmp	r1, r2
  3671b0:	dc04      	bgt.n	3671bc <_ZNK15TouchScreenBase12getDimensionEv+0x70>
  3671b2:	0c2f      	lsrs	r7, r5, #16
  3671b4:	4291      	cmp	r1, r2
  3671b6:	da01      	bge.n	3671bc <_ZNK15TouchScreenBase12getDimensionEv+0x70>
  3671b8:	0c1b      	lsrs	r3, r3, #16
  3671ba:	4698      	mov	r8, r3
  3671bc:	4653      	mov	r3, sl
  3671be:	041d      	lsls	r5, r3, #16
  3671c0:	0403      	lsls	r3, r0, #16
  3671c2:	1429      	asrs	r1, r5, #16
  3671c4:	141a      	asrs	r2, r3, #16
  3671c6:	4291      	cmp	r1, r2
  3671c8:	dc04      	bgt.n	3671d4 <_ZNK15TouchScreenBase12getDimensionEv+0x88>
  3671ca:	0c28      	lsrs	r0, r5, #16
  3671cc:	4291      	cmp	r1, r2
  3671ce:	da01      	bge.n	3671d4 <_ZNK15TouchScreenBase12getDimensionEv+0x88>
  3671d0:	0c1b      	lsrs	r3, r3, #16
  3671d2:	469a      	mov	sl, r3
  3671d4:	4643      	mov	r3, r8
  3671d6:	8123      	strh	r3, [r4, #8]
  3671d8:	4653      	mov	r3, sl
  3671da:	80a7      	strh	r7, [r4, #4]
  3671dc:	80e0      	strh	r0, [r4, #6]
  3671de:	8163      	strh	r3, [r4, #10]
  3671e0:	1c20      	adds	r0, r4, #0
  3671e2:	bc0c      	pop	{r2, r3}
  3671e4:	4690      	mov	r8, r2
  3671e6:	469a      	mov	sl, r3
  3671e8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3671ea:	46c0      	nop			(mov r8, r8)
  3671ec:	0030c9f8 	.word	0x0030c9f8
  3671f0:	00002c84 	.word	0x00002c84
