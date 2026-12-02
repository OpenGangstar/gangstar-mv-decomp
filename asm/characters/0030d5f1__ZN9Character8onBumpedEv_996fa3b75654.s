/* _ZN9Character8onBumpedEv
 * Character::onBumped()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55801
 * Address: 0x0030d5f1  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55801
 * Status: analysis listing
 */

0030d5f0 <_ZN9Character8onBumpedEv>:
  30d5f0:	b510      	push	{r4, lr}
  30d5f2:	210b      	movs	r1, #11
  30d5f4:	f7ff ffdc 	bl	30d5b0 <_ZN9Character5shoutEi>
  30d5f8:	bd10      	pop	{r4, pc}
