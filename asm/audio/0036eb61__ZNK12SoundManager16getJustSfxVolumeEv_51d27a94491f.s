/* _ZNK12SoundManager16getJustSfxVolumeEv
 * SoundManager::getJustSfxVolume() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65226
 * Address: 0x0036eb61  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65226
 * Status: analysis listing
 */

0036eb60 <_ZNK12SoundManager16getJustSfxVolumeEv>:
  36eb60:	b510      	push	{r4, lr}
  36eb62:	4b07      	ldr	r3, [pc, #28]	(36eb80 <_ZNK12SoundManager16getJustSfxVolumeEv+0x20>)
  36eb64:	4a07      	ldr	r2, [pc, #28]	(36eb84 <_ZNK12SoundManager16getJustSfxVolumeEv+0x24>)
  36eb66:	2000      	movs	r0, #0
  36eb68:	447b      	add	r3, pc
  36eb6a:	589b      	ldr	r3, [r3, r2]
  36eb6c:	781b      	ldrb	r3, [r3, #0]
  36eb6e:	2b00      	cmp	r3, #0
  36eb70:	d004      	beq.n	36eb7c <_ZNK12SoundManager16getJustSfxVolumeEv+0x1c>
  36eb72:	f1da fc3d 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36eb76:	2102      	movs	r1, #2
  36eb78:	f1d9 ffc4 	bl	548b04 <_ZN3vox9VoxEngine12GetGroupGainEi>
  36eb7c:	bd10      	pop	{r4, pc}
  36eb7e:	46c0      	nop			(mov r8, r8)
  36eb80:	0030501c 	.word	0x0030501c
  36eb84:	00000a90 	.word	0x00000a90
