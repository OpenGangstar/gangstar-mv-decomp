/* _ZN4Item24resetAchievementCountersEv
 * Item::resetAchievementCounters()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52478
 * Address: 0x00321f89  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52478
 * Status: analysis listing
 */

00321f88 <_ZN4Item24resetAchievementCountersEv>:
  321f88:	4b07      	ldr	r3, [pc, #28]	(321fa8 <_ZN4Item24resetAchievementCountersEv+0x20>)
  321f8a:	4a08      	ldr	r2, [pc, #32]	(321fac <_ZN4Item24resetAchievementCountersEv+0x24>)
  321f8c:	447b      	add	r3, pc
  321f8e:	5899      	ldr	r1, [r3, r2]
  321f90:	2200      	movs	r2, #0
  321f92:	600a      	str	r2, [r1, #0]
  321f94:	4906      	ldr	r1, [pc, #24]	(321fb0 <_ZN4Item24resetAchievementCountersEv+0x28>)
  321f96:	5859      	ldr	r1, [r3, r1]
  321f98:	600a      	str	r2, [r1, #0]
  321f9a:	4906      	ldr	r1, [pc, #24]	(321fb4 <_ZN4Item24resetAchievementCountersEv+0x2c>)
  321f9c:	5859      	ldr	r1, [r3, r1]
  321f9e:	600a      	str	r2, [r1, #0]
  321fa0:	4905      	ldr	r1, [pc, #20]	(321fb8 <_ZN4Item24resetAchievementCountersEv+0x30>)
  321fa2:	585b      	ldr	r3, [r3, r1]
  321fa4:	601a      	str	r2, [r3, #0]
  321fa6:	4770      	bx	lr
  321fa8:	00351bf8 	.word	0x00351bf8
  321fac:	00002790 	.word	0x00002790
  321fb0:	000022f8 	.word	0x000022f8
  321fb4:	00003688 	.word	0x00003688
  321fb8:	00001e60 	.word	0x00001e60
