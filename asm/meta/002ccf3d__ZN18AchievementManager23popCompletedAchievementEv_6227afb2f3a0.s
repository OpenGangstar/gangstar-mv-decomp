/* _ZN18AchievementManager23popCompletedAchievementEv
 * AchievementManager::popCompletedAchievement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60071
 * Address: 0x002ccf3d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60071
 * Status: analysis listing
 */

002ccf3c <_ZN18AchievementManager23popCompletedAchievementEv>:
  2ccf3c:	b510      	push	{r4, lr}
  2ccf3e:	4b09      	ldr	r3, [pc, #36]	(2ccf64 <_ZN18AchievementManager23popCompletedAchievementEv+0x28>)
  2ccf40:	4a09      	ldr	r2, [pc, #36]	(2ccf68 <_ZN18AchievementManager23popCompletedAchievementEv+0x2c>)
  2ccf42:	2400      	movs	r4, #0
  2ccf44:	447b      	add	r3, pc
  2ccf46:	589b      	ldr	r3, [r3, r2]
  2ccf48:	6818      	ldr	r0, [r3, #0]
  2ccf4a:	4298      	cmp	r0, r3
  2ccf4c:	d007      	beq.n	2ccf5e <_ZN18AchievementManager23popCompletedAchievementEv+0x22>
  2ccf4e:	6803      	ldr	r3, [r0, #0]
  2ccf50:	6842      	ldr	r2, [r0, #4]
  2ccf52:	6884      	ldr	r4, [r0, #8]
  2ccf54:	2100      	movs	r1, #0
  2ccf56:	6013      	str	r3, [r2, #0]
  2ccf58:	605a      	str	r2, [r3, #4]
  2ccf5a:	f7b4 fa2d 	bl	2813b8 <_Z10CustomFreePvi>
  2ccf5e:	1c20      	adds	r0, r4, #0
  2ccf60:	bd10      	pop	{r4, pc}
  2ccf62:	46c0      	nop			(mov r8, r8)
  2ccf64:	003a6c40 	.word	0x003a6c40
  2ccf68:	00002b84 	.word	0x00002b84
