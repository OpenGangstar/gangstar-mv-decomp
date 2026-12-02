/* _ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib
 * CharacterSFXManager::triggerAnimationMapSound(Character*, int, int, int, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53826
 * Address: 0x0036cd09  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53826
 * Status: analysis listing
 */

0036cd08 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib>:
  36cd08:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36cd0a:	ad06      	add	r5, sp, #24
  36cd0c:	cd40      	ldmia	r5!, {r6}
  36cd0e:	4c24      	ldr	r4, [pc, #144]	(36cda0 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x98>)
  36cd10:	782f      	ldrb	r7, [r5, #0]
  36cd12:	4d24      	ldr	r5, [pc, #144]	(36cda4 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x9c>)
  36cd14:	447c      	add	r4, pc
  36cd16:	5964      	ldr	r4, [r4, r5]
  36cd18:	78e4      	ldrb	r4, [r4, #3]
  36cd1a:	2c00      	cmp	r4, #0
  36cd1c:	d01d      	beq.n	36cd5a <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x52>
  36cd1e:	6904      	ldr	r4, [r0, #16]
  36cd20:	0092      	lsls	r2, r2, #2
  36cd22:	5912      	ldr	r2, [r2, r4]
  36cd24:	4694      	mov	ip, r2
  36cd26:	2f00      	cmp	r7, #0
  36cd28:	d020      	beq.n	36cd6c <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x64>
  36cd2a:	4664      	mov	r4, ip
  36cd2c:	6825      	ldr	r5, [r4, #0]
  36cd2e:	1e6a      	subs	r2, r5, #1
  36cd30:	d412      	bmi.n	36cd58 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x50>
  36cd32:	6864      	ldr	r4, [r4, #4]
  36cd34:	0097      	lsls	r7, r2, #2
  36cd36:	593f      	ldr	r7, [r7, r4]
  36cd38:	42bb      	cmp	r3, r7
  36cd3a:	dd2c      	ble.n	36cd96 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x8e>
  36cd3c:	42be      	cmp	r6, r7
  36cd3e:	dc2a      	bgt.n	36cd96 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x8e>
  36cd40:	3d02      	subs	r5, #2
  36cd42:	00ad      	lsls	r5, r5, #2
  36cd44:	1964      	adds	r4, r4, r5
  36cd46:	e005      	b.n	36cd54 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x4c>
  36cd48:	6825      	ldr	r5, [r4, #0]
  36cd4a:	429d      	cmp	r5, r3
  36cd4c:	da23      	bge.n	36cd96 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x8e>
  36cd4e:	3c04      	subs	r4, #4
  36cd50:	42b5      	cmp	r5, r6
  36cd52:	db20      	blt.n	36cd96 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x8e>
  36cd54:	3a01      	subs	r2, #1
  36cd56:	d5f7      	bpl.n	36cd48 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x40>
  36cd58:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36cd5a:	6904      	ldr	r4, [r0, #16]
  36cd5c:	0092      	lsls	r2, r2, #2
  36cd5e:	5912      	ldr	r2, [r2, r4]
  36cd60:	4694      	mov	ip, r2
  36cd62:	6892      	ldr	r2, [r2, #8]
  36cd64:	2a25      	cmp	r2, #37
  36cd66:	d0f7      	beq.n	36cd58 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x50>
  36cd68:	2f00      	cmp	r7, #0
  36cd6a:	d1de      	bne.n	36cd2a <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x22>
  36cd6c:	4662      	mov	r2, ip
  36cd6e:	6817      	ldr	r7, [r2, #0]
  36cd70:	2f00      	cmp	r7, #0
  36cd72:	ddf1      	ble.n	36cd58 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x50>
  36cd74:	4664      	mov	r4, ip
  36cd76:	6862      	ldr	r2, [r4, #4]
  36cd78:	2500      	movs	r5, #0
  36cd7a:	6814      	ldr	r4, [r2, #0]
  36cd7c:	42a3      	cmp	r3, r4
  36cd7e:	db03      	blt.n	36cd88 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x80>
  36cd80:	2b00      	cmp	r3, #0
  36cd82:	d103      	bne.n	36cd8c <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x84>
  36cd84:	2c00      	cmp	r4, #0
  36cd86:	d101      	bne.n	36cd8c <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x84>
  36cd88:	42a6      	cmp	r6, r4
  36cd8a:	da04      	bge.n	36cd96 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x8e>
  36cd8c:	3501      	adds	r5, #1
  36cd8e:	3204      	adds	r2, #4
  36cd90:	42af      	cmp	r7, r5
  36cd92:	dcf2      	bgt.n	36cd7a <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x72>
  36cd94:	e7e0      	b.n	36cd58 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x50>
  36cd96:	4667      	mov	r7, ip
  36cd98:	68ba      	ldr	r2, [r7, #8]
  36cd9a:	f7ff ff7d 	bl	36cc98 <_ZNK19CharacterSFXManager7playSFXEP9Characteri>
  36cd9e:	e7db      	b.n	36cd58 <_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib+0x50>
  36cda0:	00306e70 	.word	0x00306e70
  36cda4:	00001354 	.word	0x00001354
