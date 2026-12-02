/* _ZN18AchievementManager12recordAllCarEi
 * AchievementManager::recordAllCar(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60516
 * Address: 0x002cd399  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60516
 * Status: analysis listing
 */

002cd398 <_ZN18AchievementManager12recordAllCarEi>:
  2cd398:	b510      	push	{r4, lr}
  2cd39a:	4b0a      	ldr	r3, [pc, #40]	(2cd3c4 <_ZN18AchievementManager12recordAllCarEi+0x2c>)
  2cd39c:	447b      	add	r3, pc
  2cd39e:	1c4a      	adds	r2, r1, #1
  2cd3a0:	d00e      	beq.n	2cd3c0 <_ZN18AchievementManager12recordAllCarEi+0x28>
  2cd3a2:	4a09      	ldr	r2, [pc, #36]	(2cd3c8 <_ZN18AchievementManager12recordAllCarEi+0x30>)
  2cd3a4:	589b      	ldr	r3, [r3, r2]
  2cd3a6:	22fc      	movs	r2, #252
  2cd3a8:	0092      	lsls	r2, r2, #2
  2cd3aa:	681b      	ldr	r3, [r3, #0]
  2cd3ac:	189b      	adds	r3, r3, r2
  2cd3ae:	2201      	movs	r2, #1
  2cd3b0:	408a      	lsls	r2, r1
  2cd3b2:	1c11      	adds	r1, r2, #0
  2cd3b4:	68da      	ldr	r2, [r3, #12]
  2cd3b6:	4311      	orrs	r1, r2
  2cd3b8:	60d9      	str	r1, [r3, #12]
  2cd3ba:	2124      	movs	r1, #36
  2cd3bc:	f7ff fef0 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2cd3c0:	bd10      	pop	{r4, pc}
  2cd3c2:	46c0      	nop			(mov r8, r8)
  2cd3c4:	003a67e8 	.word	0x003a67e8
  2cd3c8:	00001b1c 	.word	0x00001b1c
