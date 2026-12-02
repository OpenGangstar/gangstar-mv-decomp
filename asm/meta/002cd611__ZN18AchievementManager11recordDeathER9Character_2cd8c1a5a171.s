/* _ZN18AchievementManager11recordDeathER9Character
 * AchievementManager::recordDeath(Character&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51050
 * Address: 0x002cd611  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51050
 * Status: analysis listing
 */

002cd610 <_ZN18AchievementManager11recordDeathER9Character>:
  2cd610:	b570      	push	{r4, r5, r6, lr}
  2cd612:	1c05      	adds	r5, r0, #0
  2cd614:	1c08      	adds	r0, r1, #0
  2cd616:	1c0c      	adds	r4, r1, #0
  2cd618:	f03e ff2a 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2cd61c:	2800      	cmp	r0, #0
  2cd61e:	d117      	bne.n	2cd650 <_ZN18AchievementManager11recordDeathER9Character+0x40>
  2cd620:	1c28      	adds	r0, r5, #0
  2cd622:	2101      	movs	r1, #1
  2cd624:	2201      	movs	r2, #1
  2cd626:	f7ff fef7 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd62a:	23b3      	movs	r3, #179
  2cd62c:	00db      	lsls	r3, r3, #3
  2cd62e:	58e3      	ldr	r3, [r4, r3]
  2cd630:	2b01      	cmp	r3, #1
  2cd632:	d01d      	beq.n	2cd670 <_ZN18AchievementManager11recordDeathER9Character+0x60>
  2cd634:	2b02      	cmp	r3, #2
  2cd636:	d037      	beq.n	2cd6a8 <_ZN18AchievementManager11recordDeathER9Character+0x98>
  2cd638:	2b00      	cmp	r3, #0
  2cd63a:	d129      	bne.n	2cd690 <_ZN18AchievementManager11recordDeathER9Character+0x80>
  2cd63c:	1c20      	adds	r0, r4, #0
  2cd63e:	f7d4 fb2f 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2cd642:	285b      	cmp	r0, #91
  2cd644:	d01e      	beq.n	2cd684 <_ZN18AchievementManager11recordDeathER9Character+0x74>
  2cd646:	285b      	cmp	r0, #91
  2cd648:	dc08      	bgt.n	2cd65c <_ZN18AchievementManager11recordDeathER9Character+0x4c>
  2cd64a:	285a      	cmp	r0, #90
  2cd64c:	d00a      	beq.n	2cd664 <_ZN18AchievementManager11recordDeathER9Character+0x54>
  2cd64e:	bd70      	pop	{r4, r5, r6, pc}
  2cd650:	1c28      	adds	r0, r5, #0
  2cd652:	2105      	movs	r1, #5
  2cd654:	2201      	movs	r2, #1
  2cd656:	f7ff fedf 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd65a:	e7f8      	b.n	2cd64e <_ZN18AchievementManager11recordDeathER9Character+0x3e>
  2cd65c:	28be      	cmp	r0, #190
  2cd65e:	d01d      	beq.n	2cd69c <_ZN18AchievementManager11recordDeathER9Character+0x8c>
  2cd660:	28c4      	cmp	r0, #196
  2cd662:	d1f4      	bne.n	2cd64e <_ZN18AchievementManager11recordDeathER9Character+0x3e>
  2cd664:	1c28      	adds	r0, r5, #0
  2cd666:	2116      	movs	r1, #22
  2cd668:	2201      	movs	r2, #1
  2cd66a:	f7ff fed5 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd66e:	e7ee      	b.n	2cd64e <_ZN18AchievementManager11recordDeathER9Character+0x3e>
  2cd670:	1c28      	adds	r0, r5, #0
  2cd672:	2102      	movs	r1, #2
  2cd674:	2201      	movs	r2, #1
  2cd676:	f7ff fecf 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd67a:	1c20      	adds	r0, r4, #0
  2cd67c:	f7d4 fb10 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2cd680:	285b      	cmp	r0, #91
  2cd682:	d1e0      	bne.n	2cd646 <_ZN18AchievementManager11recordDeathER9Character+0x36>
  2cd684:	1c28      	adds	r0, r5, #0
  2cd686:	2118      	movs	r1, #24
  2cd688:	2201      	movs	r2, #1
  2cd68a:	f7ff fec5 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd68e:	e7de      	b.n	2cd64e <_ZN18AchievementManager11recordDeathER9Character+0x3e>
  2cd690:	1c28      	adds	r0, r5, #0
  2cd692:	2103      	movs	r1, #3
  2cd694:	2201      	movs	r2, #1
  2cd696:	f7ff febf 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd69a:	e7cf      	b.n	2cd63c <_ZN18AchievementManager11recordDeathER9Character+0x2c>
  2cd69c:	1c28      	adds	r0, r5, #0
  2cd69e:	2117      	movs	r1, #23
  2cd6a0:	2201      	movs	r2, #1
  2cd6a2:	f7ff feb9 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd6a6:	e7d2      	b.n	2cd64e <_ZN18AchievementManager11recordDeathER9Character+0x3e>
  2cd6a8:	1c28      	adds	r0, r5, #0
  2cd6aa:	2104      	movs	r1, #4
  2cd6ac:	2201      	movs	r2, #1
  2cd6ae:	f7ff feb3 	bl	2cd418 <_ZN18AchievementManager13incrementStatEii>
  2cd6b2:	e7c3      	b.n	2cd63c <_ZN18AchievementManager11recordDeathER9Character+0x2c>
