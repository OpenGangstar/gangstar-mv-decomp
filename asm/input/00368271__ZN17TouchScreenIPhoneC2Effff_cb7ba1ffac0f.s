/* _ZN17TouchScreenIPhoneC2Effff
 * TouchScreenIPhone::TouchScreenIPhone(float, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67296
 * Address: 0x00368271  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67296
 * Status: analysis listing
 */

00368270 <_ZN17TouchScreenIPhoneC2Effff>:
  368270:	b5f0      	push	{r4, r5, r6, r7, lr}
  368272:	4647      	mov	r7, r8
  368274:	b480      	push	{r7}
  368276:	4d15      	ldr	r5, [pc, #84]	(3682cc <_ZN17TouchScreenIPhoneC2Effff+0x5c>)
  368278:	1c04      	adds	r4, r0, #0
  36827a:	1c0e      	adds	r6, r1, #0
  36827c:	4690      	mov	r8, r2
  36827e:	1c1f      	adds	r7, r3, #0
  368280:	f7fe fed2 	bl	367028 <_ZN15TouchScreenBaseC2Ev>
  368284:	4b12      	ldr	r3, [pc, #72]	(3682d0 <_ZN17TouchScreenIPhoneC2Effff+0x60>)
  368286:	447d      	add	r5, pc
  368288:	1c30      	adds	r0, r6, #0
  36828a:	58eb      	ldr	r3, [r5, r3]
  36828c:	3308      	adds	r3, #8
  36828e:	6023      	str	r3, [r4, #0]
  368290:	f716 eb80 	blx	27e994 <_stack+0x1fe994>
  368294:	23ec      	movs	r3, #236
  368296:	005b      	lsls	r3, r3, #1
  368298:	52e0      	strh	r0, [r4, r3]
  36829a:	1c38      	adds	r0, r7, #0
  36829c:	f716 eb7a 	blx	27e994 <_stack+0x1fe994>
  3682a0:	23ed      	movs	r3, #237
  3682a2:	005b      	lsls	r3, r3, #1
  3682a4:	52e0      	strh	r0, [r4, r3]
  3682a6:	4640      	mov	r0, r8
  3682a8:	f716 eb74 	blx	27e994 <_stack+0x1fe994>
  3682ac:	23ee      	movs	r3, #238
  3682ae:	005b      	lsls	r3, r3, #1
  3682b0:	52e0      	strh	r0, [r4, r3]
  3682b2:	9806      	ldr	r0, [sp, #24]
  3682b4:	f716 eb6e 	blx	27e994 <_stack+0x1fe994>
  3682b8:	23ef      	movs	r3, #239
  3682ba:	005b      	lsls	r3, r3, #1
  3682bc:	52e0      	strh	r0, [r4, r3]
  3682be:	4b05      	ldr	r3, [pc, #20]	(3682d4 <_ZN17TouchScreenIPhoneC2Effff+0x64>)
  3682c0:	1c20      	adds	r0, r4, #0
  3682c2:	58eb      	ldr	r3, [r5, r3]
  3682c4:	601c      	str	r4, [r3, #0]
  3682c6:	bc04      	pop	{r2}
  3682c8:	4690      	mov	r8, r2
  3682ca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3682cc:	0030b8fe 	.word	0x0030b8fe
  3682d0:	00001514 	.word	0x00001514
  3682d4:	00000554 	.word	0x00000554
