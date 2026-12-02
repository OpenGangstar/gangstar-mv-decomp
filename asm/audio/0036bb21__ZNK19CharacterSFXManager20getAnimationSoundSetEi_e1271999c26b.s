/* _ZNK19CharacterSFXManager20getAnimationSoundSetEi
 * CharacterSFXManager::getAnimationSoundSet(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66542
 * Address: 0x0036bb21  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66542
 * Status: analysis listing
 */

0036bb20 <_ZNK19CharacterSFXManager20getAnimationSoundSetEi>:
  36bb20:	6903      	ldr	r3, [r0, #16]
  36bb22:	0089      	lsls	r1, r1, #2
  36bb24:	58cb      	ldr	r3, [r1, r3]
  36bb26:	6898      	ldr	r0, [r3, #8]
  36bb28:	4770      	bx	lr
