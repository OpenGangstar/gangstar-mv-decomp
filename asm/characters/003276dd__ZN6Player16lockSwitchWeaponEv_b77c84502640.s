/* _ZN6Player16lockSwitchWeaponEv
 * Player::lockSwitchWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47293
 * Address: 0x003276dd  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47293
 * Status: analysis listing
 */

003276dc <_ZN6Player16lockSwitchWeaponEv>:
  3276dc:	23fd      	movs	r3, #253
  3276de:	00db      	lsls	r3, r3, #3
  3276e0:	2201      	movs	r2, #1
  3276e2:	54c2      	strb	r2, [r0, r3]
  3276e4:	4770      	bx	lr
