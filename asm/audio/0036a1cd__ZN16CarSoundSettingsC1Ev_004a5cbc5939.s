/* _ZN16CarSoundSettingsC1Ev
 * CarSoundSettings::CarSoundSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53522
 * Address: 0x0036a1cd  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSoundSettings
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53522
 * Status: analysis listing
 */

0036a1cc <_ZN16CarSoundSettingsC1Ev>:
  36a1cc:	22b7      	movs	r2, #183
  36a1ce:	2300      	movs	r3, #0
  36a1d0:	0092      	lsls	r2, r2, #2
  36a1d2:	5083      	str	r3, [r0, r2]
  36a1d4:	22b8      	movs	r2, #184
  36a1d6:	0092      	lsls	r2, r2, #2
  36a1d8:	5083      	str	r3, [r0, r2]
  36a1da:	6183      	str	r3, [r0, #24]
  36a1dc:	4770      	bx	lr
