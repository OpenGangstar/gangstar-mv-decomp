/* _ZNK18AchievementManager20getAchievementFromIDEi
 * AchievementManager::getAchievementFromID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53722
 * Address: 0x002ccbfd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53722
 * Status: analysis listing
 */

002ccbfc <_ZNK18AchievementManager20getAchievementFromIDEi>:
  2ccbfc:	4b04      	ldr	r3, [pc, #16]	(2ccc10 <_ZNK18AchievementManager20getAchievementFromIDEi+0x14>)
  2ccbfe:	4a05      	ldr	r2, [pc, #20]	(2ccc14 <_ZNK18AchievementManager20getAchievementFromIDEi+0x18>)
  2ccc00:	00c8      	lsls	r0, r1, #3
  2ccc02:	447b      	add	r3, pc
  2ccc04:	589b      	ldr	r3, [r3, r2]
  2ccc06:	1a41      	subs	r1, r0, r1
  2ccc08:	0089      	lsls	r1, r1, #2
  2ccc0a:	6818      	ldr	r0, [r3, #0]
  2ccc0c:	1840      	adds	r0, r0, r1
  2ccc0e:	4770      	bx	lr
  2ccc10:	003a6f82 	.word	0x003a6f82
  2ccc14:	00002bc8 	.word	0x00002bc8
