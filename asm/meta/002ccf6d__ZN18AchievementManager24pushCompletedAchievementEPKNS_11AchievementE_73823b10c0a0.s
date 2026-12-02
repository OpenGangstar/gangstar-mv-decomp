/* _ZN18AchievementManager24pushCompletedAchievementEPKNS_11AchievementE
 * AchievementManager::pushCompletedAchievement(AchievementManager::Achievement const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54650
 * Address: 0x002ccf6d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54650
 * Status: analysis listing
 */

002ccf6c <_ZN18AchievementManager24pushCompletedAchievementEPKNS_11AchievementE>:
  2ccf6c:	b570      	push	{r4, r5, r6, lr}
  2ccf6e:	4b08      	ldr	r3, [pc, #32]	(2ccf90 <_ZN18AchievementManager24pushCompletedAchievementEPKNS_11AchievementE+0x24>)
  2ccf70:	4a08      	ldr	r2, [pc, #32]	(2ccf94 <_ZN18AchievementManager24pushCompletedAchievementEPKNS_11AchievementE+0x28>)
  2ccf72:	200c      	movs	r0, #12
  2ccf74:	447b      	add	r3, pc
  2ccf76:	589b      	ldr	r3, [r3, r2]
  2ccf78:	1c0d      	adds	r5, r1, #0
  2ccf7a:	681c      	ldr	r4, [r3, #0]
  2ccf7c:	f7b4 fb94 	bl	2816a8 <_Z11CustomAllocj>
  2ccf80:	6085      	str	r5, [r0, #8]
  2ccf82:	6863      	ldr	r3, [r4, #4]
  2ccf84:	6004      	str	r4, [r0, #0]
  2ccf86:	6043      	str	r3, [r0, #4]
  2ccf88:	6018      	str	r0, [r3, #0]
  2ccf8a:	6060      	str	r0, [r4, #4]
  2ccf8c:	bd70      	pop	{r4, r5, r6, pc}
  2ccf8e:	46c0      	nop			(mov r8, r8)
  2ccf90:	003a6c10 	.word	0x003a6c10
  2ccf94:	00002b84 	.word	0x00002b84
