/* _ZN18AchievementManager19completeAchievementEi
 * AchievementManager::completeAchievement(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62965
 * Address: 0x002ccfed  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62965
 * Status: analysis listing
 */

002ccfec <_ZN18AchievementManager19completeAchievementEi>:
  2ccfec:	b510      	push	{r4, lr}
  2ccfee:	4b0a      	ldr	r3, [pc, #40]	(2cd018 <_ZN18AchievementManager19completeAchievementEi+0x2c>)
  2ccff0:	4a0a      	ldr	r2, [pc, #40]	(2cd01c <_ZN18AchievementManager19completeAchievementEi+0x30>)
  2ccff2:	1c0c      	adds	r4, r1, #0
  2ccff4:	447b      	add	r3, pc
  2ccff6:	589b      	ldr	r3, [r3, r2]
  2ccff8:	00c9      	lsls	r1, r1, #3
  2ccffa:	1b09      	subs	r1, r1, r4
  2ccffc:	681b      	ldr	r3, [r3, #0]
  2ccffe:	0089      	lsls	r1, r1, #2
  2cd000:	1859      	adds	r1, r3, r1
  2cd002:	694a      	ldr	r2, [r1, #20]
  2cd004:	2302      	movs	r3, #2
  2cd006:	4313      	orrs	r3, r2
  2cd008:	614b      	str	r3, [r1, #20]
  2cd00a:	f7ff ffc5 	bl	2ccf98 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementE>
  2cd00e:	1c20      	adds	r0, r4, #0
  2cd010:	f7ff fdf0 	bl	2ccbf4 <_Z12uploadTrophyi>
  2cd014:	bd10      	pop	{r4, pc}
  2cd016:	46c0      	nop			(mov r8, r8)
  2cd018:	003a6b90 	.word	0x003a6b90
  2cd01c:	00002bc8 	.word	0x00002bc8
