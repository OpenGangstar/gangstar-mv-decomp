/* _ZNK6Weapon8isDoubleEv
 * Weapon::isDouble() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49687
 * Address: 0x002c5581  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49687
 * Status: analysis listing
 */

002c5580 <_ZNK6Weapon8isDoubleEv>:
  2c5580:	6e40      	ldr	r0, [r0, #100]
  2c5582:	2301      	movs	r3, #1
  2c5584:	4018      	ands	r0, r3
  2c5586:	4770      	bx	lr
