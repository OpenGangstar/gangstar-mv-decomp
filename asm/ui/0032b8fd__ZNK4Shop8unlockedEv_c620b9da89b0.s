/* _ZNK4Shop8unlockedEv
 * Shop::unlocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59836
 * Address: 0x0032b8fd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59836
 * Status: analysis listing
 */

0032b8fc <_ZNK4Shop8unlockedEv>:
  32b8fc:	8880      	ldrh	r0, [r0, #4]
  32b8fe:	2301      	movs	r3, #1
  32b900:	4018      	ands	r0, r3
  32b902:	4770      	bx	lr
