/* _ZN19DeliverySideMission5beginEN6glitch4core8vector3dIfEEiRiRf
 * DeliverySideMission::begin(glitch::core::vector3d<float>, int, int&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51576
 * Address: 0x002e34ed  Size: 0x96
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: DeliverySideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51576
 * Status: analysis listing
 */

002e34ec <_ZN19DeliverySideMission5beginEN6glitch4core8vector3dIfEEiRiRf>:
  2e34ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e34ee:	4657      	mov	r7, sl
  2e34f0:	4646      	mov	r6, r8
  2e34f2:	b4c0      	push	{r6, r7}
  2e34f4:	6082      	str	r2, [r0, #8]
  2e34f6:	1c0c      	adds	r4, r1, #0
  2e34f8:	1c1f      	adds	r7, r3, #0
  2e34fa:	6823      	ldr	r3, [r4, #0]
  2e34fc:	b091      	sub	sp, #68
  2e34fe:	a90d      	add	r1, sp, #52
  2e3500:	930d      	str	r3, [sp, #52]
  2e3502:	6863      	ldr	r3, [r4, #4]
  2e3504:	1c05      	adds	r5, r0, #0
  2e3506:	3020      	adds	r0, #32
  2e3508:	604b      	str	r3, [r1, #4]
  2e350a:	68a3      	ldr	r3, [r4, #8]
  2e350c:	608b      	str	r3, [r1, #8]
  2e350e:	f000 fbf1 	bl	2e3cf4 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10CheckpointSaIS2_EEN6glitch4core8vector3dIfEE>
  2e3512:	6823      	ldr	r3, [r4, #0]
  2e3514:	aa07      	add	r2, sp, #28
  2e3516:	1c06      	adds	r6, r0, #0
  2e3518:	9307      	str	r3, [sp, #28]
  2e351a:	6863      	ldr	r3, [r4, #4]
  2e351c:	1c31      	adds	r1, r6, #0
  2e351e:	4690      	mov	r8, r2
  2e3520:	6053      	str	r3, [r2, #4]
  2e3522:	68a3      	ldr	r3, [r4, #8]
  2e3524:	6093      	str	r3, [r2, #8]
  2e3526:	ab0a      	add	r3, sp, #40
  2e3528:	469a      	mov	sl, r3
  2e352a:	6803      	ldr	r3, [r0, #0]
  2e352c:	4650      	mov	r0, sl
  2e352e:	6ddb      	ldr	r3, [r3, #92]
  2e3530:	4798      	blx	r3
  2e3532:	68ab      	ldr	r3, [r5, #8]
  2e3534:	2296      	movs	r2, #150
  2e3536:	2b01      	cmp	r3, #1
  2e3538:	d000      	beq.n	2e353c <_ZN19DeliverySideMission5beginEN6glitch4core8vector3dIfEEiRiRf+0x50>
  2e353a:	2241      	movs	r2, #65
  2e353c:	4651      	mov	r1, sl
  2e353e:	4640      	mov	r0, r8
  2e3540:	f000 fe30 	bl	2e41a4 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  2e3544:	6823      	ldr	r3, [r4, #0]
  2e3546:	aa01      	add	r2, sp, #4
  2e3548:	4690      	mov	r8, r2
  2e354a:	9301      	str	r3, [sp, #4]
  2e354c:	6863      	ldr	r3, [r4, #4]
  2e354e:	4682      	mov	sl, r0
  2e3550:	1c31      	adds	r1, r6, #0
  2e3552:	6053      	str	r3, [r2, #4]
  2e3554:	68a3      	ldr	r3, [r4, #8]
  2e3556:	ac04      	add	r4, sp, #16
  2e3558:	1c20      	adds	r0, r4, #0
  2e355a:	6093      	str	r3, [r2, #8]
  2e355c:	6833      	ldr	r3, [r6, #0]
  2e355e:	6ddb      	ldr	r3, [r3, #92]
  2e3560:	4798      	blx	r3
  2e3562:	68ab      	ldr	r3, [r5, #8]
  2e3564:	4640      	mov	r0, r8
  2e3566:	1c21      	adds	r1, r4, #0
  2e3568:	2232      	movs	r2, #50
  2e356a:	f000 fdcb 	bl	2e4104 <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  2e356e:	683b      	ldr	r3, [r7, #0]
  2e3570:	4453      	add	r3, sl
  2e3572:	603b      	str	r3, [r7, #0]
  2e3574:	9b18      	ldr	r3, [sp, #96]
  2e3576:	b011      	add	sp, #68
  2e3578:	6018      	str	r0, [r3, #0]
  2e357a:	bc0c      	pop	{r2, r3}
  2e357c:	4690      	mov	r8, r2
  2e357e:	469a      	mov	sl, r3
  2e3580:	bdf0      	pop	{r4, r5, r6, r7, pc}
