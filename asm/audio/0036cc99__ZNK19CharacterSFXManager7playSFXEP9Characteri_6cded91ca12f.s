/* _ZNK19CharacterSFXManager7playSFXEP9Characteri
 * CharacterSFXManager::playSFX(Character*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48175
 * Address: 0x0036cc99  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48175
 * Status: analysis listing
 */

0036cc98 <_ZNK19CharacterSFXManager7playSFXEP9Characteri>:
  36cc98:	b5f0      	push	{r4, r5, r6, r7, lr}
  36cc9a:	4647      	mov	r7, r8
  36cc9c:	b480      	push	{r7}
  36cc9e:	4d19      	ldr	r5, [pc, #100]	(36cd04 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x6c>)
  36cca0:	1c0c      	adds	r4, r1, #0
  36cca2:	23bb      	movs	r3, #187
  36cca4:	5965      	ldr	r5, [r4, r5]
  36cca6:	00db      	lsls	r3, r3, #3
  36cca8:	58c9      	ldr	r1, [r1, r3]
  36ccaa:	0093      	lsls	r3, r2, #2
  36ccac:	18eb      	adds	r3, r5, r3
  36ccae:	b086      	sub	sp, #24
  36ccb0:	f7ff fe48 	bl	36c944 <_ZNK19CharacterSFXManager12getRandomSFXEiiRi>
  36ccb4:	1c05      	adds	r5, r0, #0
  36ccb6:	2000      	movs	r0, #0
  36ccb8:	2d00      	cmp	r5, #0
  36ccba:	db15      	blt.n	36cce8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x50>
  36ccbc:	1c20      	adds	r0, r4, #0
  36ccbe:	f79f fbd7 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  36ccc2:	1e06      	subs	r6, r0, #0
  36ccc4:	d114      	bne.n	36ccf0 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x58>
  36ccc6:	f718 f969 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36ccca:	6823      	ldr	r3, [r4, #0]
  36cccc:	af03      	add	r7, sp, #12
  36ccce:	4680      	mov	r8, r0
  36ccd0:	6ddb      	ldr	r3, [r3, #92]
  36ccd2:	1c38      	adds	r0, r7, #0
  36ccd4:	1c21      	adds	r1, r4, #0
  36ccd6:	4798      	blx	r3
  36ccd8:	4640      	mov	r0, r8
  36ccda:	1c29      	adds	r1, r5, #0
  36ccdc:	1c3a      	adds	r2, r7, #0
  36ccde:	2300      	movs	r3, #0
  36cce0:	9600      	str	r6, [sp, #0]
  36cce2:	f001 fe23 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  36cce6:	2001      	movs	r0, #1
  36cce8:	b006      	add	sp, #24
  36ccea:	bc04      	pop	{r2}
  36ccec:	4690      	mov	r8, r2
  36ccee:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36ccf0:	f718 f954 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36ccf4:	2300      	movs	r3, #0
  36ccf6:	1c29      	adds	r1, r5, #0
  36ccf8:	2200      	movs	r2, #0
  36ccfa:	9300      	str	r3, [sp, #0]
  36ccfc:	f001 fe16 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  36cd00:	2001      	movs	r0, #1
  36cd02:	e7f1      	b.n	36cce8 <_ZNK19CharacterSFXManager7playSFXEP9Characteri+0x50>
  36cd04:	000005dc 	.word	0x000005dc
