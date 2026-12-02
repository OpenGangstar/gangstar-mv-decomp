/* _ZN18AchievementManager26GetNumAchievementCompletedEv
 * AchievementManager::GetNumAchievementCompleted()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69545
 * Address: 0x002ccd21  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69545
 * Status: analysis listing
 */

002ccd20 <_ZN18AchievementManager26GetNumAchievementCompletedEv>:
  2ccd20:	b570      	push	{r4, r5, r6, lr}
  2ccd22:	4b0b      	ldr	r3, [pc, #44]	(2ccd50 <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x30>)
  2ccd24:	4a0b      	ldr	r2, [pc, #44]	(2ccd54 <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x34>)
  2ccd26:	2000      	movs	r0, #0
  2ccd28:	447b      	add	r3, pc
  2ccd2a:	589a      	ldr	r2, [r3, r2]
  2ccd2c:	6814      	ldr	r4, [r2, #0]
  2ccd2e:	2c00      	cmp	r4, #0
  2ccd30:	dd0d      	ble.n	2ccd4e <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x2e>
  2ccd32:	4a09      	ldr	r2, [pc, #36]	(2ccd58 <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x38>)
  2ccd34:	2502      	movs	r5, #2
  2ccd36:	589b      	ldr	r3, [r3, r2]
  2ccd38:	681a      	ldr	r2, [r3, #0]
  2ccd3a:	2300      	movs	r3, #0
  2ccd3c:	6951      	ldr	r1, [r2, #20]
  2ccd3e:	3301      	adds	r3, #1
  2ccd40:	321c      	adds	r2, #28
  2ccd42:	4029      	ands	r1, r5
  2ccd44:	1e4e      	subs	r6, r1, #1
  2ccd46:	41b1      	sbcs	r1, r6
  2ccd48:	1840      	adds	r0, r0, r1
  2ccd4a:	42a3      	cmp	r3, r4
  2ccd4c:	d1f6      	bne.n	2ccd3c <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x1c>
  2ccd4e:	bd70      	pop	{r4, r5, r6, pc}
  2ccd50:	003a6e5c 	.word	0x003a6e5c
  2ccd54:	00001ae4 	.word	0x00001ae4
  2ccd58:	00002bc8 	.word	0x00002bc8
