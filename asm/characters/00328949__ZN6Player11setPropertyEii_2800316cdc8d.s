/* _ZN6Player11setPropertyEii
 * Player::setProperty(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46932
 * Address: 0x00328949  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46932
 * Status: analysis listing
 */

00328948 <_ZN6Player11setPropertyEii>:
  328948:	b510      	push	{r4, lr}
  32894a:	3004      	adds	r0, #4
  32894c:	f7f4 fe70 	bl	31d630 <_ZN9Character11setPropertyEii>
  328950:	bd10      	pop	{r4, pc}
