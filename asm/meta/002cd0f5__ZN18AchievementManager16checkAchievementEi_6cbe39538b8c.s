/* _ZN18AchievementManager16checkAchievementEi
 * AchievementManager::checkAchievement(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48108
 * Address: 0x002cd0f5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48108
 * Status: analysis listing
 */

002cd0f4 <_ZN18AchievementManager16checkAchievementEi>:
  2cd0f4:	b570      	push	{r4, r5, r6, lr}
  2cd0f6:	4b0e      	ldr	r3, [pc, #56]	(2cd130 <_ZN18AchievementManager16checkAchievementEi+0x3c>)
  2cd0f8:	4a0e      	ldr	r2, [pc, #56]	(2cd134 <_ZN18AchievementManager16checkAchievementEi+0x40>)
  2cd0fa:	00cd      	lsls	r5, r1, #3
  2cd0fc:	447b      	add	r3, pc
  2cd0fe:	589b      	ldr	r3, [r3, r2]
  2cd100:	1a6d      	subs	r5, r5, r1
  2cd102:	00ad      	lsls	r5, r5, #2
  2cd104:	681b      	ldr	r3, [r3, #0]
  2cd106:	1c06      	adds	r6, r0, #0
  2cd108:	1c0c      	adds	r4, r1, #0
  2cd10a:	195d      	adds	r5, r3, r5
  2cd10c:	696b      	ldr	r3, [r5, #20]
  2cd10e:	079a      	lsls	r2, r3, #30
  2cd110:	d500      	bpl.n	2cd114 <_ZN18AchievementManager16checkAchievementEi+0x20>
  2cd112:	bd70      	pop	{r4, r5, r6, pc}
  2cd114:	1c29      	adds	r1, r5, #0
  2cd116:	f7ff ffa7 	bl	2cd068 <_ZNK18AchievementManager8evaluateERNS_11AchievementE>
  2cd11a:	2800      	cmp	r0, #0
  2cd11c:	d0f9      	beq.n	2cd112 <_ZN18AchievementManager16checkAchievementEi+0x1e>
  2cd11e:	1c30      	adds	r0, r6, #0
  2cd120:	1c29      	adds	r1, r5, #0
  2cd122:	f7ff ff39 	bl	2ccf98 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementE>
  2cd126:	1c20      	adds	r0, r4, #0
  2cd128:	f7ff fd64 	bl	2ccbf4 <_Z12uploadTrophyi>
  2cd12c:	e7f1      	b.n	2cd112 <_ZN18AchievementManager16checkAchievementEi+0x1e>
  2cd12e:	46c0      	nop			(mov r8, r8)
  2cd130:	003a6a88 	.word	0x003a6a88
  2cd134:	00002bc8 	.word	0x00002bc8
