/* _ZN18AchievementManager17recordWantedLevelEi
 * AchievementManager::recordWantedLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62291
 * Address: 0x002cd375  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62291
 * Status: analysis listing
 */

002cd374 <_ZN18AchievementManager17recordWantedLevelEi>:
  2cd374:	b510      	push	{r4, lr}
  2cd376:	4b06      	ldr	r3, [pc, #24]	(2cd390 <_ZN18AchievementManager17recordWantedLevelEi+0x1c>)
  2cd378:	4a06      	ldr	r2, [pc, #24]	(2cd394 <_ZN18AchievementManager17recordWantedLevelEi+0x20>)
  2cd37a:	447b      	add	r3, pc
  2cd37c:	589b      	ldr	r3, [r3, r2]
  2cd37e:	22ee      	movs	r2, #238
  2cd380:	0092      	lsls	r2, r2, #2
  2cd382:	681b      	ldr	r3, [r3, #0]
  2cd384:	189b      	adds	r3, r3, r2
  2cd386:	60d9      	str	r1, [r3, #12]
  2cd388:	2122      	movs	r1, #34
  2cd38a:	f7ff ff09 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2cd38e:	bd10      	pop	{r4, pc}
  2cd390:	003a680a 	.word	0x003a680a
  2cd394:	00001b1c 	.word	0x00001b1c
