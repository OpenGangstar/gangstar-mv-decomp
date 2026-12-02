/* _ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle
 * AchievementManager::recordDestroyedVehicle(Vehicle const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50007
 * Address: 0x002cd511  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50007
 * Status: analysis listing
 */

002cd510 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle>:
  2cd510:	b510      	push	{r4, lr}
  2cd512:	210c      	movs	r1, #12
  2cd514:	2201      	movs	r2, #1
  2cd516:	4c06      	ldr	r4, [pc, #24]	(2cd530 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle+0x20>)
  2cd518:	f7ff ff7e 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd51c:	4b05      	ldr	r3, [pc, #20]	(2cd534 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle+0x24>)
  2cd51e:	447c      	add	r4, pc
  2cd520:	58e3      	ldr	r3, [r4, r3]
  2cd522:	6818      	ldr	r0, [r3, #0]
  2cd524:	3051      	adds	r0, #81
  2cd526:	30ff      	adds	r0, #255
  2cd528:	f7ff fb66 	bl	2ccbf8 <_ZNK18AchievementManager4Stat8getValueEv>
  2cd52c:	bd10      	pop	{r4, pc}
  2cd52e:	46c0      	nop			(mov r8, r8)
  2cd530:	003a6666 	.word	0x003a6666
  2cd534:	00001b1c 	.word	0x00001b1c
