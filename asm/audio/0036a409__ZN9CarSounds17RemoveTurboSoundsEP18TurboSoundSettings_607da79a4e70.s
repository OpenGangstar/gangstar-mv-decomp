/* _ZN9CarSounds17RemoveTurboSoundsEP18TurboSoundSettings
 * CarSounds::RemoveTurboSounds(TurboSoundSettings*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62869
 * Address: 0x0036a409  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62869
 * Status: analysis listing
 */

0036a408 <_ZN9CarSounds17RemoveTurboSoundsEP18TurboSoundSettings>:
  36a408:	23f4      	movs	r3, #244
  36a40a:	005b      	lsls	r3, r3, #1
  36a40c:	2200      	movs	r2, #0
  36a40e:	54c2      	strb	r2, [r0, r3]
  36a410:	4770      	bx	lr
