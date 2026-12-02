/* _ZN16CarSoundSettingsD2Ev
 * CarSoundSettings::~CarSoundSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66748
 * Address: 0x0036b995  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSoundSettings
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66748
 * Status: analysis listing
 */

0036b994 <_ZN16CarSoundSettingsD2Ev>:
  36b994:	b570      	push	{r4, r5, r6, lr}
  36b996:	25b7      	movs	r5, #183
  36b998:	00ad      	lsls	r5, r5, #2
  36b99a:	1c04      	adds	r4, r0, #0
  36b99c:	5940      	ldr	r0, [r0, r5]
  36b99e:	2800      	cmp	r0, #0
  36b9a0:	d003      	beq.n	36b9aa <_ZN16CarSoundSettingsD2Ev+0x16>
  36b9a2:	f715 fd39 	bl	281418 <_ZdaPv>
  36b9a6:	2300      	movs	r3, #0
  36b9a8:	5163      	str	r3, [r4, r5]
  36b9aa:	25b8      	movs	r5, #184
  36b9ac:	00ad      	lsls	r5, r5, #2
  36b9ae:	5960      	ldr	r0, [r4, r5]
  36b9b0:	2800      	cmp	r0, #0
  36b9b2:	d003      	beq.n	36b9bc <_ZN16CarSoundSettingsD2Ev+0x28>
  36b9b4:	f715 fd30 	bl	281418 <_ZdaPv>
  36b9b8:	2300      	movs	r3, #0
  36b9ba:	5163      	str	r3, [r4, r5]
  36b9bc:	1c20      	adds	r0, r4, #0
  36b9be:	bd70      	pop	{r4, r5, r6, pc}
