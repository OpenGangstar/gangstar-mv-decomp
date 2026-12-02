/* _ZN9Character15openVehicleDoorEb
 * Character::openVehicleDoor(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66425
 * Address: 0x00317645  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66425
 * Status: analysis listing
 */

00317644 <_ZN9Character15openVehicleDoorEb>:
  317644:	b570      	push	{r4, r5, r6, lr}
  317646:	23ab      	movs	r3, #171
  317648:	00db      	lsls	r3, r3, #3
  31764a:	58c3      	ldr	r3, [r0, r3]
  31764c:	b084      	sub	sp, #16
  31764e:	1c04      	adds	r4, r0, #0
  317650:	1c0e      	adds	r6, r1, #0
  317652:	2b00      	cmp	r3, #0
  317654:	d014      	beq.n	317680 <_ZN9Character15openVehicleDoorEb+0x3c>
  317656:	f7f4 fefb 	bl	30c450 <_ZNK9Character8isPlayerEv>
  31765a:	2800      	cmp	r0, #0
  31765c:	d112      	bne.n	317684 <_ZN9Character15openVehicleDoorEb+0x40>
  31765e:	25ab      	movs	r5, #171
  317660:	1c20      	adds	r0, r4, #0
  317662:	2101      	movs	r1, #1
  317664:	00ed      	lsls	r5, r5, #3
  317666:	f7ff ff39 	bl	3174dc <_ZN9Character12changeWeaponEi>
  31766a:	5960      	ldr	r0, [r4, r5]
  31766c:	f030 fb76 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  317670:	2e00      	cmp	r6, #0
  317672:	d014      	beq.n	31769e <_ZN9Character15openVehicleDoorEb+0x5a>
  317674:	5960      	ldr	r0, [r4, r5]
  317676:	2101      	movs	r1, #1
  317678:	f02e fe88 	bl	34638c <_ZNK7Vehicle12isDoorClosedEb>
  31767c:	2800      	cmp	r0, #0
  31767e:	d128      	bne.n	3176d2 <_ZN9Character15openVehicleDoorEb+0x8e>
  317680:	b004      	add	sp, #16
  317682:	bd70      	pop	{r4, r5, r6, pc}
  317684:	6822      	ldr	r2, [r4, #0]
  317686:	23f8      	movs	r3, #248
  317688:	25ab      	movs	r5, #171
  31768a:	1c20      	adds	r0, r4, #0
  31768c:	58d3      	ldr	r3, [r2, r3]
  31768e:	2101      	movs	r1, #1
  317690:	00ed      	lsls	r5, r5, #3
  317692:	4798      	blx	r3
  317694:	5960      	ldr	r0, [r4, r5]
  317696:	f030 fb61 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  31769a:	2e00      	cmp	r6, #0
  31769c:	d1ea      	bne.n	317674 <_ZN9Character15openVehicleDoorEb+0x30>
  31769e:	5960      	ldr	r0, [r4, r5]
  3176a0:	2100      	movs	r1, #0
  3176a2:	f02e fe73 	bl	34638c <_ZNK7Vehicle12isDoorClosedEb>
  3176a6:	2800      	cmp	r0, #0
  3176a8:	d0ea      	beq.n	317680 <_ZN9Character15openVehicleDoorEb+0x3c>
  3176aa:	6822      	ldr	r2, [r4, #0]
  3176ac:	2106      	movs	r1, #6
  3176ae:	9100      	str	r1, [sp, #0]
  3176b0:	23c4      	movs	r3, #196
  3176b2:	217d      	movs	r1, #125
  3176b4:	9101      	str	r1, [sp, #4]
  3176b6:	9602      	str	r6, [sp, #8]
  3176b8:	005b      	lsls	r3, r3, #1
  3176ba:	58d6      	ldr	r6, [r2, r3]
  3176bc:	22fe      	movs	r2, #254
  3176be:	1c20      	adds	r0, r4, #0
  3176c0:	2120      	movs	r1, #32
  3176c2:	0592      	lsls	r2, r2, #22
  3176c4:	2300      	movs	r3, #0
  3176c6:	47b0      	blx	r6
  3176c8:	5960      	ldr	r0, [r4, r5]
  3176ca:	2100      	movs	r1, #0
  3176cc:	f034 feee 	bl	34c4ac <_ZN7Vehicle8openDoorEb>
  3176d0:	e7d6      	b.n	317680 <_ZN9Character15openVehicleDoorEb+0x3c>
  3176d2:	2106      	movs	r1, #6
  3176d4:	6822      	ldr	r2, [r4, #0]
  3176d6:	9100      	str	r1, [sp, #0]
  3176d8:	217d      	movs	r1, #125
  3176da:	9101      	str	r1, [sp, #4]
  3176dc:	23c4      	movs	r3, #196
  3176de:	2100      	movs	r1, #0
  3176e0:	9102      	str	r1, [sp, #8]
  3176e2:	005b      	lsls	r3, r3, #1
  3176e4:	58d6      	ldr	r6, [r2, r3]
  3176e6:	22fe      	movs	r2, #254
  3176e8:	1c20      	adds	r0, r4, #0
  3176ea:	211f      	movs	r1, #31
  3176ec:	0592      	lsls	r2, r2, #22
  3176ee:	2300      	movs	r3, #0
  3176f0:	47b0      	blx	r6
  3176f2:	5960      	ldr	r0, [r4, r5]
  3176f4:	2101      	movs	r1, #1
  3176f6:	f034 fed9 	bl	34c4ac <_ZN7Vehicle8openDoorEb>
  3176fa:	e7c1      	b.n	317680 <_ZN9Character15openVehicleDoorEb+0x3c>
