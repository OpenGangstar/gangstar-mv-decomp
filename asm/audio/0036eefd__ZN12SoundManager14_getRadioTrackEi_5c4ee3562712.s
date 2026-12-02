/* _ZN12SoundManager14_getRadioTrackEi
 * SoundManager::_getRadioTrack(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49842
 * Address: 0x0036eefd  Size: 0xee
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49842
 * Status: analysis listing
 */

0036eefc <_ZN12SoundManager14_getRadioTrackEi>:
  36eefc:	b5f0      	push	{r4, r5, r6, r7, lr}
  36eefe:	4647      	mov	r7, r8
  36ef00:	b480      	push	{r7}
  36ef02:	2391      	movs	r3, #145
  36ef04:	009b      	lsls	r3, r3, #2
  36ef06:	58c3      	ldr	r3, [r0, r3]
  36ef08:	1c04      	adds	r4, r0, #0
  36ef0a:	4688      	mov	r8, r1
  36ef0c:	2b00      	cmp	r3, #0
  36ef0e:	d03e      	beq.n	36ef8e <_ZN12SoundManager14_getRadioTrackEi+0x92>
  36ef10:	2691      	movs	r6, #145
  36ef12:	00b6      	lsls	r6, r6, #2
  36ef14:	f134 f812 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  36ef18:	59a7      	ldr	r7, [r4, r6]
  36ef1a:	2592      	movs	r5, #146
  36ef1c:	00ad      	lsls	r5, r5, #2
  36ef1e:	1c39      	adds	r1, r7, #0
  36ef20:	f70f ef06 	blx	27ed30 <_stack+0x1fed30>
  36ef24:	5963      	ldr	r3, [r4, r5]
  36ef26:	008a      	lsls	r2, r1, #2
  36ef28:	58d2      	ldr	r2, [r2, r3]
  36ef2a:	4694      	mov	ip, r2
  36ef2c:	2a02      	cmp	r2, #2
  36ef2e:	d031      	beq.n	36ef94 <_ZN12SoundManager14_getRadioTrackEi+0x98>
  36ef30:	1e7b      	subs	r3, r7, #1
  36ef32:	2791      	movs	r7, #145
  36ef34:	00bf      	lsls	r7, r7, #2
  36ef36:	51e3      	str	r3, [r4, r7]
  36ef38:	4299      	cmp	r1, r3
  36ef3a:	da0d      	bge.n	36ef58 <_ZN12SoundManager14_getRadioTrackEi+0x5c>
  36ef3c:	1c4b      	adds	r3, r1, #1
  36ef3e:	2692      	movs	r6, #146
  36ef40:	008a      	lsls	r2, r1, #2
  36ef42:	009b      	lsls	r3, r3, #2
  36ef44:	00b6      	lsls	r6, r6, #2
  36ef46:	59a0      	ldr	r0, [r4, r6]
  36ef48:	3101      	adds	r1, #1
  36ef4a:	58c5      	ldr	r5, [r0, r3]
  36ef4c:	3304      	adds	r3, #4
  36ef4e:	5085      	str	r5, [r0, r2]
  36ef50:	59e0      	ldr	r0, [r4, r7]
  36ef52:	3204      	adds	r2, #4
  36ef54:	4288      	cmp	r0, r1
  36ef56:	dcf6      	bgt.n	36ef46 <_ZN12SoundManager14_getRadioTrackEi+0x4a>
  36ef58:	4662      	mov	r2, ip
  36ef5a:	2a00      	cmp	r2, #0
  36ef5c:	d108      	bne.n	36ef70 <_ZN12SoundManager14_getRadioTrackEi+0x74>
  36ef5e:	2397      	movs	r3, #151
  36ef60:	009b      	lsls	r3, r3, #2
  36ef62:	18e0      	adds	r0, r4, r3
  36ef64:	4641      	mov	r1, r8
  36ef66:	f7fe fdd3 	bl	36db10 <_ZN22RadioStationController16selectRandomSongEi>
  36ef6a:	bc04      	pop	{r2}
  36ef6c:	4690      	mov	r8, r2
  36ef6e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36ef70:	2a01      	cmp	r2, #1
  36ef72:	d006      	beq.n	36ef82 <_ZN12SoundManager14_getRadioTrackEi+0x86>
  36ef74:	2397      	movs	r3, #151
  36ef76:	009b      	lsls	r3, r3, #2
  36ef78:	18e0      	adds	r0, r4, r3
  36ef7a:	4641      	mov	r1, r8
  36ef7c:	f7fe fd88 	bl	36da90 <_ZN22RadioStationController18selectRandomJingleEi>
  36ef80:	e7f3      	b.n	36ef6a <_ZN12SoundManager14_getRadioTrackEi+0x6e>
  36ef82:	2297      	movs	r2, #151
  36ef84:	0092      	lsls	r2, r2, #2
  36ef86:	18a0      	adds	r0, r4, r2
  36ef88:	f7fe fd56 	bl	36da38 <_ZN22RadioStationController14selectRandomAdEv>
  36ef8c:	e7ed      	b.n	36ef6a <_ZN12SoundManager14_getRadioTrackEi+0x6e>
  36ef8e:	f7ff f9f9 	bl	36e384 <_ZN12SoundManager17_resetFrequenciesEv>
  36ef92:	e7bd      	b.n	36ef10 <_ZN12SoundManager14_getRadioTrackEi+0x14>
  36ef94:	2293      	movs	r2, #147
  36ef96:	0092      	lsls	r2, r2, #2
  36ef98:	5ca0      	ldrb	r0, [r4, r2]
  36ef9a:	2800      	cmp	r0, #0
  36ef9c:	d00f      	beq.n	36efbe <_ZN12SoundManager14_getRadioTrackEi+0xc2>
  36ef9e:	2f01      	cmp	r7, #1
  36efa0:	d013      	beq.n	36efca <_ZN12SoundManager14_getRadioTrackEi+0xce>
  36efa2:	3101      	adds	r1, #1
  36efa4:	008a      	lsls	r2, r1, #2
  36efa6:	42b9      	cmp	r1, r7
  36efa8:	da0c      	bge.n	36efc4 <_ZN12SoundManager14_getRadioTrackEi+0xc8>
  36efaa:	589b      	ldr	r3, [r3, r2]
  36efac:	469c      	mov	ip, r3
  36efae:	2393      	movs	r3, #147
  36efb0:	009b      	lsls	r3, r3, #2
  36efb2:	2200      	movs	r2, #0
  36efb4:	54e2      	strb	r2, [r4, r3]
  36efb6:	2391      	movs	r3, #145
  36efb8:	009b      	lsls	r3, r3, #2
  36efba:	58e7      	ldr	r7, [r4, r3]
  36efbc:	e7b8      	b.n	36ef30 <_ZN12SoundManager14_getRadioTrackEi+0x34>
  36efbe:	2301      	movs	r3, #1
  36efc0:	54a3      	strb	r3, [r4, r2]
  36efc2:	e7b5      	b.n	36ef30 <_ZN12SoundManager14_getRadioTrackEi+0x34>
  36efc4:	2200      	movs	r2, #0
  36efc6:	2100      	movs	r1, #0
  36efc8:	e7ef      	b.n	36efaa <_ZN12SoundManager14_getRadioTrackEi+0xae>
  36efca:	1c20      	adds	r0, r4, #0
  36efcc:	f7ff f9da 	bl	36e384 <_ZN12SoundManager17_resetFrequenciesEv>
  36efd0:	f133 ffb4 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  36efd4:	59a7      	ldr	r7, [r4, r6]
  36efd6:	1c39      	adds	r1, r7, #0
  36efd8:	f70f eeaa 	blx	27ed30 <_stack+0x1fed30>
  36efdc:	5963      	ldr	r3, [r4, r5]
  36efde:	008a      	lsls	r2, r1, #2
  36efe0:	58d2      	ldr	r2, [r2, r3]
  36efe2:	4694      	mov	ip, r2
  36efe4:	2a02      	cmp	r2, #2
  36efe6:	d1e2      	bne.n	36efae <_ZN12SoundManager14_getRadioTrackEi+0xb2>
  36efe8:	e7db      	b.n	36efa2 <_ZN12SoundManager14_getRadioTrackEi+0xa6>
