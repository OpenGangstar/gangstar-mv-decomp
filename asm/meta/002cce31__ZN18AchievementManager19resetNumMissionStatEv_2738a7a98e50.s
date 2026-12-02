/* _ZN18AchievementManager19resetNumMissionStatEv
 * AchievementManager::resetNumMissionStat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56247
 * Address: 0x002cce31  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56247
 * Status: analysis listing
 */

002cce30 <_ZN18AchievementManager19resetNumMissionStatEv>:
  2cce30:	b510      	push	{r4, lr}
  2cce32:	4b06      	ldr	r3, [pc, #24]	(2cce4c <_ZN18AchievementManager19resetNumMissionStatEv+0x1c>)
  2cce34:	4a06      	ldr	r2, [pc, #24]	(2cce50 <_ZN18AchievementManager19resetNumMissionStatEv+0x20>)
  2cce36:	447b      	add	r3, pc
  2cce38:	589b      	ldr	r3, [r3, r2]
  2cce3a:	4a06      	ldr	r2, [pc, #24]	(2cce54 <_ZN18AchievementManager19resetNumMissionStatEv+0x24>)
  2cce3c:	681b      	ldr	r3, [r3, #0]
  2cce3e:	189b      	adds	r3, r3, r2
  2cce40:	2200      	movs	r2, #0
  2cce42:	60da      	str	r2, [r3, #12]
  2cce44:	f7ff ffac 	bl	2ccda0 <_ZN18AchievementManager18updateProgressStatEv>
  2cce48:	bd10      	pop	{r4, pc}
  2cce4a:	46c0      	nop			(mov r8, r8)
  2cce4c:	003a6d4e 	.word	0x003a6d4e
  2cce50:	00001b1c 	.word	0x00001b1c
  2cce54:	000004ec 	.word	0x000004ec
