/* _ZNK4Item8unlockedEv
 * Item::unlocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64446
 * Address: 0x00321fc9  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64446
 * Status: analysis listing
 */

00321fc8 <_ZNK4Item8unlockedEv>:
  321fc8:	6d43      	ldr	r3, [r0, #84]
  321fca:	6d82      	ldr	r2, [r0, #88]
  321fcc:	2000      	movs	r0, #0
  321fce:	429a      	cmp	r2, r3
  321fd0:	d302      	bcc.n	321fd8 <_ZNK4Item8unlockedEv+0x10>
  321fd2:	1c18      	adds	r0, r3, #0
  321fd4:	1e43      	subs	r3, r0, #1
  321fd6:	4198      	sbcs	r0, r3
  321fd8:	4770      	bx	lr
