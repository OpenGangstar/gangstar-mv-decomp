/* _ZN12SoundManager12setSfxVolumeEf
 * SoundManager::setSfxVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47065
 * Address: 0x0036ec51  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47065
 * Status: analysis listing
 */

0036ec50 <_ZN12SoundManager12setSfxVolumeEf>:
  36ec50:	b570      	push	{r4, r5, r6, lr}
  36ec52:	4c27      	ldr	r4, [pc, #156]	(36ecf0 <_ZN12SoundManager12setSfxVolumeEf+0xa0>)
  36ec54:	4b27      	ldr	r3, [pc, #156]	(36ecf4 <_ZN12SoundManager12setSfxVolumeEf+0xa4>)
  36ec56:	1c0d      	adds	r5, r1, #0
  36ec58:	447c      	add	r4, pc
  36ec5a:	58e3      	ldr	r3, [r4, r3]
  36ec5c:	781b      	ldrb	r3, [r3, #0]
  36ec5e:	2b00      	cmp	r3, #0
  36ec60:	d01d      	beq.n	36ec9e <_ZN12SoundManager12setSfxVolumeEf+0x4e>
  36ec62:	26fe      	movs	r6, #254
  36ec64:	05b6      	lsls	r6, r6, #22
  36ec66:	1c08      	adds	r0, r1, #0
  36ec68:	1c31      	adds	r1, r6, #0
  36ec6a:	f70f ede6 	blx	27e838 <_stack+0x1fe838>
  36ec6e:	2800      	cmp	r0, #0
  36ec70:	d016      	beq.n	36eca0 <_ZN12SoundManager12setSfxVolumeEf+0x50>
  36ec72:	4b21      	ldr	r3, [pc, #132]	(36ecf8 <_ZN12SoundManager12setSfxVolumeEf+0xa8>)
  36ec74:	1c30      	adds	r0, r6, #0
  36ec76:	1c35      	adds	r5, r6, #0
  36ec78:	58e3      	ldr	r3, [r4, r3]
  36ec7a:	601e      	str	r6, [r3, #0]
  36ec7c:	f005 fb9e 	bl	3743bc <nativeSetSfxGain>
  36ec80:	f1da fbb6 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ec84:	2104      	movs	r1, #4
  36ec86:	1c32      	adds	r2, r6, #0
  36ec88:	2300      	movs	r3, #0
  36ec8a:	f1d9 fce7 	bl	54865c <_ZN3vox9VoxEngine12SetGroupGainEjff>
  36ec8e:	f1da fbaf 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ec92:	2180      	movs	r1, #128
  36ec94:	0049      	lsls	r1, r1, #1
  36ec96:	1c2a      	adds	r2, r5, #0
  36ec98:	2300      	movs	r3, #0
  36ec9a:	f1d9 fcdf 	bl	54865c <_ZN3vox9VoxEngine12SetGroupGainEjff>
  36ec9e:	bd70      	pop	{r4, r5, r6, pc}
  36eca0:	2600      	movs	r6, #0
  36eca2:	1c28      	adds	r0, r5, #0
  36eca4:	1c31      	adds	r1, r6, #0
  36eca6:	f70f ef9c 	blx	27ebe0 <_stack+0x1febe0>
  36ecaa:	2800      	cmp	r0, #0
  36ecac:	d010      	beq.n	36ecd0 <_ZN12SoundManager12setSfxVolumeEf+0x80>
  36ecae:	4b12      	ldr	r3, [pc, #72]	(36ecf8 <_ZN12SoundManager12setSfxVolumeEf+0xa8>)
  36ecb0:	1c30      	adds	r0, r6, #0
  36ecb2:	1c35      	adds	r5, r6, #0
  36ecb4:	58e3      	ldr	r3, [r4, r3]
  36ecb6:	601e      	str	r6, [r3, #0]
  36ecb8:	f005 fb80 	bl	3743bc <nativeSetSfxGain>
  36ecbc:	f1da fb98 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ecc0:	2104      	movs	r1, #4
  36ecc2:	1c32      	adds	r2, r6, #0
  36ecc4:	1c33      	adds	r3, r6, #0
  36ecc6:	f1d9 fcc9 	bl	54865c <_ZN3vox9VoxEngine12SetGroupGainEjff>
  36ecca:	f1da fb91 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ecce:	e7e0      	b.n	36ec92 <_ZN12SoundManager12setSfxVolumeEf+0x42>
  36ecd0:	4b09      	ldr	r3, [pc, #36]	(36ecf8 <_ZN12SoundManager12setSfxVolumeEf+0xa8>)
  36ecd2:	1c28      	adds	r0, r5, #0
  36ecd4:	58e3      	ldr	r3, [r4, r3]
  36ecd6:	601d      	str	r5, [r3, #0]
  36ecd8:	f005 fb70 	bl	3743bc <nativeSetSfxGain>
  36ecdc:	f1da fb88 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ece0:	2104      	movs	r1, #4
  36ece2:	1c2a      	adds	r2, r5, #0
  36ece4:	1c33      	adds	r3, r6, #0
  36ece6:	f1d9 fcb9 	bl	54865c <_ZN3vox9VoxEngine12SetGroupGainEjff>
  36ecea:	f1da fb81 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ecee:	e7d0      	b.n	36ec92 <_ZN12SoundManager12setSfxVolumeEf+0x42>
  36ecf0:	00304f2c 	.word	0x00304f2c
  36ecf4:	00000a90 	.word	0x00000a90
  36ecf8:	00000768 	.word	0x00000768
