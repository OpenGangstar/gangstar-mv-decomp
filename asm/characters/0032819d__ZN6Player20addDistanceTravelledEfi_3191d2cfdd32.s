/* _ZN6Player20addDistanceTravelledEfi
 * Player::addDistanceTravelled(float, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59356
 * Address: 0x0032819d  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59356
 * Status: analysis listing
 */

0032819c <_ZN6Player20addDistanceTravelledEfi>:
  32819c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32819e:	4647      	mov	r7, r8
  3281a0:	b480      	push	{r7}
  3281a2:	4c35      	ldr	r4, [pc, #212]	(328278 <_ZN6Player20addDistanceTravelledEfi+0xdc>)
  3281a4:	1c06      	adds	r6, r0, #0
  3281a6:	1c0f      	adds	r7, r1, #0
  3281a8:	447c      	add	r4, pc
  3281aa:	1c15      	adds	r5, r2, #0
  3281ac:	2a01      	cmp	r2, #1
  3281ae:	d033      	beq.n	328218 <_ZN6Player20addDistanceTravelledEfi+0x7c>
  3281b0:	2a01      	cmp	r2, #1
  3281b2:	dd46      	ble.n	328242 <_ZN6Player20addDistanceTravelledEfi+0xa6>
  3281b4:	2a02      	cmp	r2, #2
  3281b6:	d004      	beq.n	3281c2 <_ZN6Player20addDistanceTravelledEfi+0x26>
  3281b8:	2a03      	cmp	r2, #3
  3281ba:	d018      	beq.n	3281ee <_ZN6Player20addDistanceTravelledEfi+0x52>
  3281bc:	bc04      	pop	{r2}
  3281be:	4690      	mov	r8, r2
  3281c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3281c2:	25f5      	movs	r5, #245
  3281c4:	00ed      	lsls	r5, r5, #3
  3281c6:	5940      	ldr	r0, [r0, r5]
  3281c8:	f756 ede2 	blx	27ed90 <_stack+0x1fed90>
  3281cc:	1c39      	adds	r1, r7, #0
  3281ce:	f756 ef06 	blx	27efdc <_stack+0x1fefdc>
  3281d2:	f756 ebe0 	blx	27e994 <_stack+0x1fe994>
  3281d6:	4b29      	ldr	r3, [pc, #164]	(32827c <_ZN6Player20addDistanceTravelledEfi+0xe0>)
  3281d8:	5170      	str	r0, [r6, r5]
  3281da:	4298      	cmp	r0, r3
  3281dc:	ddee      	ble.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  3281de:	2300      	movs	r3, #0
  3281e0:	5173      	str	r3, [r6, r5]
  3281e2:	4b27      	ldr	r3, [pc, #156]	(328280 <_ZN6Player20addDistanceTravelledEfi+0xe4>)
  3281e4:	58e3      	ldr	r3, [r4, r3]
  3281e6:	6818      	ldr	r0, [r3, #0]
  3281e8:	f7a5 f9fa 	bl	2cd5e0 <_ZN18AchievementManager23recordDistanceByChopperEv>
  3281ec:	e7e6      	b.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  3281ee:	4d25      	ldr	r5, [pc, #148]	(328284 <_ZN6Player20addDistanceTravelledEfi+0xe8>)
  3281f0:	5940      	ldr	r0, [r0, r5]
  3281f2:	f756 edce 	blx	27ed90 <_stack+0x1fed90>
  3281f6:	1c39      	adds	r1, r7, #0
  3281f8:	f756 eef0 	blx	27efdc <_stack+0x1fefdc>
  3281fc:	f756 ebca 	blx	27e994 <_stack+0x1fe994>
  328200:	4b1e      	ldr	r3, [pc, #120]	(32827c <_ZN6Player20addDistanceTravelledEfi+0xe0>)
  328202:	5170      	str	r0, [r6, r5]
  328204:	4298      	cmp	r0, r3
  328206:	ddd9      	ble.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  328208:	2300      	movs	r3, #0
  32820a:	5173      	str	r3, [r6, r5]
  32820c:	4b1c      	ldr	r3, [pc, #112]	(328280 <_ZN6Player20addDistanceTravelledEfi+0xe4>)
  32820e:	58e3      	ldr	r3, [r4, r3]
  328210:	6818      	ldr	r0, [r3, #0]
  328212:	f7a5 f9df 	bl	2cd5d4 <_ZN18AchievementManager20recordDistanceByBoatEv>
  328216:	e7d1      	b.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  328218:	4d1b      	ldr	r5, [pc, #108]	(328288 <_ZN6Player20addDistanceTravelledEfi+0xec>)
  32821a:	5940      	ldr	r0, [r0, r5]
  32821c:	f756 edb8 	blx	27ed90 <_stack+0x1fed90>
  328220:	1c39      	adds	r1, r7, #0
  328222:	f756 eedc 	blx	27efdc <_stack+0x1fefdc>
  328226:	f756 ebb6 	blx	27e994 <_stack+0x1fe994>
  32822a:	4b14      	ldr	r3, [pc, #80]	(32827c <_ZN6Player20addDistanceTravelledEfi+0xe0>)
  32822c:	5170      	str	r0, [r6, r5]
  32822e:	4298      	cmp	r0, r3
  328230:	ddc4      	ble.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  328232:	2300      	movs	r3, #0
  328234:	5173      	str	r3, [r6, r5]
  328236:	4b12      	ldr	r3, [pc, #72]	(328280 <_ZN6Player20addDistanceTravelledEfi+0xe4>)
  328238:	58e3      	ldr	r3, [r4, r3]
  32823a:	6818      	ldr	r0, [r3, #0]
  32823c:	f7a5 f9d6 	bl	2cd5ec <_ZN18AchievementManager23recordDistanceByCarBikeEv>
  328240:	e7bc      	b.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  328242:	2a00      	cmp	r2, #0
  328244:	d1ba      	bne.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  328246:	23f4      	movs	r3, #244
  328248:	00db      	lsls	r3, r3, #3
  32824a:	58c0      	ldr	r0, [r0, r3]
  32824c:	4698      	mov	r8, r3
  32824e:	f756 eda0 	blx	27ed90 <_stack+0x1fed90>
  328252:	1c39      	adds	r1, r7, #0
  328254:	f756 eec2 	blx	27efdc <_stack+0x1fefdc>
  328258:	f756 eb9c 	blx	27e994 <_stack+0x1fe994>
  32825c:	4643      	mov	r3, r8
  32825e:	50f0      	str	r0, [r6, r3]
  328260:	4b06      	ldr	r3, [pc, #24]	(32827c <_ZN6Player20addDistanceTravelledEfi+0xe0>)
  328262:	4298      	cmp	r0, r3
  328264:	ddaa      	ble.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  328266:	4643      	mov	r3, r8
  328268:	50f5      	str	r5, [r6, r3]
  32826a:	4b05      	ldr	r3, [pc, #20]	(328280 <_ZN6Player20addDistanceTravelledEfi+0xe4>)
  32826c:	58e3      	ldr	r3, [r4, r3]
  32826e:	6818      	ldr	r0, [r3, #0]
  328270:	f7a5 f9c2 	bl	2cd5f8 <_ZN18AchievementManager20recordDistanceOnFootEv>
  328274:	e7a2      	b.n	3281bc <_ZN6Player20addDistanceTravelledEfi+0x20>
  328276:	46c0      	nop			(mov r8, r8)
  328278:	0034b9dc 	.word	0x0034b9dc
  32827c:	0001869f 	.word	0x0001869f
  328280:	00000950 	.word	0x00000950
  328284:	000007ac 	.word	0x000007ac
  328288:	000007a4 	.word	0x000007a4
