/* _ZNK6Player26hasFinishedEnteringVehicleEv
 * Player::hasFinishedEnteringVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66617
 * Address: 0x00327525  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66617
 * Status: analysis listing
 */

00327524 <_ZNK6Player26hasFinishedEnteringVehicleEv>:
  327524:	23b1      	movs	r3, #177
  327526:	00db      	lsls	r3, r3, #3
  327528:	58c0      	ldr	r0, [r0, r3]
  32752a:	04c0      	lsls	r0, r0, #19
  32752c:	0fc0      	lsrs	r0, r0, #31
  32752e:	4770      	bx	lr
