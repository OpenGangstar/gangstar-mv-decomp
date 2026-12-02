/* _ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri
 * CharacterSFXManager::playMeleeWooshSFX(Character*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50010
 * Address: 0x0036bb79  Size: 0x6e
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50010
 * Status: analysis listing
 */

0036bb78 <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri>:
  36bb78:	b5f0      	push	{r4, r5, r6, r7, lr}
  36bb7a:	4647      	mov	r7, r8
  36bb7c:	b480      	push	{r7}
  36bb7e:	b088      	sub	sp, #32
  36bb80:	1c08      	adds	r0, r1, #0
  36bb82:	1c0c      	adds	r4, r1, #0
  36bb84:	1c16      	adds	r6, r2, #0
  36bb86:	f732 fcef 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  36bb8a:	1e05      	subs	r5, r0, #0
  36bb8c:	d003      	beq.n	36bb96 <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri+0x1e>
  36bb8e:	b008      	add	sp, #32
  36bb90:	bc04      	pop	{r2}
  36bb92:	4690      	mov	r8, r2
  36bb94:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36bb96:	6822      	ldr	r2, [r4, #0]
  36bb98:	239e      	movs	r3, #158
  36bb9a:	005b      	lsls	r3, r3, #1
  36bb9c:	58d3      	ldr	r3, [r2, r3]
  36bb9e:	1c20      	adds	r0, r4, #0
  36bba0:	4798      	blx	r3
  36bba2:	f759 fcbf 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  36bba6:	2802      	cmp	r0, #2
  36bba8:	d011      	beq.n	36bbce <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri+0x56>
  36bbaa:	f719 f9f7 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36bbae:	6823      	ldr	r3, [r4, #0]
  36bbb0:	af02      	add	r7, sp, #8
  36bbb2:	1c21      	adds	r1, r4, #0
  36bbb4:	4680      	mov	r8, r0
  36bbb6:	6ddb      	ldr	r3, [r3, #92]
  36bbb8:	1c38      	adds	r0, r7, #0
  36bbba:	4798      	blx	r3
  36bbbc:	1c31      	adds	r1, r6, #0
  36bbbe:	31e0      	adds	r1, #224
  36bbc0:	4640      	mov	r0, r8
  36bbc2:	1c3a      	adds	r2, r7, #0
  36bbc4:	2300      	movs	r3, #0
  36bbc6:	9500      	str	r5, [sp, #0]
  36bbc8:	f002 feb0 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  36bbcc:	e7df      	b.n	36bb8e <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri+0x16>
  36bbce:	f719 f9e5 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36bbd2:	6823      	ldr	r3, [r4, #0]
  36bbd4:	af05      	add	r7, sp, #20
  36bbd6:	1c21      	adds	r1, r4, #0
  36bbd8:	4680      	mov	r8, r0
  36bbda:	6ddb      	ldr	r3, [r3, #92]
  36bbdc:	1c38      	adds	r0, r7, #0
  36bbde:	4798      	blx	r3
  36bbe0:	1c31      	adds	r1, r6, #0
  36bbe2:	31d4      	adds	r1, #212
  36bbe4:	e7ec      	b.n	36bbc0 <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri+0x48>
