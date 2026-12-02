/* _ZN6Player11leaveCombatEv
 * Player::leaveCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65079
 * Address: 0x0032ab59  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65079
 * Status: analysis listing
 */

0032ab58 <_ZN6Player11leaveCombatEv>:
  32ab58:	b510      	push	{r4, lr}
  32ab5a:	1c04      	adds	r4, r0, #0
  32ab5c:	f7ff fe96 	bl	32a88c <_ZN6Player12delockTargetEv>
  32ab60:	1d20      	adds	r0, r4, #4
  32ab62:	f7ec fcb1 	bl	3174c8 <_ZN9Character11leaveCombatEv>
  32ab66:	bd10      	pop	{r4, pc}
