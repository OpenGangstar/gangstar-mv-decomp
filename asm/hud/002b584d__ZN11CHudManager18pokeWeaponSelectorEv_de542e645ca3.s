/* _ZN11CHudManager18pokeWeaponSelectorEv
 * CHudManager::pokeWeaponSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58792
 * Address: 0x002b584d  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58792
 * Status: analysis listing
 */

002b584c <_ZN11CHudManager18pokeWeaponSelectorEv>:
  2b584c:	23d0      	movs	r3, #208
  2b584e:	58c3      	ldr	r3, [r0, r3]
  2b5850:	2200      	movs	r2, #0
  2b5852:	641a      	str	r2, [r3, #64]
  2b5854:	22ff      	movs	r2, #255
  2b5856:	655a      	str	r2, [r3, #84]
  2b5858:	4770      	bx	lr
