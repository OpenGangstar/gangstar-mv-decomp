/* _ZN18AchievementManager16recordEndChapterEi
 * AchievementManager::recordEndChapter(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48031
 * Address: 0x002cd479  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48031
 * Status: analysis listing
 */

002cd478 <_ZN18AchievementManager16recordEndChapterEi>:
  2cd478:	b510      	push	{r4, lr}
  2cd47a:	2900      	cmp	r1, #0
  2cd47c:	d008      	beq.n	2cd490 <_ZN18AchievementManager16recordEndChapterEi+0x18>
  2cd47e:	2901      	cmp	r1, #1
  2cd480:	d010      	beq.n	2cd4a4 <_ZN18AchievementManager16recordEndChapterEi+0x2c>
  2cd482:	2902      	cmp	r1, #2
  2cd484:	d013      	beq.n	2cd4ae <_ZN18AchievementManager16recordEndChapterEi+0x36>
  2cd486:	2903      	cmp	r1, #3
  2cd488:	d016      	beq.n	2cd4b8 <_ZN18AchievementManager16recordEndChapterEi+0x40>
  2cd48a:	2904      	cmp	r1, #4
  2cd48c:	d005      	beq.n	2cd49a <_ZN18AchievementManager16recordEndChapterEi+0x22>
  2cd48e:	bd10      	pop	{r4, pc}
  2cd490:	2131      	movs	r1, #49
  2cd492:	2201      	movs	r2, #1
  2cd494:	f7ff ffc0 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd498:	e7f9      	b.n	2cd48e <_ZN18AchievementManager16recordEndChapterEi+0x16>
  2cd49a:	2135      	movs	r1, #53
  2cd49c:	2201      	movs	r2, #1
  2cd49e:	f7ff ffbb 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd4a2:	e7f4      	b.n	2cd48e <_ZN18AchievementManager16recordEndChapterEi+0x16>
  2cd4a4:	2132      	movs	r1, #50
  2cd4a6:	2201      	movs	r2, #1
  2cd4a8:	f7ff ffb6 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd4ac:	e7ef      	b.n	2cd48e <_ZN18AchievementManager16recordEndChapterEi+0x16>
  2cd4ae:	2133      	movs	r1, #51
  2cd4b0:	2201      	movs	r2, #1
  2cd4b2:	f7ff ffb1 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd4b6:	e7ea      	b.n	2cd48e <_ZN18AchievementManager16recordEndChapterEi+0x16>
  2cd4b8:	2134      	movs	r1, #52
  2cd4ba:	2201      	movs	r2, #1
  2cd4bc:	f7ff ffac 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd4c0:	e7e5      	b.n	2cd48e <_ZN18AchievementManager16recordEndChapterEi+0x16>
