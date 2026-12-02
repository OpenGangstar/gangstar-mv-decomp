/* _ZN18AchievementManager27hasNewCompletedAchievementsEv
 * AchievementManager::hasNewCompletedAchievements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55647
 * Address: 0x002ccd71  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55647
 * Status: analysis listing
 */

002ccd70 <_ZN18AchievementManager27hasNewCompletedAchievementsEv>:
  2ccd70:	4b08      	ldr	r3, [pc, #32]	(2ccd94 <_ZN18AchievementManager27hasNewCompletedAchievementsEv+0x24>)
  2ccd72:	4a09      	ldr	r2, [pc, #36]	(2ccd98 <_ZN18AchievementManager27hasNewCompletedAchievementsEv+0x28>)
  2ccd74:	2000      	movs	r0, #0
  2ccd76:	447b      	add	r3, pc
  2ccd78:	5899      	ldr	r1, [r3, r2]
  2ccd7a:	2200      	movs	r2, #0
  2ccd7c:	680b      	ldr	r3, [r1, #0]
  2ccd7e:	428b      	cmp	r3, r1
  2ccd80:	d006      	beq.n	2ccd90 <_ZN18AchievementManager27hasNewCompletedAchievementsEv+0x20>
  2ccd82:	681b      	ldr	r3, [r3, #0]
  2ccd84:	3201      	adds	r2, #1
  2ccd86:	428b      	cmp	r3, r1
  2ccd88:	d1fb      	bne.n	2ccd82 <_ZN18AchievementManager27hasNewCompletedAchievementsEv+0x12>
  2ccd8a:	1c10      	adds	r0, r2, #0
  2ccd8c:	1e42      	subs	r2, r0, #1
  2ccd8e:	4190      	sbcs	r0, r2
  2ccd90:	4770      	bx	lr
  2ccd92:	46c0      	nop			(mov r8, r8)
  2ccd94:	003a6e0e 	.word	0x003a6e0e
  2ccd98:	00002b84 	.word	0x00002b84
