/* _ZNK12SoundManager18getInterfaceVolumeEv
 * SoundManager::getInterfaceVolume() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71365
 * Address: 0x0036eb89  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71365
 * Status: analysis listing
 */

0036eb88 <_ZNK12SoundManager18getInterfaceVolumeEv>:
  36eb88:	b510      	push	{r4, lr}
  36eb8a:	4b07      	ldr	r3, [pc, #28]	(36eba8 <_ZNK12SoundManager18getInterfaceVolumeEv+0x20>)
  36eb8c:	4a07      	ldr	r2, [pc, #28]	(36ebac <_ZNK12SoundManager18getInterfaceVolumeEv+0x24>)
  36eb8e:	2000      	movs	r0, #0
  36eb90:	447b      	add	r3, pc
  36eb92:	589b      	ldr	r3, [r3, r2]
  36eb94:	781b      	ldrb	r3, [r3, #0]
  36eb96:	2b00      	cmp	r3, #0
  36eb98:	d004      	beq.n	36eba4 <_ZNK12SoundManager18getInterfaceVolumeEv+0x1c>
  36eb9a:	f1da fc29 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36eb9e:	2108      	movs	r1, #8
  36eba0:	f1d9 ffb0 	bl	548b04 <_ZN3vox9VoxEngine12GetGroupGainEi>
  36eba4:	bd10      	pop	{r4, pc}
  36eba6:	46c0      	nop			(mov r8, r8)
  36eba8:	00304ff4 	.word	0x00304ff4
  36ebac:	00000a90 	.word	0x00000a90
