/* _ZN9Character7playSFXEi
 * Character::playSFX(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46568
 * Address: 0x0030d8b1  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46568
 * Status: analysis listing
 */

0030d8b0 <_ZN9Character7playSFXEi>:
  30d8b0:	b570      	push	{r4, r5, r6, lr}
  30d8b2:	1c05      	adds	r5, r0, #0
  30d8b4:	1c0c      	adds	r4, r1, #0
  30d8b6:	f7ff ffdf 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  30d8ba:	1c29      	adds	r1, r5, #0
  30d8bc:	1c22      	adds	r2, r4, #0
  30d8be:	f05f f9eb 	bl	36cc98 <_ZNK19CharacterSFXManager7playSFXEP9Characteri>
  30d8c2:	bd70      	pop	{r4, r5, r6, pc}
