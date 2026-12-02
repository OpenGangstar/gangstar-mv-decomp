/* _ZN7Molotov7explodeEb
 * Molotov::explode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66125
 * Address: 0x002c44ed  Size: 0xa2
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66125
 * Status: analysis listing
 */

002c44ec <_ZN7Molotov7explodeEb>:
  2c44ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c44ee:	6ac3      	ldr	r3, [r0, #44]
  2c44f0:	1c0f      	adds	r7, r1, #0
  2c44f2:	2208      	movs	r2, #8
  2c44f4:	8819      	ldrh	r1, [r3, #0]
  2c44f6:	b08f      	sub	sp, #60
  2c44f8:	1c04      	adds	r4, r0, #0
  2c44fa:	430a      	orrs	r2, r1
  2c44fc:	801a      	strh	r2, [r3, #0]
  2c44fe:	218c      	movs	r1, #140
  2c4500:	2200      	movs	r2, #0
  2c4502:	505a      	str	r2, [r3, r1]
  2c4504:	641a      	str	r2, [r3, #64]
  2c4506:	645a      	str	r2, [r3, #68]
  2c4508:	649a      	str	r2, [r3, #72]
  2c450a:	64da      	str	r2, [r3, #76]
  2c450c:	651a      	str	r2, [r3, #80]
  2c450e:	655a      	str	r2, [r3, #84]
  2c4510:	2201      	movs	r2, #1
  2c4512:	2364      	movs	r3, #100
  2c4514:	54c2      	strb	r2, [r0, r3]
  2c4516:	f7c0 fd41 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c451a:	6823      	ldr	r3, [r4, #0]
  2c451c:	ad0b      	add	r5, sp, #44
  2c451e:	1c06      	adds	r6, r0, #0
  2c4520:	6ddb      	ldr	r3, [r3, #92]
  2c4522:	1c28      	adds	r0, r5, #0
  2c4524:	1c21      	adds	r1, r4, #0
  2c4526:	4798      	blx	r3
  2c4528:	2300      	movs	r3, #0
  2c452a:	1c30      	adds	r0, r6, #0
  2c452c:	21f7      	movs	r1, #247
  2c452e:	1c2a      	adds	r2, r5, #0
  2c4530:	9300      	str	r3, [sp, #0]
  2c4532:	f0aa f9fb 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c4536:	2f00      	cmp	r7, #0
  2c4538:	d010      	beq.n	2c455c <_ZN7Molotov7explodeEb+0x70>
  2c453a:	6823      	ldr	r3, [r4, #0]
  2c453c:	ad08      	add	r5, sp, #32
  2c453e:	1c21      	adds	r1, r4, #0
  2c4540:	6ddb      	ldr	r3, [r3, #92]
  2c4542:	1c28      	adds	r0, r5, #0
  2c4544:	4798      	blx	r3
  2c4546:	6ca0      	ldr	r0, [r4, #72]
  2c4548:	f7ba ec22 	blx	27ed90 <_stack+0x1fed90>
  2c454c:	aa05      	add	r2, sp, #20
  2c454e:	9005      	str	r0, [sp, #20]
  2c4550:	6050      	str	r0, [r2, #4]
  2c4552:	6090      	str	r0, [r2, #8]
  2c4554:	1c29      	adds	r1, r5, #0
  2c4556:	2000      	movs	r0, #0
  2c4558:	f7ff fb12 	bl	2c3b80 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_>
  2c455c:	6823      	ldr	r3, [r4, #0]
  2c455e:	ad02      	add	r5, sp, #8
  2c4560:	1c28      	adds	r0, r5, #0
  2c4562:	1c21      	adds	r1, r4, #0
  2c4564:	6ddb      	ldr	r3, [r3, #92]
  2c4566:	6b66      	ldr	r6, [r4, #52]
  2c4568:	4798      	blx	r3
  2c456a:	6be0      	ldr	r0, [r4, #60]
  2c456c:	f7ba ec10 	blx	27ed90 <_stack+0x1fed90>
  2c4570:	6ba2      	ldr	r2, [r4, #56]
  2c4572:	1c03      	adds	r3, r0, #0
  2c4574:	1c31      	adds	r1, r6, #0
  2c4576:	9200      	str	r2, [sp, #0]
  2c4578:	2201      	movs	r2, #1
  2c457a:	9201      	str	r2, [sp, #4]
  2c457c:	1c20      	adds	r0, r4, #0
  2c457e:	1c2a      	adds	r2, r5, #0
  2c4580:	f7ff f8dc 	bl	2c373c <_ZN9Explosion20applyExplosionDamageEP11LevelObjectS1_N6glitch4core8vector3dIfEEfib>
  2c4584:	6b23      	ldr	r3, [r4, #48]
  2c4586:	2200      	movs	r2, #0
  2c4588:	b00f      	add	sp, #60
  2c458a:	66da      	str	r2, [r3, #108]
  2c458c:	bdf0      	pop	{r4, r5, r6, r7, pc}
