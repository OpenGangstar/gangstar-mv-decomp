/* _ZN6Player10initMoveToEPK7Vehicle
 * Player::initMoveTo(Vehicle const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63255
 * Address: 0x00327601  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63255
 * Status: analysis listing
 */

00327600 <_ZN6Player10initMoveToEPK7Vehicle>:
  327600:	23e2      	movs	r3, #226
  327602:	00db      	lsls	r3, r3, #3
  327604:	50c1      	str	r1, [r0, r3]
  327606:	4770      	bx	lr
