/* _ZN12SoundManager18setInterfaceVolumeEf
 * SoundManager::setInterfaceVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58116
 * Address: 0x0036eb0d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58116
 * Status: analysis listing
 */

0036eb0c <_ZN12SoundManager18setInterfaceVolumeEf>:
  36eb0c:	b570      	push	{r4, r5, r6, lr}
  36eb0e:	4b12      	ldr	r3, [pc, #72]	(36eb58 <_ZN12SoundManager18setInterfaceVolumeEf+0x4c>)
  36eb10:	4a12      	ldr	r2, [pc, #72]	(36eb5c <_ZN12SoundManager18setInterfaceVolumeEf+0x50>)
  36eb12:	1c0c      	adds	r4, r1, #0
  36eb14:	447b      	add	r3, pc
  36eb16:	589b      	ldr	r3, [r3, r2]
  36eb18:	781b      	ldrb	r3, [r3, #0]
  36eb1a:	2b00      	cmp	r3, #0
  36eb1c:	d100      	bne.n	36eb20 <_ZN12SoundManager18setInterfaceVolumeEf+0x14>
  36eb1e:	bd70      	pop	{r4, r5, r6, pc}
  36eb20:	f1da fc66 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36eb24:	21fe      	movs	r1, #254
  36eb26:	1c05      	adds	r5, r0, #0
  36eb28:	0589      	lsls	r1, r1, #22
  36eb2a:	1c20      	adds	r0, r4, #0
  36eb2c:	f70f ee84 	blx	27e838 <_stack+0x1fe838>
  36eb30:	2800      	cmp	r0, #0
  36eb32:	d10e      	bne.n	36eb52 <_ZN12SoundManager18setInterfaceVolumeEf+0x46>
  36eb34:	1c20      	adds	r0, r4, #0
  36eb36:	2100      	movs	r1, #0
  36eb38:	f710 e852 	blx	27ebe0 <_stack+0x1febe0>
  36eb3c:	2800      	cmp	r0, #0
  36eb3e:	d000      	beq.n	36eb42 <_ZN12SoundManager18setInterfaceVolumeEf+0x36>
  36eb40:	2400      	movs	r4, #0
  36eb42:	2180      	movs	r1, #128
  36eb44:	1c28      	adds	r0, r5, #0
  36eb46:	0049      	lsls	r1, r1, #1
  36eb48:	1c22      	adds	r2, r4, #0
  36eb4a:	2300      	movs	r3, #0
  36eb4c:	f1d9 fd86 	bl	54865c <_ZN3vox9VoxEngine12SetGroupGainEjff>
  36eb50:	e7e5      	b.n	36eb1e <_ZN12SoundManager18setInterfaceVolumeEf+0x12>
  36eb52:	24fe      	movs	r4, #254
  36eb54:	05a4      	lsls	r4, r4, #22
  36eb56:	e7f4      	b.n	36eb42 <_ZN12SoundManager18setInterfaceVolumeEf+0x36>
  36eb58:	00305070 	.word	0x00305070
  36eb5c:	00000a90 	.word	0x00000a90
