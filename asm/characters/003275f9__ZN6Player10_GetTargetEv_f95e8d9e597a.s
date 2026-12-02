/* _ZN6Player10_GetTargetEv
 * Player::_GetTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70770
 * Address: 0x003275f9  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70770
 * Status: analysis listing
 */

003275f8 <_ZN6Player10_GetTargetEv>:
  3275f8:	23ca      	movs	r3, #202
  3275fa:	00db      	lsls	r3, r3, #3
  3275fc:	58c0      	ldr	r0, [r0, r3]
  3275fe:	4770      	bx	lr
