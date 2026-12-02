/* _ZN19DeliverySideMission6pickUpEN6glitch4core8vector3dIfEERiRfi
 * DeliverySideMission::pickUp(glitch::core::vector3d<float>, int&, float&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48195
 * Address: 0x002e33ed  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: DeliverySideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48195
 * Status: analysis listing
 */

002e33ec <_ZN19DeliverySideMission6pickUpEN6glitch4core8vector3dIfEERiRfi>:
  2e33ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e33ee:	4657      	mov	r7, sl
  2e33f0:	4646      	mov	r6, r8
  2e33f2:	b4c0      	push	{r6, r7}
  2e33f4:	469a      	mov	sl, r3
  2e33f6:	680b      	ldr	r3, [r1, #0]
  2e33f8:	b09b      	sub	sp, #108
  2e33fa:	1c06      	adds	r6, r0, #0
  2e33fc:	9314      	str	r3, [sp, #80]
  2e33fe:	684b      	ldr	r3, [r1, #4]
  2e3400:	a814      	add	r0, sp, #80
  2e3402:	1c0c      	adds	r4, r1, #0
  2e3404:	6043      	str	r3, [r0, #4]
  2e3406:	688b      	ldr	r3, [r1, #8]
  2e3408:	1c17      	adds	r7, r2, #0
  2e340a:	4d36      	ldr	r5, [pc, #216]	(2e34e4 <_ZN19DeliverySideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0xf8>)
  2e340c:	6083      	str	r3, [r0, #8]
  2e340e:	2320      	movs	r3, #32
  2e3410:	199b      	adds	r3, r3, r6
  2e3412:	1c19      	adds	r1, r3, #0
  2e3414:	4698      	mov	r8, r3
  2e3416:	f000 fe4d 	bl	2e40b4 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE>
  2e341a:	447d      	add	r5, pc
  2e341c:	2300      	movs	r3, #0
  2e341e:	2800      	cmp	r0, #0
  2e3420:	d059      	beq.n	2e34d6 <_ZN19DeliverySideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0xea>
  2e3422:	4640      	mov	r0, r8
  2e3424:	f000 fc44 	bl	2e3cb0 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE>
  2e3428:	23c8      	movs	r3, #200
  2e342a:	005b      	lsls	r3, r3, #1
  2e342c:	9300      	str	r3, [sp, #0]
  2e342e:	2396      	movs	r3, #150
  2e3430:	009b      	lsls	r3, r3, #2
  2e3432:	9301      	str	r3, [sp, #4]
  2e3434:	23af      	movs	r3, #175
  2e3436:	009b      	lsls	r3, r3, #2
  2e3438:	9302      	str	r3, [sp, #8]
  2e343a:	2396      	movs	r3, #150
  2e343c:	68b2      	ldr	r2, [r6, #8]
  2e343e:	a818      	add	r0, sp, #96
  2e3440:	a917      	add	r1, sp, #92
  2e3442:	005b      	lsls	r3, r3, #1
  2e3444:	f000 f922 	bl	2e368c <_ZN11SideMission8getRangeERfS0_iiiii>
  2e3448:	6823      	ldr	r3, [r4, #0]
  2e344a:	a911      	add	r1, sp, #68
  2e344c:	202c      	movs	r0, #44
  2e344e:	9311      	str	r3, [sp, #68]
  2e3450:	6863      	ldr	r3, [r4, #4]
  2e3452:	604b      	str	r3, [r1, #4]
  2e3454:	68a3      	ldr	r3, [r4, #8]
  2e3456:	608b      	str	r3, [r1, #8]
  2e3458:	4b23      	ldr	r3, [pc, #140]	(2e34e8 <_ZN19DeliverySideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0xfc>)
  2e345a:	9a18      	ldr	r2, [sp, #96]
  2e345c:	58eb      	ldr	r3, [r5, r3]
  2e345e:	ad0b      	add	r5, sp, #44
  2e3460:	881b      	ldrh	r3, [r3, #0]
  2e3462:	9300      	str	r3, [sp, #0]
  2e3464:	466b      	mov	r3, sp
  2e3466:	3366      	adds	r3, #102
  2e3468:	9301      	str	r3, [sp, #4]
  2e346a:	9b17      	ldr	r3, [sp, #92]
  2e346c:	f000 fd38 	bl	2e3ee0 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftRt>
  2e3470:	62f0      	str	r0, [r6, #44]
  2e3472:	6823      	ldr	r3, [r4, #0]
  2e3474:	1c01      	adds	r1, r0, #0
  2e3476:	930b      	str	r3, [sp, #44]
  2e3478:	6863      	ldr	r3, [r4, #4]
  2e347a:	606b      	str	r3, [r5, #4]
  2e347c:	68a3      	ldr	r3, [r4, #8]
  2e347e:	60ab      	str	r3, [r5, #8]
  2e3480:	ab0e      	add	r3, sp, #56
  2e3482:	4698      	mov	r8, r3
  2e3484:	6803      	ldr	r3, [r0, #0]
  2e3486:	4640      	mov	r0, r8
  2e3488:	6ddb      	ldr	r3, [r3, #92]
  2e348a:	4798      	blx	r3
  2e348c:	4641      	mov	r1, r8
  2e348e:	2241      	movs	r2, #65
  2e3490:	68b3      	ldr	r3, [r6, #8]
  2e3492:	1c28      	adds	r0, r5, #0
  2e3494:	f000 fe86 	bl	2e41a4 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  2e3498:	6823      	ldr	r3, [r4, #0]
  2e349a:	ad05      	add	r5, sp, #20
  2e349c:	4680      	mov	r8, r0
  2e349e:	9305      	str	r3, [sp, #20]
  2e34a0:	6863      	ldr	r3, [r4, #4]
  2e34a2:	606b      	str	r3, [r5, #4]
  2e34a4:	68a3      	ldr	r3, [r4, #8]
  2e34a6:	ac08      	add	r4, sp, #32
  2e34a8:	1c20      	adds	r0, r4, #0
  2e34aa:	60ab      	str	r3, [r5, #8]
  2e34ac:	6af1      	ldr	r1, [r6, #44]
  2e34ae:	680b      	ldr	r3, [r1, #0]
  2e34b0:	6ddb      	ldr	r3, [r3, #92]
  2e34b2:	4798      	blx	r3
  2e34b4:	68b3      	ldr	r3, [r6, #8]
  2e34b6:	1c21      	adds	r1, r4, #0
  2e34b8:	2232      	movs	r2, #50
  2e34ba:	1c28      	adds	r0, r5, #0
  2e34bc:	f000 fe22 	bl	2e4104 <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  2e34c0:	683b      	ldr	r3, [r7, #0]
  2e34c2:	1c01      	adds	r1, r0, #0
  2e34c4:	4443      	add	r3, r8
  2e34c6:	603b      	str	r3, [r7, #0]
  2e34c8:	4653      	mov	r3, sl
  2e34ca:	6818      	ldr	r0, [r3, #0]
  2e34cc:	f79b ed86 	blx	27efdc <_stack+0x1fefdc>
  2e34d0:	4653      	mov	r3, sl
  2e34d2:	6018      	str	r0, [r3, #0]
  2e34d4:	2301      	movs	r3, #1
  2e34d6:	b01b      	add	sp, #108
  2e34d8:	1c18      	adds	r0, r3, #0
  2e34da:	bc0c      	pop	{r2, r3}
  2e34dc:	4690      	mov	r8, r2
  2e34de:	469a      	mov	sl, r3
  2e34e0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e34e2:	46c0      	nop			(mov r8, r8)
  2e34e4:	0039076a 	.word	0x0039076a
  2e34e8:	00001b2c 	.word	0x00001b2c
