/* _ZNK18AchievementManager13getStatFromIDEi
 * AchievementManager::getStatFromID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70872
 * Address: 0x002ccc35  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70872
 * Status: analysis listing
 */

002ccc34 <_ZNK18AchievementManager13getStatFromIDEi>:
  2ccc34:	4b04      	ldr	r3, [pc, #16]	(2ccc48 <_ZNK18AchievementManager13getStatFromIDEi+0x14>)
  2ccc36:	4a05      	ldr	r2, [pc, #20]	(2ccc4c <_ZNK18AchievementManager13getStatFromIDEi+0x18>)
  2ccc38:	00c8      	lsls	r0, r1, #3
  2ccc3a:	447b      	add	r3, pc
  2ccc3c:	589b      	ldr	r3, [r3, r2]
  2ccc3e:	1a41      	subs	r1, r0, r1
  2ccc40:	0089      	lsls	r1, r1, #2
  2ccc42:	6818      	ldr	r0, [r3, #0]
  2ccc44:	1840      	adds	r0, r0, r1
  2ccc46:	4770      	bx	lr
  2ccc48:	003a6f4a 	.word	0x003a6f4a
  2ccc4c:	00001b1c 	.word	0x00001b1c
