/* _ZNK12SoundManager12getSfxVolumeEv
 * SoundManager::getSfxVolume() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55404
 * Address: 0x0036e495  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55404
 * Status: analysis listing
 */

0036e494 <_ZNK12SoundManager12getSfxVolumeEv>:
  36e494:	4b05      	ldr	r3, [pc, #20]	(36e4ac <_ZNK12SoundManager12getSfxVolumeEv+0x18>)
  36e496:	4a06      	ldr	r2, [pc, #24]	(36e4b0 <_ZNK12SoundManager12getSfxVolumeEv+0x1c>)
  36e498:	2000      	movs	r0, #0
  36e49a:	447b      	add	r3, pc
  36e49c:	589a      	ldr	r2, [r3, r2]
  36e49e:	7812      	ldrb	r2, [r2, #0]
  36e4a0:	2a00      	cmp	r2, #0
  36e4a2:	d002      	beq.n	36e4aa <_ZNK12SoundManager12getSfxVolumeEv+0x16>
  36e4a4:	4a03      	ldr	r2, [pc, #12]	(36e4b4 <_ZNK12SoundManager12getSfxVolumeEv+0x20>)
  36e4a6:	589b      	ldr	r3, [r3, r2]
  36e4a8:	6818      	ldr	r0, [r3, #0]
  36e4aa:	4770      	bx	lr
  36e4ac:	003056ea 	.word	0x003056ea
  36e4b0:	00000a90 	.word	0x00000a90
  36e4b4:	00000768 	.word	0x00000768
