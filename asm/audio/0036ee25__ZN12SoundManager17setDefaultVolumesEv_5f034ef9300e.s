/* _ZN12SoundManager17setDefaultVolumesEv
 * SoundManager::setDefaultVolumes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62054
 * Address: 0x0036ee25  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62054
 * Status: analysis listing
 */

0036ee24 <_ZN12SoundManager17setDefaultVolumesEv>:
  36ee24:	b510      	push	{r4, lr}
  36ee26:	4b0b      	ldr	r3, [pc, #44]	(36ee54 <_ZN12SoundManager17setDefaultVolumesEv+0x30>)
  36ee28:	4a0b      	ldr	r2, [pc, #44]	(36ee58 <_ZN12SoundManager17setDefaultVolumesEv+0x34>)
  36ee2a:	1c04      	adds	r4, r0, #0
  36ee2c:	447b      	add	r3, pc
  36ee2e:	589b      	ldr	r3, [r3, r2]
  36ee30:	781b      	ldrb	r3, [r3, #0]
  36ee32:	2b00      	cmp	r3, #0
  36ee34:	d00d      	beq.n	36ee52 <_ZN12SoundManager17setDefaultVolumesEv+0x2e>
  36ee36:	21fc      	movs	r1, #252
  36ee38:	0589      	lsls	r1, r1, #22
  36ee3a:	f7ff ff5f 	bl	36ecfc <_ZN12SoundManager14setMusicVolumeEf>
  36ee3e:	21fc      	movs	r1, #252
  36ee40:	1c20      	adds	r0, r4, #0
  36ee42:	0589      	lsls	r1, r1, #22
  36ee44:	f7ff ff04 	bl	36ec50 <_ZN12SoundManager12setSfxVolumeEf>
  36ee48:	21fc      	movs	r1, #252
  36ee4a:	1c20      	adds	r0, r4, #0
  36ee4c:	0589      	lsls	r1, r1, #22
  36ee4e:	f7ff feaf 	bl	36ebb0 <_ZN12SoundManager12setVfxVolumeEf>
  36ee52:	bd10      	pop	{r4, pc}
  36ee54:	00304d58 	.word	0x00304d58
  36ee58:	00000a90 	.word	0x00000a90
