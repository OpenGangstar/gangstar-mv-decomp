/* _ZN4Shop24resetAchievementCountersEv
 * Shop::resetAchievementCounters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71393
 * Address: 0x0032b8dd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71393
 * Status: analysis listing
 */

0032b8dc <_ZN4Shop24resetAchievementCountersEv>:
  32b8dc:	4b04      	ldr	r3, [pc, #16]	(32b8f0 <_ZN4Shop24resetAchievementCountersEv+0x14>)
  32b8de:	4a05      	ldr	r2, [pc, #20]	(32b8f4 <_ZN4Shop24resetAchievementCountersEv+0x18>)
  32b8e0:	447b      	add	r3, pc
  32b8e2:	5899      	ldr	r1, [r3, r2]
  32b8e4:	2200      	movs	r2, #0
  32b8e6:	600a      	str	r2, [r1, #0]
  32b8e8:	4903      	ldr	r1, [pc, #12]	(32b8f8 <_ZN4Shop24resetAchievementCountersEv+0x1c>)
  32b8ea:	585b      	ldr	r3, [r3, r1]
  32b8ec:	601a      	str	r2, [r3, #0]
  32b8ee:	4770      	bx	lr
  32b8f0:	003482a4 	.word	0x003482a4
  32b8f4:	00000ae4 	.word	0x00000ae4
  32b8f8:	000033f8 	.word	0x000033f8
