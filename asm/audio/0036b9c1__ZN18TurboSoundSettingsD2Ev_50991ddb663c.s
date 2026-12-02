/* _ZN18TurboSoundSettingsD2Ev
 * TurboSoundSettings::~TurboSoundSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72430
 * Address: 0x0036b9c1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:TurboSoundSettings
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72430
 * Status: analysis listing
 */

0036b9c0 <_ZN18TurboSoundSettingsD2Ev>:
  36b9c0:	b510      	push	{r4, lr}
  36b9c2:	1c04      	adds	r4, r0, #0
  36b9c4:	6bc0      	ldr	r0, [r0, #60]
  36b9c6:	2800      	cmp	r0, #0
  36b9c8:	d003      	beq.n	36b9d2 <_ZN18TurboSoundSettingsD2Ev+0x12>
  36b9ca:	f715 fd25 	bl	281418 <_ZdaPv>
  36b9ce:	2300      	movs	r3, #0
  36b9d0:	63e3      	str	r3, [r4, #60]
  36b9d2:	6c20      	ldr	r0, [r4, #64]
  36b9d4:	2800      	cmp	r0, #0
  36b9d6:	d003      	beq.n	36b9e0 <_ZN18TurboSoundSettingsD2Ev+0x20>
  36b9d8:	f715 fd1e 	bl	281418 <_ZdaPv>
  36b9dc:	2300      	movs	r3, #0
  36b9de:	6423      	str	r3, [r4, #64]
  36b9e0:	1c20      	adds	r0, r4, #0
  36b9e2:	bd10      	pop	{r4, pc}
