/* _ZN18AchievementManager9clearStatEi
 * AchievementManager::clearStat(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57765
 * Address: 0x002cd3cd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57765
 * Status: analysis listing
 */

002cd3cc <_ZN18AchievementManager9clearStatEi>:
  2cd3cc:	b510      	push	{r4, lr}
  2cd3ce:	4b07      	ldr	r3, [pc, #28]	(2cd3ec <_ZN18AchievementManager9clearStatEi+0x20>)
  2cd3d0:	4a07      	ldr	r2, [pc, #28]	(2cd3f0 <_ZN18AchievementManager9clearStatEi+0x24>)
  2cd3d2:	447b      	add	r3, pc
  2cd3d4:	589b      	ldr	r3, [r3, r2]
  2cd3d6:	681a      	ldr	r2, [r3, #0]
  2cd3d8:	00cb      	lsls	r3, r1, #3
  2cd3da:	1a5b      	subs	r3, r3, r1
  2cd3dc:	009b      	lsls	r3, r3, #2
  2cd3de:	18d3      	adds	r3, r2, r3
  2cd3e0:	2200      	movs	r2, #0
  2cd3e2:	60da      	str	r2, [r3, #12]
  2cd3e4:	f7ff fedc 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2cd3e8:	bd10      	pop	{r4, pc}
  2cd3ea:	46c0      	nop			(mov r8, r8)
  2cd3ec:	003a67b2 	.word	0x003a67b2
  2cd3f0:	00001b1c 	.word	0x00001b1c
