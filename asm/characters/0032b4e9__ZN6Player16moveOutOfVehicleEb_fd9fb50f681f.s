/* _ZN6Player16moveOutOfVehicleEb
 * Player::moveOutOfVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55913
 * Address: 0x0032b4e9  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55913
 * Status: analysis listing
 */

0032b4e8 <_ZN6Player16moveOutOfVehicleEb>:
  32b4e8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32b4ea:	1c04      	adds	r4, r0, #0
  32b4ec:	1d25      	adds	r5, r4, #4
  32b4ee:	1c0e      	adds	r6, r1, #0
  32b4f0:	2101      	movs	r1, #1
  32b4f2:	f7fd ffdb 	bl	3294ac <_ZN6Player11stopDrivingEb>
  32b4f6:	2101      	movs	r1, #1
  32b4f8:	1c32      	adds	r2, r6, #0
  32b4fa:	1c28      	adds	r0, r5, #0
  32b4fc:	f7ea fa78 	bl	3159f0 <_ZN9Character15getOutOfVehicleEbb>
  32b500:	6823      	ldr	r3, [r4, #0]
  32b502:	4e0d      	ldr	r6, [pc, #52]	(32b538 <_ZN6Player16moveOutOfVehicleEb+0x50>)
  32b504:	1c20      	adds	r0, r4, #0
  32b506:	6d5b      	ldr	r3, [r3, #84]
  32b508:	4798      	blx	r3
  32b50a:	1c20      	adds	r0, r4, #0
  32b50c:	f7fc f828 	bl	327560 <_ZN6Player12cleanDrivingEv>
  32b510:	59a3      	ldr	r3, [r4, r6]
  32b512:	2204      	movs	r2, #4
  32b514:	2700      	movs	r7, #0
  32b516:	4393      	bics	r3, r2
  32b518:	51a3      	str	r3, [r4, r6]
  32b51a:	4b08      	ldr	r3, [pc, #32]	(32b53c <_ZN6Player16moveOutOfVehicleEb+0x54>)
  32b51c:	1c28      	adds	r0, r5, #0
  32b51e:	50e7      	str	r7, [r4, r3]
  32b520:	f7e5 fad0 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  32b524:	51a7      	str	r7, [r4, r6]
  32b526:	1c28      	adds	r0, r5, #0
  32b528:	f7eb f882 	bl	316630 <_ZN9Character8goToIdleEv>
  32b52c:	6823      	ldr	r3, [r4, #0]
  32b52e:	1c20      	adds	r0, r4, #0
  32b530:	2100      	movs	r1, #0
  32b532:	6b5b      	ldr	r3, [r3, #52]
  32b534:	4798      	blx	r3
  32b536:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32b538:	00000464 	.word	0x00000464
  32b53c:	00000674 	.word	0x00000674
