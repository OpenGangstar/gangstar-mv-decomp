/* _ZNK12SoundManager12getVfxVolumeEv
 * SoundManager::getVfxVolume() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60422
 * Address: 0x0036e4b9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60422
 * Status: analysis listing
 */

0036e4b8 <_ZNK12SoundManager12getVfxVolumeEv>:
  36e4b8:	4b05      	ldr	r3, [pc, #20]	(36e4d0 <_ZNK12SoundManager12getVfxVolumeEv+0x18>)
  36e4ba:	4a06      	ldr	r2, [pc, #24]	(36e4d4 <_ZNK12SoundManager12getVfxVolumeEv+0x1c>)
  36e4bc:	2000      	movs	r0, #0
  36e4be:	447b      	add	r3, pc
  36e4c0:	589a      	ldr	r2, [r3, r2]
  36e4c2:	7812      	ldrb	r2, [r2, #0]
  36e4c4:	2a00      	cmp	r2, #0
  36e4c6:	d002      	beq.n	36e4ce <_ZNK12SoundManager12getVfxVolumeEv+0x16>
  36e4c8:	4a03      	ldr	r2, [pc, #12]	(36e4d8 <_ZNK12SoundManager12getVfxVolumeEv+0x20>)
  36e4ca:	589b      	ldr	r3, [r3, r2]
  36e4cc:	6818      	ldr	r0, [r3, #0]
  36e4ce:	4770      	bx	lr
  36e4d0:	003056c6 	.word	0x003056c6
  36e4d4:	00000a90 	.word	0x00000a90
  36e4d8:	00001bc4 	.word	0x00001bc4
