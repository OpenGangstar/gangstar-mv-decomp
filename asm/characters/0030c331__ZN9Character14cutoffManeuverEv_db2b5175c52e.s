/* _ZN9Character14cutoffManeuverEv
 * Character::cutoffManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56754
 * Address: 0x0030c331  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56754
 * Status: analysis listing
 */

0030c330 <_ZN9Character14cutoffManeuverEv>:
  30c330:	b5f0      	push	{r4, r5, r6, r7, lr}
  30c332:	4647      	mov	r7, r8
  30c334:	b480      	push	{r7}
  30c336:	4e34      	ldr	r6, [pc, #208]	(30c408 <_ZN9Character14cutoffManeuverEv+0xd8>)
  30c338:	b08a      	sub	sp, #40
  30c33a:	ad07      	add	r5, sp, #28
  30c33c:	5981      	ldr	r1, [r0, r6]
  30c33e:	1c04      	adds	r4, r0, #0
  30c340:	1c28      	adds	r0, r5, #0
  30c342:	680b      	ldr	r3, [r1, #0]
  30c344:	4f31      	ldr	r7, [pc, #196]	(30c40c <_ZN9Character14cutoffManeuverEv+0xdc>)
  30c346:	6ddb      	ldr	r3, [r3, #92]
  30c348:	4798      	blx	r3
  30c34a:	59a1      	ldr	r1, [r4, r6]
  30c34c:	ae04      	add	r6, sp, #16
  30c34e:	1c30      	adds	r0, r6, #0
  30c350:	680b      	ldr	r3, [r1, #0]
  30c352:	6e9b      	ldr	r3, [r3, #104]
  30c354:	4798      	blx	r3
  30c356:	6870      	ldr	r0, [r6, #4]
  30c358:	492d      	ldr	r1, [pc, #180]	(30c410 <_ZN9Character14cutoffManeuverEv+0xe0>)
  30c35a:	f772 ef18 	blx	27f18c <_stack+0x1ff18c>
  30c35e:	6869      	ldr	r1, [r5, #4]
  30c360:	f772 ee3c 	blx	27efdc <_stack+0x1fefdc>
  30c364:	492a      	ldr	r1, [pc, #168]	(30c410 <_ZN9Character14cutoffManeuverEv+0xe0>)
  30c366:	4680      	mov	r8, r0
  30c368:	68b0      	ldr	r0, [r6, #8]
  30c36a:	f772 ef10 	blx	27f18c <_stack+0x1ff18c>
  30c36e:	68a9      	ldr	r1, [r5, #8]
  30c370:	f772 ee34 	blx	27efdc <_stack+0x1fefdc>
  30c374:	4926      	ldr	r1, [pc, #152]	(30c410 <_ZN9Character14cutoffManeuverEv+0xe0>)
  30c376:	1c06      	adds	r6, r0, #0
  30c378:	9804      	ldr	r0, [sp, #16]
  30c37a:	f772 ef08 	blx	27f18c <_stack+0x1ff18c>
  30c37e:	9907      	ldr	r1, [sp, #28]
  30c380:	f772 ee2c 	blx	27efdc <_stack+0x1fefdc>
  30c384:	25a3      	movs	r5, #163
  30c386:	00ed      	lsls	r5, r5, #3
  30c388:	4643      	mov	r3, r8
  30c38a:	5163      	str	r3, [r4, r5]
  30c38c:	4b21      	ldr	r3, [pc, #132]	(30c414 <_ZN9Character14cutoffManeuverEv+0xe4>)
  30c38e:	51e0      	str	r0, [r4, r7]
  30c390:	50e6      	str	r6, [r4, r3]
  30c392:	4698      	mov	r8, r3
  30c394:	23ab      	movs	r3, #171
  30c396:	00db      	lsls	r3, r3, #3
  30c398:	58e1      	ldr	r1, [r4, r3]
  30c39a:	ae01      	add	r6, sp, #4
  30c39c:	1c30      	adds	r0, r6, #0
  30c39e:	680b      	ldr	r3, [r1, #0]
  30c3a0:	6ddb      	ldr	r3, [r3, #92]
  30c3a2:	4798      	blx	r3
  30c3a4:	59e0      	ldr	r0, [r4, r7]
  30c3a6:	9901      	ldr	r1, [sp, #4]
  30c3a8:	f772 ea7c 	blx	27e8a4 <_stack+0x1fe8a4>
  30c3ac:	6871      	ldr	r1, [r6, #4]
  30c3ae:	1c07      	adds	r7, r0, #0
  30c3b0:	5960      	ldr	r0, [r4, r5]
  30c3b2:	f772 ea78 	blx	27e8a4 <_stack+0x1fe8a4>
  30c3b6:	4643      	mov	r3, r8
  30c3b8:	1c05      	adds	r5, r0, #0
  30c3ba:	68b1      	ldr	r1, [r6, #8]
  30c3bc:	58e0      	ldr	r0, [r4, r3]
  30c3be:	f772 ea72 	blx	27e8a4 <_stack+0x1fe8a4>
  30c3c2:	1c39      	adds	r1, r7, #0
  30c3c4:	1c06      	adds	r6, r0, #0
  30c3c6:	1c38      	adds	r0, r7, #0
  30c3c8:	f772 eee0 	blx	27f18c <_stack+0x1ff18c>
  30c3cc:	1c29      	adds	r1, r5, #0
  30c3ce:	1c07      	adds	r7, r0, #0
  30c3d0:	1c28      	adds	r0, r5, #0
  30c3d2:	f772 eedc 	blx	27f18c <_stack+0x1ff18c>
  30c3d6:	1c01      	adds	r1, r0, #0
  30c3d8:	1c38      	adds	r0, r7, #0
  30c3da:	f772 ee00 	blx	27efdc <_stack+0x1fefdc>
  30c3de:	1c31      	adds	r1, r6, #0
  30c3e0:	1c05      	adds	r5, r0, #0
  30c3e2:	1c30      	adds	r0, r6, #0
  30c3e4:	f772 eed2 	blx	27f18c <_stack+0x1ff18c>
  30c3e8:	1c01      	adds	r1, r0, #0
  30c3ea:	1c28      	adds	r0, r5, #0
  30c3ec:	f772 edf6 	blx	27efdc <_stack+0x1fefdc>
  30c3f0:	4909      	ldr	r1, [pc, #36]	(30c418 <_ZN9Character14cutoffManeuverEv+0xe8>)
  30c3f2:	f772 ebf6 	blx	27ebe0 <_stack+0x1febe0>
  30c3f6:	2800      	cmp	r0, #0
  30c3f8:	d002      	beq.n	30c400 <_ZN9Character14cutoffManeuverEv+0xd0>
  30c3fa:	4b08      	ldr	r3, [pc, #32]	(30c41c <_ZN9Character14cutoffManeuverEv+0xec>)
  30c3fc:	2200      	movs	r2, #0
  30c3fe:	50e2      	str	r2, [r4, r3]
  30c400:	b00a      	add	sp, #40
  30c402:	bc04      	pop	{r2}
  30c404:	4690      	mov	r8, r2
  30c406:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30c408:	0000064c 	.word	0x0000064c
  30c40c:	00000514 	.word	0x00000514
  30c410:	43960000 	.word	0x43960000
  30c414:	0000051c 	.word	0x0000051c
  30c418:	461c4000 	.word	0x461c4000
  30c41c:	0000049c 	.word	0x0000049c
