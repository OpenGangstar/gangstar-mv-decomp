/* _ZNK6Player11getPropertyEi
 * Player::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63972
 * Address: 0x00328969  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63972
 * Status: analysis listing
 */

00328968 <_ZNK6Player11getPropertyEi>:
  328968:	b510      	push	{r4, lr}
  32896a:	3004      	adds	r0, #4
  32896c:	f7f1 ff56 	bl	31a81c <_ZNK9Character11getPropertyEi>
  328970:	bd10      	pop	{r4, pc}
