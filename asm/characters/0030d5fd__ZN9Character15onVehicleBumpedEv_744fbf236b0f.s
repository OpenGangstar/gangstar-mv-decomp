/* _ZN9Character15onVehicleBumpedEv
 * Character::onVehicleBumped()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49541
 * Address: 0x0030d5fd  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49541
 * Status: analysis listing
 */

0030d5fc <_ZN9Character15onVehicleBumpedEv>:
  30d5fc:	b510      	push	{r4, lr}
  30d5fe:	2102      	movs	r1, #2
  30d600:	f7ff ffd6 	bl	30d5b0 <_ZN9Character5shoutEi>
  30d604:	bd10      	pop	{r4, pc}
