/* _ZN18AchievementManager10updateStatEi
 * AchievementManager::updateStat(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70149
 * Address: 0x002cd1a1  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70149
 * Status: analysis listing
 */

002cd1a0 <_ZN18AchievementManager10updateStatEi>:
  2cd1a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2cd1a2:	4657      	mov	r7, sl
  2cd1a4:	4646      	mov	r6, r8
  2cd1a6:	b4c0      	push	{r6, r7}
  2cd1a8:	4d11      	ldr	r5, [pc, #68]	(2cd1f0 <_ZN18AchievementManager10updateStatEi+0x50>)
  2cd1aa:	4f12      	ldr	r7, [pc, #72]	(2cd1f4 <_ZN18AchievementManager10updateStatEi+0x54>)
  2cd1ac:	00cb      	lsls	r3, r1, #3
  2cd1ae:	447d      	add	r5, pc
  2cd1b0:	1a59      	subs	r1, r3, r1
  2cd1b2:	59eb      	ldr	r3, [r5, r7]
  2cd1b4:	0089      	lsls	r1, r1, #2
  2cd1b6:	4688      	mov	r8, r1
  2cd1b8:	681a      	ldr	r2, [r3, #0]
  2cd1ba:	4682      	mov	sl, r0
  2cd1bc:	4442      	add	r2, r8
  2cd1be:	6913      	ldr	r3, [r2, #16]
  2cd1c0:	6956      	ldr	r6, [r2, #20]
  2cd1c2:	1af6      	subs	r6, r6, r3
  2cd1c4:	10b6      	asrs	r6, r6, #2
  2cd1c6:	2e00      	cmp	r6, #0
  2cd1c8:	dd0d      	ble.n	2cd1e6 <_ZN18AchievementManager10updateStatEi+0x46>
  2cd1ca:	2400      	movs	r4, #0
  2cd1cc:	e003      	b.n	2cd1d6 <_ZN18AchievementManager10updateStatEi+0x36>
  2cd1ce:	59eb      	ldr	r3, [r5, r7]
  2cd1d0:	681b      	ldr	r3, [r3, #0]
  2cd1d2:	4443      	add	r3, r8
  2cd1d4:	691b      	ldr	r3, [r3, #16]
  2cd1d6:	00a2      	lsls	r2, r4, #2
  2cd1d8:	58d1      	ldr	r1, [r2, r3]
  2cd1da:	4650      	mov	r0, sl
  2cd1dc:	3401      	adds	r4, #1
  2cd1de:	f7ff ffab 	bl	2cd138 <_ZN18AchievementManager10updateRuleEi>
  2cd1e2:	42b4      	cmp	r4, r6
  2cd1e4:	dbf3      	blt.n	2cd1ce <_ZN18AchievementManager10updateStatEi+0x2e>
  2cd1e6:	bc0c      	pop	{r2, r3}
  2cd1e8:	4690      	mov	r8, r2
  2cd1ea:	469a      	mov	sl, r3
  2cd1ec:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2cd1ee:	46c0      	nop			(mov r8, r8)
  2cd1f0:	003a69d6 	.word	0x003a69d6
  2cd1f4:	00001b1c 	.word	0x00001b1c
