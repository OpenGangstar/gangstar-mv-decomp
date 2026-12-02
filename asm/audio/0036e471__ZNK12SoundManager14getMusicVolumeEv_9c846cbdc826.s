/* _ZNK12SoundManager14getMusicVolumeEv
 * SoundManager::getMusicVolume() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72337
 * Address: 0x0036e471  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72337
 * Status: analysis listing
 */

0036e470 <_ZNK12SoundManager14getMusicVolumeEv>:
  36e470:	4b05      	ldr	r3, [pc, #20]	(36e488 <_ZNK12SoundManager14getMusicVolumeEv+0x18>)
  36e472:	4a06      	ldr	r2, [pc, #24]	(36e48c <_ZNK12SoundManager14getMusicVolumeEv+0x1c>)
  36e474:	2000      	movs	r0, #0
  36e476:	447b      	add	r3, pc
  36e478:	589a      	ldr	r2, [r3, r2]
  36e47a:	7812      	ldrb	r2, [r2, #0]
  36e47c:	2a00      	cmp	r2, #0
  36e47e:	d002      	beq.n	36e486 <_ZNK12SoundManager14getMusicVolumeEv+0x16>
  36e480:	4a03      	ldr	r2, [pc, #12]	(36e490 <_ZNK12SoundManager14getMusicVolumeEv+0x20>)
  36e482:	589b      	ldr	r3, [r3, r2]
  36e484:	6818      	ldr	r0, [r3, #0]
  36e486:	4770      	bx	lr
  36e488:	0030570e 	.word	0x0030570e
  36e48c:	00000a90 	.word	0x00000a90
  36e490:	00001288 	.word	0x00001288
