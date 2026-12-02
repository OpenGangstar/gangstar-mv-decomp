/* _ZN9Character22getAnimationDataBaseIDEv
 * Character::getAnimationDataBaseID()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47849
 * Address: 0x0030d871  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47849
 * Status: analysis listing
 */

0030d870 <_ZN9Character22getAnimationDataBaseIDEv>:
  30d870:	b510      	push	{r4, lr}
  30d872:	f790 fe79 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  30d876:	bd10      	pop	{r4, pc}
