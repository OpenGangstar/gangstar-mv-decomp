/* _ZNK19CharacterSFXManager18playMeleeAttackSFXEP9Characteri
 * CharacterSFXManager::playMeleeAttackSFX(Character*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64061
 * Address: 0x0036cda9  Size: 0x7a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64061
 * Status: analysis listing
 */

0036cda8 <_ZNK19CharacterSFXManager18playMeleeAttackSFXEP9Characteri>:
  36cda8:	b5f0      	push	{r4, r5, r6, r7, lr}
  36cdaa:	4647      	mov	r7, r8
  36cdac:	b480      	push	{r7}
  36cdae:	1c07      	adds	r7, r0, #0
  36cdb0:	b088      	sub	sp, #32
  36cdb2:	1c08      	adds	r0, r1, #0
  36cdb4:	1c0c      	adds	r4, r1, #0
  36cdb6:	1c16      	adds	r6, r2, #0
  36cdb8:	f731 fbd6 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  36cdbc:	1e05      	subs	r5, r0, #0
  36cdbe:	d11e      	bne.n	36cdfe <_ZNK19CharacterSFXManager18playMeleeAttackSFXEP9Characteri+0x56>
  36cdc0:	6822      	ldr	r2, [r4, #0]
  36cdc2:	239e      	movs	r3, #158
  36cdc4:	005b      	lsls	r3, r3, #1
  36cdc6:	58d3      	ldr	r3, [r2, r3]
  36cdc8:	1c20      	adds	r0, r4, #0
  36cdca:	4798      	blx	r3
  36cdcc:	f758 fbaa 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  36cdd0:	2802      	cmp	r0, #2
  36cdd2:	d01a      	beq.n	36ce0a <_ZNK19CharacterSFXManager18playMeleeAttackSFXEP9Characteri+0x62>
  36cdd4:	f718 f8e2 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36cdd8:	6823      	ldr	r3, [r4, #0]
  36cdda:	af02      	add	r7, sp, #8
  36cddc:	1c21      	adds	r1, r4, #0
  36cdde:	4680      	mov	r8, r0
  36cde0:	6ddb      	ldr	r3, [r3, #92]
  36cde2:	1c38      	adds	r0, r7, #0
  36cde4:	4798      	blx	r3
  36cde6:	1c31      	adds	r1, r6, #0
  36cde8:	31dd      	adds	r1, #221
  36cdea:	4640      	mov	r0, r8
  36cdec:	1c3a      	adds	r2, r7, #0
  36cdee:	2300      	movs	r3, #0
  36cdf0:	9500      	str	r5, [sp, #0]
  36cdf2:	f001 fd9b 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  36cdf6:	b008      	add	sp, #32
  36cdf8:	bc04      	pop	{r2}
  36cdfa:	4690      	mov	r8, r2
  36cdfc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36cdfe:	1c38      	adds	r0, r7, #0
  36ce00:	1c21      	adds	r1, r4, #0
  36ce02:	2222      	movs	r2, #34
  36ce04:	f7ff ff48 	bl	36cc98 <_ZNK19CharacterSFXManager7playSFXEP9Characteri>
  36ce08:	e7f5      	b.n	36cdf6 <_ZNK19CharacterSFXManager18playMeleeAttackSFXEP9Characteri+0x4e>
  36ce0a:	f718 f8c7 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36ce0e:	6823      	ldr	r3, [r4, #0]
  36ce10:	af05      	add	r7, sp, #20
  36ce12:	1c21      	adds	r1, r4, #0
  36ce14:	4680      	mov	r8, r0
  36ce16:	6ddb      	ldr	r3, [r3, #92]
  36ce18:	1c38      	adds	r0, r7, #0
  36ce1a:	4798      	blx	r3
  36ce1c:	1c31      	adds	r1, r6, #0
  36ce1e:	31d1      	adds	r1, #209
  36ce20:	e7e3      	b.n	36cdea <_ZNK19CharacterSFXManager18playMeleeAttackSFXEP9Characteri+0x42>
