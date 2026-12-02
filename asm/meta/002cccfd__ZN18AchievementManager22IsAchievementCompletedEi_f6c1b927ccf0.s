/* _ZN18AchievementManager22IsAchievementCompletedEi
 * AchievementManager::IsAchievementCompleted(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56876
 * Address: 0x002cccfd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56876
 * Status: analysis listing
 */

002cccfc <_ZN18AchievementManager22IsAchievementCompletedEi>:
  2cccfc:	4b06      	ldr	r3, [pc, #24]	(2ccd18 <_ZN18AchievementManager22IsAchievementCompletedEi+0x1c>)
  2cccfe:	4a07      	ldr	r2, [pc, #28]	(2ccd1c <_ZN18AchievementManager22IsAchievementCompletedEi+0x20>)
  2ccd00:	447b      	add	r3, pc
  2ccd02:	589b      	ldr	r3, [r3, r2]
  2ccd04:	00ca      	lsls	r2, r1, #3
  2ccd06:	1a51      	subs	r1, r2, r1
  2ccd08:	681b      	ldr	r3, [r3, #0]
  2ccd0a:	0089      	lsls	r1, r1, #2
  2ccd0c:	1859      	adds	r1, r3, r1
  2ccd0e:	6948      	ldr	r0, [r1, #20]
  2ccd10:	0780      	lsls	r0, r0, #30
  2ccd12:	0fc0      	lsrs	r0, r0, #31
  2ccd14:	4770      	bx	lr
  2ccd16:	46c0      	nop			(mov r8, r8)
  2ccd18:	003a6e84 	.word	0x003a6e84
  2ccd1c:	00002bc8 	.word	0x00002bc8
