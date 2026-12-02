/* _ZN12SoundManager14setMusicVolumeEf
 * SoundManager::setMusicVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70783
 * Address: 0x0036ecfd  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70783
 * Status: analysis listing
 */

0036ecfc <_ZN12SoundManager14setMusicVolumeEf>:
  36ecfc:	b5f0      	push	{r4, r5, r6, r7, lr}
  36ecfe:	4647      	mov	r7, r8
  36ed00:	b480      	push	{r7}
  36ed02:	4c41      	ldr	r4, [pc, #260]	(36ee08 <_ZN12SoundManager14setMusicVolumeEf+0x10c>)
  36ed04:	4e41      	ldr	r6, [pc, #260]	(36ee0c <_ZN12SoundManager14setMusicVolumeEf+0x110>)
  36ed06:	b09a      	sub	sp, #104
  36ed08:	447c      	add	r4, pc
  36ed0a:	59a3      	ldr	r3, [r4, r6]
  36ed0c:	1c0d      	adds	r5, r1, #0
  36ed0e:	681b      	ldr	r3, [r3, #0]
  36ed10:	9319      	str	r3, [sp, #100]
  36ed12:	4b3f      	ldr	r3, [pc, #252]	(36ee10 <_ZN12SoundManager14setMusicVolumeEf+0x114>)
  36ed14:	58e3      	ldr	r3, [r4, r3]
  36ed16:	781b      	ldrb	r3, [r3, #0]
  36ed18:	2b00      	cmp	r3, #0
  36ed1a:	d047      	beq.n	36edac <_ZN12SoundManager14setMusicVolumeEf+0xb0>
  36ed1c:	1c08      	adds	r0, r1, #0
  36ed1e:	21fe      	movs	r1, #254
  36ed20:	0589      	lsls	r1, r1, #22
  36ed22:	2700      	movs	r7, #0
  36ed24:	f70f ed88 	blx	27e838 <_stack+0x1fe838>
  36ed28:	2800      	cmp	r0, #0
  36ed2a:	d000      	beq.n	36ed2e <_ZN12SoundManager14setMusicVolumeEf+0x32>
  36ed2c:	2701      	movs	r7, #1
  36ed2e:	063f      	lsls	r7, r7, #24
  36ed30:	0e3f      	lsrs	r7, r7, #24
  36ed32:	2f00      	cmp	r7, #0
  36ed34:	d043      	beq.n	36edbe <_ZN12SoundManager14setMusicVolumeEf+0xc2>
  36ed36:	20fe      	movs	r0, #254
  36ed38:	0580      	lsls	r0, r0, #22
  36ed3a:	4b36      	ldr	r3, [pc, #216]	(36ee14 <_ZN12SoundManager14setMusicVolumeEf+0x118>)
  36ed3c:	58e3      	ldr	r3, [r4, r3]
  36ed3e:	6018      	str	r0, [r3, #0]
  36ed40:	4698      	mov	r8, r3
  36ed42:	f005 fb17 	bl	374374 <nativeSetMusicGain>
  36ed46:	200d      	movs	r0, #13
  36ed48:	f005 fae6 	bl	374318 <nativeIsMediaPlaying>
  36ed4c:	2800      	cmp	r0, #0
  36ed4e:	d048      	beq.n	36ede2 <_ZN12SoundManager14setMusicVolumeEf+0xe6>
  36ed50:	4643      	mov	r3, r8
  36ed52:	4931      	ldr	r1, [pc, #196]	(36ee18 <_ZN12SoundManager14setMusicVolumeEf+0x11c>)
  36ed54:	6818      	ldr	r0, [r3, #0]
  36ed56:	f710 ea1a 	blx	27f18c <_stack+0x1ff18c>
  36ed5a:	2201      	movs	r2, #1
  36ed5c:	1c01      	adds	r1, r0, #0
  36ed5e:	200d      	movs	r0, #13
  36ed60:	f005 f838 	bl	373dd4 <nativePlaySoundBig>
  36ed64:	4b2d      	ldr	r3, [pc, #180]	(36ee1c <_ZN12SoundManager14setMusicVolumeEf+0x120>)
  36ed66:	2201      	movs	r2, #1
  36ed68:	2100      	movs	r1, #0
  36ed6a:	58e3      	ldr	r3, [r4, r3]
  36ed6c:	a801      	add	r0, sp, #4
  36ed6e:	701a      	strb	r2, [r3, #0]
  36ed70:	2300      	movs	r3, #0
  36ed72:	2260      	movs	r2, #96
  36ed74:	9300      	str	r3, [sp, #0]
  36ed76:	f70f edf0 	blx	27e958 <_stack+0x1fe958>
  36ed7a:	4b29      	ldr	r3, [pc, #164]	(36ee20 <_ZN12SoundManager14setMusicVolumeEf+0x124>)
  36ed7c:	1c28      	adds	r0, r5, #0
  36ed7e:	191b      	adds	r3, r3, r4
  36ed80:	4698      	mov	r8, r3
  36ed82:	f70f efac 	blx	27ecdc <_stack+0x1fecdc>
  36ed86:	1c02      	adds	r2, r0, #0
  36ed88:	1c0b      	adds	r3, r1, #0
  36ed8a:	4668      	mov	r0, sp
  36ed8c:	4641      	mov	r1, r8
  36ed8e:	f710 e8a8 	blx	27eee0 <_stack+0x1feee0>
  36ed92:	f1da fb2d 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ed96:	4680      	mov	r8, r0
  36ed98:	2f00      	cmp	r7, #0
  36ed9a:	d01a      	beq.n	36edd2 <_ZN12SoundManager14setMusicVolumeEf+0xd6>
  36ed9c:	25fe      	movs	r5, #254
  36ed9e:	05ad      	lsls	r5, r5, #22
  36eda0:	4640      	mov	r0, r8
  36eda2:	2102      	movs	r1, #2
  36eda4:	1c2a      	adds	r2, r5, #0
  36eda6:	2300      	movs	r3, #0
  36eda8:	f1d9 fc58 	bl	54865c <_ZN3vox9VoxEngine12SetGroupGainEjff>
  36edac:	59a3      	ldr	r3, [r4, r6]
  36edae:	9a19      	ldr	r2, [sp, #100]
  36edb0:	681b      	ldr	r3, [r3, #0]
  36edb2:	429a      	cmp	r2, r3
  36edb4:	d125      	bne.n	36ee02 <_ZN12SoundManager14setMusicVolumeEf+0x106>
  36edb6:	b01a      	add	sp, #104
  36edb8:	bc04      	pop	{r2}
  36edba:	4690      	mov	r8, r2
  36edbc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36edbe:	1c28      	adds	r0, r5, #0
  36edc0:	2100      	movs	r1, #0
  36edc2:	f70f ef0e 	blx	27ebe0 <_stack+0x1febe0>
  36edc6:	1c03      	adds	r3, r0, #0
  36edc8:	1c28      	adds	r0, r5, #0
  36edca:	2b00      	cmp	r3, #0
  36edcc:	d0b5      	beq.n	36ed3a <_ZN12SoundManager14setMusicVolumeEf+0x3e>
  36edce:	2000      	movs	r0, #0
  36edd0:	e7b3      	b.n	36ed3a <_ZN12SoundManager14setMusicVolumeEf+0x3e>
  36edd2:	1c28      	adds	r0, r5, #0
  36edd4:	2100      	movs	r1, #0
  36edd6:	f70f ef04 	blx	27ebe0 <_stack+0x1febe0>
  36edda:	2800      	cmp	r0, #0
  36eddc:	d0e0      	beq.n	36eda0 <_ZN12SoundManager14setMusicVolumeEf+0xa4>
  36edde:	2500      	movs	r5, #0
  36ede0:	e7de      	b.n	36eda0 <_ZN12SoundManager14setMusicVolumeEf+0xa4>
  36ede2:	200c      	movs	r0, #12
  36ede4:	f005 fa98 	bl	374318 <nativeIsMediaPlaying>
  36ede8:	2800      	cmp	r0, #0
  36edea:	d0bb      	beq.n	36ed64 <_ZN12SoundManager14setMusicVolumeEf+0x68>
  36edec:	4643      	mov	r3, r8
  36edee:	6818      	ldr	r0, [r3, #0]
  36edf0:	4909      	ldr	r1, [pc, #36]	(36ee18 <_ZN12SoundManager14setMusicVolumeEf+0x11c>)
  36edf2:	f710 e9cc 	blx	27f18c <_stack+0x1ff18c>
  36edf6:	2201      	movs	r2, #1
  36edf8:	1c01      	adds	r1, r0, #0
  36edfa:	200c      	movs	r0, #12
  36edfc:	f004 ffea 	bl	373dd4 <nativePlaySoundBig>
  36ee00:	e7b0      	b.n	36ed64 <_ZN12SoundManager14setMusicVolumeEf+0x68>
  36ee02:	f70f ed26 	blx	27e850 <_stack+0x1fe850>
  36ee06:	46c0      	nop			(mov r8, r8)
  36ee08:	00304e7c 	.word	0x00304e7c
  36ee0c:	00002ec8 	.word	0x00002ec8
  36ee10:	00000a90 	.word	0x00000a90
  36ee14:	00001288 	.word	0x00001288
  36ee18:	42aa0000 	.word	0x42aa0000
  36ee1c:	000020bc 	.word	0x000020bc
  36ee20:	fff46fa8 	.word	0xfff46fa8
