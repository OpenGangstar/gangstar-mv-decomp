/* _ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE
 * Race::setNextTurnRotation(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65089
 * Address: 0x002e7311  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65089
 * Status: analysis listing
 */

002e7310 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE>:
  2e7310:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e7312:	4657      	mov	r7, sl
  2e7314:	4646      	mov	r6, r8
  2e7316:	b4c0      	push	{r6, r7}
  2e7318:	4b2c      	ldr	r3, [pc, #176]	(2e73cc <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0xbc>)
  2e731a:	4a2d      	ldr	r2, [pc, #180]	(2e73d0 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0xc0>)
  2e731c:	4680      	mov	r8, r0
  2e731e:	447b      	add	r3, pc
  2e7320:	589b      	ldr	r3, [r3, r2]
  2e7322:	b087      	sub	sp, #28
  2e7324:	ac03      	add	r4, sp, #12
  2e7326:	6818      	ldr	r0, [r3, #0]
  2e7328:	2500      	movs	r5, #0
  2e732a:	1c0e      	adds	r6, r1, #0
  2e732c:	3004      	adds	r0, #4
  2e732e:	1c21      	adds	r1, r4, #0
  2e7330:	9503      	str	r5, [sp, #12]
  2e7332:	6065      	str	r5, [r4, #4]
  2e7334:	60a5      	str	r5, [r4, #8]
  2e7336:	f02a ff93 	bl	312260 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE>
  2e733a:	2800      	cmp	r0, #0
  2e733c:	d032      	beq.n	2e73a4 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0x94>
  2e733e:	6831      	ldr	r1, [r6, #0]
  2e7340:	9803      	ldr	r0, [sp, #12]
  2e7342:	f797 eab0 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7346:	6871      	ldr	r1, [r6, #4]
  2e7348:	1c07      	adds	r7, r0, #0
  2e734a:	9003      	str	r0, [sp, #12]
  2e734c:	6860      	ldr	r0, [r4, #4]
  2e734e:	f797 eaaa 	blx	27e8a4 <_stack+0x1fe8a4>
  2e7352:	68b1      	ldr	r1, [r6, #8]
  2e7354:	6060      	str	r0, [r4, #4]
  2e7356:	4682      	mov	sl, r0
  2e7358:	68a0      	ldr	r0, [r4, #8]
  2e735a:	f797 eaa4 	blx	27e8a4 <_stack+0x1fe8a4>
  2e735e:	1c29      	adds	r1, r5, #0
  2e7360:	60a0      	str	r0, [r4, #8]
  2e7362:	1c38      	adds	r0, r7, #0
  2e7364:	f797 eb0a 	blx	27e97c <_stack+0x1fe97c>
  2e7368:	2800      	cmp	r0, #0
  2e736a:	d120      	bne.n	2e73ae <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0x9e>
  2e736c:	1c39      	adds	r1, r7, #0
  2e736e:	4650      	mov	r0, sl
  2e7370:	f797 eea0 	blx	27f0b4 <_stack+0x1ff0b4>
  2e7374:	f797 ec58 	blx	27ec28 <_stack+0x1fec28>
  2e7378:	4916      	ldr	r1, [pc, #88]	(2e73d4 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0xc4>)
  2e737a:	f797 ef08 	blx	27f18c <_stack+0x1ff18c>
  2e737e:	4916      	ldr	r1, [pc, #88]	(2e73d8 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0xc8>)
  2e7380:	f797 ee2c 	blx	27efdc <_stack+0x1fefdc>
  2e7384:	f797 eb06 	blx	27e994 <_stack+0x1fe994>
  2e7388:	4643      	mov	r3, r8
  2e738a:	685d      	ldr	r5, [r3, #4]
  2e738c:	466c      	mov	r4, sp
  2e738e:	682b      	ldr	r3, [r5, #0]
  2e7390:	6f1e      	ldr	r6, [r3, #112]
  2e7392:	2300      	movs	r3, #0
  2e7394:	9300      	str	r3, [sp, #0]
  2e7396:	6063      	str	r3, [r4, #4]
  2e7398:	f797 ecfa 	blx	27ed90 <_stack+0x1fed90>
  2e739c:	4669      	mov	r1, sp
  2e739e:	60a0      	str	r0, [r4, #8]
  2e73a0:	1c28      	adds	r0, r5, #0
  2e73a2:	47b0      	blx	r6
  2e73a4:	b007      	add	sp, #28
  2e73a6:	bc0c      	pop	{r2, r3}
  2e73a8:	4690      	mov	r8, r2
  2e73aa:	469a      	mov	sl, r3
  2e73ac:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e73ae:	1c39      	adds	r1, r7, #0
  2e73b0:	4650      	mov	r0, sl
  2e73b2:	f797 ee80 	blx	27f0b4 <_stack+0x1ff0b4>
  2e73b6:	f797 ec38 	blx	27ec28 <_stack+0x1fec28>
  2e73ba:	4906      	ldr	r1, [pc, #24]	(2e73d4 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0xc4>)
  2e73bc:	f797 eee6 	blx	27f18c <_stack+0x1ff18c>
  2e73c0:	4906      	ldr	r1, [pc, #24]	(2e73dc <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0xcc>)
  2e73c2:	f797 ee0c 	blx	27efdc <_stack+0x1fefdc>
  2e73c6:	f797 eae6 	blx	27e994 <_stack+0x1fe994>
  2e73ca:	e7dd      	b.n	2e7388 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE+0x78>
  2e73cc:	0038c866 	.word	0x0038c866
  2e73d0:	00002844 	.word	0x00002844
  2e73d4:	c2652ee0 	.word	0xc2652ee0
  2e73d8:	43870000 	.word	0x43870000
  2e73dc:	42b40000 	.word	0x42b40000
