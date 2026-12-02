/* _ZN16CarSoundSettingsC2Ev
 * CarSoundSettings::CarSoundSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52036
 * Address: 0x0036a1b9  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSoundSettings
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52036
 * Status: analysis listing
 */

0036a1b8 <_ZN16CarSoundSettingsC2Ev>:
  36a1b8:	22b7      	movs	r2, #183
  36a1ba:	2300      	movs	r3, #0
  36a1bc:	0092      	lsls	r2, r2, #2
  36a1be:	5083      	str	r3, [r0, r2]
  36a1c0:	22b8      	movs	r2, #184
  36a1c2:	0092      	lsls	r2, r2, #2
  36a1c4:	5083      	str	r3, [r0, r2]
  36a1c6:	6183      	str	r3, [r0, #24]
  36a1c8:	4770      	bx	lr
