/* _ZN9CharacterD0Ev
 * Character::~Character()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59515
 * Address: 0x00312491  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59515
 * Status: analysis listing
 */

00312490 <_ZN9CharacterD0Ev>:
  312490:	b510      	push	{r4, lr}
  312492:	1c04      	adds	r4, r0, #0
  312494:	f7ff ff88 	bl	3123a8 <_ZN9CharacterD1Ev>
  312498:	1c20      	adds	r0, r4, #0
  31249a:	f76e ffc3 	bl	281424 <_ZdlPv>
  31249e:	1c20      	adds	r0, r4, #0
  3124a0:	bd10      	pop	{r4, pc}
