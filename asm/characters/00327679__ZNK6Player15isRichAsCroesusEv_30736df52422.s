/* _ZNK6Player15isRichAsCroesusEv
 * Player::isRichAsCroesus() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48308
 * Address: 0x00327679  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48308
 * Status: analysis listing
 */

00327678 <_ZNK6Player15isRichAsCroesusEv>:
  327678:	23e9      	movs	r3, #233
  32767a:	00db      	lsls	r3, r3, #3
  32767c:	5cc0      	ldrb	r0, [r0, r3]
  32767e:	4770      	bx	lr
