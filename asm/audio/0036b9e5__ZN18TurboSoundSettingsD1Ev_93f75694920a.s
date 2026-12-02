/* _ZN18TurboSoundSettingsD1Ev
 * TurboSoundSettings::~TurboSoundSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50649
 * Address: 0x0036b9e5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:TurboSoundSettings
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50649
 * Status: analysis listing
 */

0036b9e4 <_ZN18TurboSoundSettingsD1Ev>:
  36b9e4:	b510      	push	{r4, lr}
  36b9e6:	1c04      	adds	r4, r0, #0
  36b9e8:	6bc0      	ldr	r0, [r0, #60]
  36b9ea:	2800      	cmp	r0, #0
  36b9ec:	d003      	beq.n	36b9f6 <_ZN18TurboSoundSettingsD1Ev+0x12>
  36b9ee:	f715 fd13 	bl	281418 <_ZdaPv>
  36b9f2:	2300      	movs	r3, #0
  36b9f4:	63e3      	str	r3, [r4, #60]
  36b9f6:	6c20      	ldr	r0, [r4, #64]
  36b9f8:	2800      	cmp	r0, #0
  36b9fa:	d003      	beq.n	36ba04 <_ZN18TurboSoundSettingsD1Ev+0x20>
  36b9fc:	f715 fd0c 	bl	281418 <_ZdaPv>
  36ba00:	2300      	movs	r3, #0
  36ba02:	6423      	str	r3, [r4, #64]
  36ba04:	1c20      	adds	r0, r4, #0
  36ba06:	bd10      	pop	{r4, pc}
