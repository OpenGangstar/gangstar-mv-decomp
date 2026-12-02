/* _ZN16CarSoundSettingsD1Ev
 * CarSoundSettings::~CarSoundSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46764
 * Address: 0x0036b969  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSoundSettings
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46764
 * Status: analysis listing
 */

0036b968 <_ZN16CarSoundSettingsD1Ev>:
  36b968:	b570      	push	{r4, r5, r6, lr}
  36b96a:	25b7      	movs	r5, #183
  36b96c:	00ad      	lsls	r5, r5, #2
  36b96e:	1c04      	adds	r4, r0, #0
  36b970:	5940      	ldr	r0, [r0, r5]
  36b972:	2800      	cmp	r0, #0
  36b974:	d003      	beq.n	36b97e <_ZN16CarSoundSettingsD1Ev+0x16>
  36b976:	f715 fd4f 	bl	281418 <_ZdaPv>
  36b97a:	2300      	movs	r3, #0
  36b97c:	5163      	str	r3, [r4, r5]
  36b97e:	25b8      	movs	r5, #184
  36b980:	00ad      	lsls	r5, r5, #2
  36b982:	5960      	ldr	r0, [r4, r5]
  36b984:	2800      	cmp	r0, #0
  36b986:	d003      	beq.n	36b990 <_ZN16CarSoundSettingsD1Ev+0x28>
  36b988:	f715 fd46 	bl	281418 <_ZdaPv>
  36b98c:	2300      	movs	r3, #0
  36b98e:	5163      	str	r3, [r4, r5]
  36b990:	1c20      	adds	r0, r4, #0
  36b992:	bd70      	pop	{r4, r5, r6, pc}
