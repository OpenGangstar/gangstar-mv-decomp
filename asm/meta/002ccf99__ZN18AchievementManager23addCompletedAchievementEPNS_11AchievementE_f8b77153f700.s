/* _ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementE
 * AchievementManager::addCompletedAchievement(AchievementManager::Achievement*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64340
 * Address: 0x002ccf99  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64340
 * Status: analysis listing
 */

002ccf98 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementE>:
  2ccf98:	b570      	push	{r4, r5, r6, lr}
  2ccf9a:	b082      	sub	sp, #8
  2ccf9c:	1c06      	adds	r6, r0, #0
  2ccf9e:	200c      	movs	r0, #12
  2ccfa0:	1c0d      	adds	r5, r1, #0
  2ccfa2:	f7b4 fb81 	bl	2816a8 <_Z11CustomAllocj>
  2ccfa6:	4c0f      	ldr	r4, [pc, #60]	(2ccfe4 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementE+0x4c>)
  2ccfa8:	4b0f      	ldr	r3, [pc, #60]	(2ccfe8 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementE+0x50>)
  2ccfaa:	6085      	str	r5, [r0, #8]
  2ccfac:	447c      	add	r4, pc
  2ccfae:	58e3      	ldr	r3, [r4, r3]
  2ccfb0:	685a      	ldr	r2, [r3, #4]
  2ccfb2:	6003      	str	r3, [r0, #0]
  2ccfb4:	6042      	str	r2, [r0, #4]
  2ccfb6:	6010      	str	r0, [r2, #0]
  2ccfb8:	6058      	str	r0, [r3, #4]
  2ccfba:	f7cd fefb 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2ccfbe:	2800      	cmp	r0, #0
  2ccfc0:	d002      	beq.n	2ccfc8 <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementE+0x30>
  2ccfc2:	1c30      	adds	r0, r6, #0
  2ccfc4:	f7ff feec 	bl	2ccda0 <_ZN18AchievementManager18updateProgressStatEv>
  2ccfc8:	4668      	mov	r0, sp
  2ccfca:	f7fe ff3d 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2ccfce:	f7fe f915 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  2ccfd2:	1c01      	adds	r1, r0, #0
  2ccfd4:	4668      	mov	r0, sp
  2ccfd6:	f7fe fba5 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  2ccfda:	4668      	mov	r0, sp
  2ccfdc:	f7fe ff0a 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2ccfe0:	b002      	add	sp, #8
  2ccfe2:	bd70      	pop	{r4, r5, r6, pc}
  2ccfe4:	003a6bd8 	.word	0x003a6bd8
  2ccfe8:	00002b84 	.word	0x00002b84
