/* _ZN6Player18unlockSwitchWeaponEv
 * Player::unlockSwitchWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68491
 * Address: 0x003276e9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68491
 * Status: analysis listing
 */

003276e8 <_ZN6Player18unlockSwitchWeaponEv>:
  3276e8:	23fd      	movs	r3, #253
  3276ea:	00db      	lsls	r3, r3, #3
  3276ec:	2200      	movs	r2, #0
  3276ee:	54c2      	strb	r2, [r0, r3]
  3276f0:	4770      	bx	lr
