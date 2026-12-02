/* _ZNK18AchievementManager24getAchievementRuleFromIDEi
 * AchievementManager::getAchievementRuleFromID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66521
 * Address: 0x002ccc19  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66521
 * Status: analysis listing
 */

002ccc18 <_ZNK18AchievementManager24getAchievementRuleFromIDEi>:
  2ccc18:	4b04      	ldr	r3, [pc, #16]	(2ccc2c <_ZNK18AchievementManager24getAchievementRuleFromIDEi+0x14>)
  2ccc1a:	4a05      	ldr	r2, [pc, #20]	(2ccc30 <_ZNK18AchievementManager24getAchievementRuleFromIDEi+0x18>)
  2ccc1c:	00c8      	lsls	r0, r1, #3
  2ccc1e:	447b      	add	r3, pc
  2ccc20:	589b      	ldr	r3, [r3, r2]
  2ccc22:	1a41      	subs	r1, r0, r1
  2ccc24:	0089      	lsls	r1, r1, #2
  2ccc26:	6818      	ldr	r0, [r3, #0]
  2ccc28:	1840      	adds	r0, r0, r1
  2ccc2a:	4770      	bx	lr
  2ccc2c:	003a6f66 	.word	0x003a6f66
  2ccc30:	00001bd8 	.word	0x00001bd8
