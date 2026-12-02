/* _ZN18AchievementManager13incrementStatEii
 * AchievementManager::incrementStat(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66649
 * Address: 0x002cd419  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66649
 * Status: analysis listing
 */

002cd418 <_ZN18AchievementManager13incrementStatEii>:
  2cd418:	b510      	push	{r4, lr}
  2cd41a:	4b07      	ldr	r3, [pc, #28]	(2cd438 <_ZN18AchievementManager13incrementStatEii+0x20>)
  2cd41c:	4c07      	ldr	r4, [pc, #28]	(2cd43c <_ZN18AchievementManager13incrementStatEii+0x24>)
  2cd41e:	447b      	add	r3, pc
  2cd420:	591c      	ldr	r4, [r3, r4]
  2cd422:	00cb      	lsls	r3, r1, #3
  2cd424:	1a5b      	subs	r3, r3, r1
  2cd426:	6824      	ldr	r4, [r4, #0]
  2cd428:	009b      	lsls	r3, r3, #2
  2cd42a:	18e3      	adds	r3, r4, r3
  2cd42c:	68dc      	ldr	r4, [r3, #12]
  2cd42e:	18a2      	adds	r2, r4, r2
  2cd430:	60da      	str	r2, [r3, #12]
  2cd432:	f7ff feb5 	bl	2cd1a0 <_ZN18AchievementManager10updateStatEi>
  2cd436:	bd10      	pop	{r4, pc}
  2cd438:	003a6766 	.word	0x003a6766
  2cd43c:	00001b1c 	.word	0x00001b1c
