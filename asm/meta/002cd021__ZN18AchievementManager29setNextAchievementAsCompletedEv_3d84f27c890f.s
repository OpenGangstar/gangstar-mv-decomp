/* _ZN18AchievementManager29setNextAchievementAsCompletedEv
 * AchievementManager::setNextAchievementAsCompleted()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46261
 * Address: 0x002cd021  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46261
 * Status: analysis listing
 */

002cd020 <_ZN18AchievementManager29setNextAchievementAsCompletedEv>:
  2cd020:	b570      	push	{r4, r5, r6, lr}
  2cd022:	4b0e      	ldr	r3, [pc, #56]	(2cd05c <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x3c>)
  2cd024:	4a0e      	ldr	r2, [pc, #56]	(2cd060 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x40>)
  2cd026:	447b      	add	r3, pc
  2cd028:	589a      	ldr	r2, [r3, r2]
  2cd02a:	6814      	ldr	r4, [r2, #0]
  2cd02c:	2c00      	cmp	r4, #0
  2cd02e:	dd10      	ble.n	2cd052 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x32>
  2cd030:	4a0c      	ldr	r2, [pc, #48]	(2cd064 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x44>)
  2cd032:	2100      	movs	r1, #0
  2cd034:	589b      	ldr	r3, [r3, r2]
  2cd036:	681b      	ldr	r3, [r3, #0]
  2cd038:	695a      	ldr	r2, [r3, #20]
  2cd03a:	0795      	lsls	r5, r2, #30
  2cd03c:	d50a      	bpl.n	2cd054 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x34>
  2cd03e:	2100      	movs	r1, #0
  2cd040:	2502      	movs	r5, #2
  2cd042:	e003      	b.n	2cd04c <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x2c>
  2cd044:	6b1a      	ldr	r2, [r3, #48]
  2cd046:	331c      	adds	r3, #28
  2cd048:	422a      	tst	r2, r5
  2cd04a:	d003      	beq.n	2cd054 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x34>
  2cd04c:	3101      	adds	r1, #1
  2cd04e:	42a1      	cmp	r1, r4
  2cd050:	dbf8      	blt.n	2cd044 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x24>
  2cd052:	bd70      	pop	{r4, r5, r6, pc}
  2cd054:	f7ff ffca 	bl	2ccfec <_ZN18AchievementManager19completeAchievementEi>
  2cd058:	e7fb      	b.n	2cd052 <_ZN18AchievementManager29setNextAchievementAsCompletedEv+0x32>
  2cd05a:	46c0      	nop			(mov r8, r8)
  2cd05c:	003a6b5e 	.word	0x003a6b5e
  2cd060:	00001ae4 	.word	0x00001ae4
  2cd064:	00002bc8 	.word	0x00002bc8
