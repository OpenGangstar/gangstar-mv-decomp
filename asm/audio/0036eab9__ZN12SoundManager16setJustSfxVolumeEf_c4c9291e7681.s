/* _ZN12SoundManager16setJustSfxVolumeEf
 * SoundManager::setJustSfxVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47084
 * Address: 0x0036eab9  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47084
 * Status: analysis listing
 */

0036eab8 <_ZN12SoundManager16setJustSfxVolumeEf>:
  36eab8:	b570      	push	{r4, r5, r6, lr}
  36eaba:	4b12      	ldr	r3, [pc, #72]	(36eb04 <_ZN12SoundManager16setJustSfxVolumeEf+0x4c>)
  36eabc:	4a12      	ldr	r2, [pc, #72]	(36eb08 <_ZN12SoundManager16setJustSfxVolumeEf+0x50>)
  36eabe:	1c0c      	adds	r4, r1, #0
  36eac0:	447b      	add	r3, pc
  36eac2:	589b      	ldr	r3, [r3, r2]
  36eac4:	781b      	ldrb	r3, [r3, #0]
  36eac6:	2b00      	cmp	r3, #0
  36eac8:	d100      	bne.n	36eacc <_ZN12SoundManager16setJustSfxVolumeEf+0x14>
  36eaca:	bd70      	pop	{r4, r5, r6, pc}
  36eacc:	f1da fc90 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36ead0:	21fe      	movs	r1, #254
  36ead2:	1c05      	adds	r5, r0, #0
  36ead4:	0589      	lsls	r1, r1, #22
  36ead6:	1c20      	adds	r0, r4, #0
  36ead8:	f70f eeae 	blx	27e838 <_stack+0x1fe838>
  36eadc:	2800      	cmp	r0, #0
  36eade:	d10d      	bne.n	36eafc <_ZN12SoundManager16setJustSfxVolumeEf+0x44>
  36eae0:	1c20      	adds	r0, r4, #0
  36eae2:	2100      	movs	r1, #0
  36eae4:	f710 e87c 	blx	27ebe0 <_stack+0x1febe0>
  36eae8:	2800      	cmp	r0, #0
  36eaea:	d000      	beq.n	36eaee <_ZN12SoundManager16setJustSfxVolumeEf+0x36>
  36eaec:	2400      	movs	r4, #0
  36eaee:	1c28      	adds	r0, r5, #0
  36eaf0:	2104      	movs	r1, #4
  36eaf2:	1c22      	adds	r2, r4, #0
  36eaf4:	2300      	movs	r3, #0
  36eaf6:	f1d9 fdb1 	bl	54865c <_ZN3vox9VoxEngine12SetGroupGainEjff>
  36eafa:	e7e6      	b.n	36eaca <_ZN12SoundManager16setJustSfxVolumeEf+0x12>
  36eafc:	24fe      	movs	r4, #254
  36eafe:	05a4      	lsls	r4, r4, #22
  36eb00:	e7f5      	b.n	36eaee <_ZN12SoundManager16setJustSfxVolumeEf+0x36>
  36eb02:	46c0      	nop			(mov r8, r8)
  36eb04:	003050c4 	.word	0x003050c4
  36eb08:	00000a90 	.word	0x00000a90
