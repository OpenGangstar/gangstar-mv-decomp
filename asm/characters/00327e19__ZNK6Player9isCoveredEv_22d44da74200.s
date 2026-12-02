/* _ZNK6Player9isCoveredEv
 * Player::isCovered() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53737
 * Address: 0x00327e19  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53737
 * Status: analysis listing
 */

00327e18 <_ZNK6Player9isCoveredEv>:
  327e18:	b510      	push	{r4, lr}
  327e1a:	3004      	adds	r0, #4
  327e1c:	f7e4 fb62 	bl	30c4e4 <_ZNK9Character9isCoveredEv>
  327e20:	bd10      	pop	{r4, pc}
