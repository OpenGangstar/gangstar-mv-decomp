/* _ZN18AchievementManager14updateMaskStatEii
 * AchievementManager::updateMaskStat(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63102
 * Address: 0x002cd2b1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63102
 * Status: analysis listing
 */

002cd2b0 <_ZN18AchievementManager14updateMaskStatEii>:
  2cd2b0:	b510      	push	{r4, lr}
  2cd2b2:	4b09      	ldr	r3, [pc, #36]	(2cd2d8 <_ZN18AchievementManager14updateMaskStatEii+0x28>)
  2cd2b4:	4c09      	ldr	r4, [pc, #36]	(2cd2dc <_ZN18AchievementManager14updateMaskStatEii+0x2c>)
  2cd2b6:	447b      	add	r3, pc
  2cd2b8:	591c      	ldr	r4, [r3, r4]
  2cd2ba:	00cb      	lsls	r3, r1, #3
  2cd2bc:	1a5b      	subs	r3, r3, r1
  2cd2be:	6824      	ldr	r4, [r4, #0]
  2cd2c0:	009b      	lsls	r3, r3, #2
  2cd2c2:	18e3      	adds	r3, r4, r3
  2cd2c4:	2401      	movs	r4, #1
  2cd2c6:	4094      	lsls	r4, r2
  2cd2c8:	1c22      	adds	r2, r4, #0
  2cd2ca:	68dc      	ldr	r4, [r3, #12]
  2cd2cc:	4322      	orrs	r2, r4
  2cd2ce:	60da      	str	r2, [r3, #12]
  2cd2d0:	f7ff ff66 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2cd2d4:	bd10      	pop	{r4, pc}
  2cd2d6:	46c0      	nop			(mov r8, r8)
  2cd2d8:	003a68ce 	.word	0x003a68ce
  2cd2dc:	00001b1c 	.word	0x00001b1c
