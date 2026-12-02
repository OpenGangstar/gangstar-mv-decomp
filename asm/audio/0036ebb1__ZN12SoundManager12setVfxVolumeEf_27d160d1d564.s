/* _ZN12SoundManager12setVfxVolumeEf
 * SoundManager::setVfxVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66075
 * Address: 0x0036ebb1  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66075
 * Status: analysis listing
 */

0036ebb0 <_ZN12SoundManager12setVfxVolumeEf>:
  36ebb0:	b570      	push	{r4, r5, r6, lr}
  36ebb2:	4c23      	ldr	r4, [pc, #140]	(36ec40 <_ZN12SoundManager12setVfxVolumeEf+0x90>)
  36ebb4:	4b23      	ldr	r3, [pc, #140]	(36ec44 <_ZN12SoundManager12setVfxVolumeEf+0x94>)
  36ebb6:	1c0d      	adds	r5, r1, #0
  36ebb8:	447c      	add	r4, pc
  36ebba:	58e3      	ldr	r3, [r4, r3]
  36ebbc:	781b      	ldrb	r3, [r3, #0]
  36ebbe:	2b00      	cmp	r3, #0
  36ebc0:	d015      	beq.n	36ebee <_ZN12SoundManager12setVfxVolumeEf+0x3e>
  36ebc2:	26fe      	movs	r6, #254
  36ebc4:	05b6      	lsls	r6, r6, #22
  36ebc6:	1c08      	adds	r0, r1, #0
  36ebc8:	1c31      	adds	r1, r6, #0
  36ebca:	f70f ee36 	blx	27e838 <_stack+0x1fe838>
  36ebce:	2800      	cmp	r0, #0
  36ebd0:	d00e      	beq.n	36ebf0 <_ZN12SoundManager12setVfxVolumeEf+0x40>
  36ebd2:	4b1d      	ldr	r3, [pc, #116]	(36ec48 <_ZN12SoundManager12setVfxVolumeEf+0x98>)
  36ebd4:	481d      	ldr	r0, [pc, #116]	(36ec4c <_ZN12SoundManager12setVfxVolumeEf+0x9c>)
  36ebd6:	1c35      	adds	r5, r6, #0
  36ebd8:	58e3      	ldr	r3, [r4, r3]
  36ebda:	601e      	str	r6, [r3, #0]
  36ebdc:	f005 fc12 	bl	374404 <nativeSetVfxGain>
  36ebe0:	f1da fc06 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ebe4:	2110      	movs	r1, #16
  36ebe6:	1c2a      	adds	r2, r5, #0
  36ebe8:	2300      	movs	r3, #0
  36ebea:	f1d9 fd37 	bl	54865c <_ZN3vox9VoxEngine12SetGroupGainEjff>
  36ebee:	bd70      	pop	{r4, r5, r6, pc}
  36ebf0:	2600      	movs	r6, #0
  36ebf2:	1c28      	adds	r0, r5, #0
  36ebf4:	1c31      	adds	r1, r6, #0
  36ebf6:	f70f eff4 	blx	27ebe0 <_stack+0x1febe0>
  36ebfa:	2800      	cmp	r0, #0
  36ebfc:	d009      	beq.n	36ec12 <_ZN12SoundManager12setVfxVolumeEf+0x62>
  36ebfe:	4b12      	ldr	r3, [pc, #72]	(36ec48 <_ZN12SoundManager12setVfxVolumeEf+0x98>)
  36ec00:	1c30      	adds	r0, r6, #0
  36ec02:	1c35      	adds	r5, r6, #0
  36ec04:	58e3      	ldr	r3, [r4, r3]
  36ec06:	601e      	str	r6, [r3, #0]
  36ec08:	f005 fbfc 	bl	374404 <nativeSetVfxGain>
  36ec0c:	f1da fbf0 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ec10:	e7e8      	b.n	36ebe4 <_ZN12SoundManager12setVfxVolumeEf+0x34>
  36ec12:	4b0d      	ldr	r3, [pc, #52]	(36ec48 <_ZN12SoundManager12setVfxVolumeEf+0x98>)
  36ec14:	1c28      	adds	r0, r5, #0
  36ec16:	58e3      	ldr	r3, [r4, r3]
  36ec18:	601d      	str	r5, [r3, #0]
  36ec1a:	f710 e860 	blx	27ecdc <_stack+0x1fecdc>
  36ec1e:	4b07      	ldr	r3, [pc, #28]	(36ec3c <_ZN12SoundManager12setVfxVolumeEf+0x8c>)
  36ec20:	4a05      	ldr	r2, [pc, #20]	(36ec38 <_ZN12SoundManager12setVfxVolumeEf+0x88>)
  36ec22:	f710 e946 	blx	27eeb0 <_stack+0x1feeb0>
  36ec26:	f70f efbe 	blx	27eba4 <_stack+0x1feba4>
  36ec2a:	f005 fbeb 	bl	374404 <nativeSetVfxGain>
  36ec2e:	f1da fbdf 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ec32:	e7d7      	b.n	36ebe4 <_ZN12SoundManager12setVfxVolumeEf+0x34>
  36ec34:	46c0      	nop			(mov r8, r8)
  36ec36:	46c0      	nop			(mov r8, r8)
  36ec38:	33333333 	.word	0x33333333
  36ec3c:	3feb3333 	.word	0x3feb3333
  36ec40:	00304fcc 	.word	0x00304fcc
  36ec44:	00000a90 	.word	0x00000a90
  36ec48:	00001bc4 	.word	0x00001bc4
  36ec4c:	3f59999a 	.word	0x3f59999a
