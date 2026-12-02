/* _ZN6Weapon15playReloadSoundEP9Character
 * Weapon::playReloadSound(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66392
 * Address: 0x002c6e19  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66392
 * Status: analysis listing
 */

002c6e18 <_ZN6Weapon15playReloadSoundEP9Character>:
  2c6e18:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c6e1a:	4d4b      	ldr	r5, [pc, #300]	(2c6f48 <_ZN6Weapon15playReloadSoundEP9Character+0x130>)
  2c6e1c:	b08d      	sub	sp, #52
  2c6e1e:	2300      	movs	r3, #0
  2c6e20:	ac09      	add	r4, sp, #36
  2c6e22:	447d      	add	r5, pc
  2c6e24:	1c06      	adds	r6, r0, #0
  2c6e26:	1c0f      	adds	r7, r1, #0
  2c6e28:	9309      	str	r3, [sp, #36]
  2c6e2a:	6063      	str	r3, [r4, #4]
  2c6e2c:	60a3      	str	r3, [r4, #8]
  2c6e2e:	2900      	cmp	r1, #0
  2c6e30:	d004      	beq.n	2c6e3c <_ZN6Weapon15playReloadSoundEP9Character+0x24>
  2c6e32:	1c08      	adds	r0, r1, #0
  2c6e34:	f7c7 fc8c 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2c6e38:	2800      	cmp	r0, #0
  2c6e3a:	d128      	bne.n	2c6e8e <_ZN6Weapon15playReloadSoundEP9Character+0x76>
  2c6e3c:	6833      	ldr	r3, [r6, #0]
  2c6e3e:	af03      	add	r7, sp, #12
  2c6e40:	1c38      	adds	r0, r7, #0
  2c6e42:	6ddb      	ldr	r3, [r3, #92]
  2c6e44:	1c31      	adds	r1, r6, #0
  2c6e46:	4798      	blx	r3
  2c6e48:	9b03      	ldr	r3, [sp, #12]
  2c6e4a:	9309      	str	r3, [sp, #36]
  2c6e4c:	687b      	ldr	r3, [r7, #4]
  2c6e4e:	6063      	str	r3, [r4, #4]
  2c6e50:	68bb      	ldr	r3, [r7, #8]
  2c6e52:	60a3      	str	r3, [r4, #8]
  2c6e54:	1c30      	adds	r0, r6, #0
  2c6e56:	f7fe fb65 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c6e5a:	3803      	subs	r0, #3
  2c6e5c:	280b      	cmp	r0, #11
  2c6e5e:	d814      	bhi.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6e60:	4b3a      	ldr	r3, [pc, #232]	(2c6f4c <_ZN6Weapon15playReloadSoundEP9Character+0x134>)
  2c6e62:	0080      	lsls	r0, r0, #2
  2c6e64:	18ed      	adds	r5, r5, r3
  2c6e66:	582b      	ldr	r3, [r5, r0]
  2c6e68:	195d      	adds	r5, r3, r5
  2c6e6a:	46af      	mov	pc, r5
  2c6e6c:	2388      	movs	r3, #136
  2c6e6e:	58f3      	ldr	r3, [r6, r3]
  2c6e70:	2b00      	cmp	r3, #0
  2c6e72:	db02      	blt.n	2c6e7a <_ZN6Weapon15playReloadSoundEP9Character+0x62>
  2c6e74:	1c30      	adds	r0, r6, #0
  2c6e76:	f7ff ff6f 	bl	2c6d58 <_ZN6Weapon14stopShootSoundEv>
  2c6e7a:	f7be f88f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6e7e:	2300      	movs	r3, #0
  2c6e80:	21e4      	movs	r1, #228
  2c6e82:	1c22      	adds	r2, r4, #0
  2c6e84:	9300      	str	r3, [sp, #0]
  2c6e86:	f0a7 fd51 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6e8a:	b00d      	add	sp, #52
  2c6e8c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c6e8e:	683a      	ldr	r2, [r7, #0]
  2c6e90:	2386      	movs	r3, #134
  2c6e92:	005b      	lsls	r3, r3, #1
  2c6e94:	58d3      	ldr	r3, [r2, r3]
  2c6e96:	1c38      	adds	r0, r7, #0
  2c6e98:	4798      	blx	r3
  2c6e9a:	6803      	ldr	r3, [r0, #0]
  2c6e9c:	af06      	add	r7, sp, #24
  2c6e9e:	1c01      	adds	r1, r0, #0
  2c6ea0:	6ddb      	ldr	r3, [r3, #92]
  2c6ea2:	1c38      	adds	r0, r7, #0
  2c6ea4:	4798      	blx	r3
  2c6ea6:	9b06      	ldr	r3, [sp, #24]
  2c6ea8:	6023      	str	r3, [r4, #0]
  2c6eaa:	687b      	ldr	r3, [r7, #4]
  2c6eac:	6063      	str	r3, [r4, #4]
  2c6eae:	68bb      	ldr	r3, [r7, #8]
  2c6eb0:	60a3      	str	r3, [r4, #8]
  2c6eb2:	e7cf      	b.n	2c6e54 <_ZN6Weapon15playReloadSoundEP9Character+0x3c>
  2c6eb4:	f7be f872 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6eb8:	2300      	movs	r3, #0
  2c6eba:	21fe      	movs	r1, #254
  2c6ebc:	1c22      	adds	r2, r4, #0
  2c6ebe:	9300      	str	r3, [sp, #0]
  2c6ec0:	f0a7 fd34 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6ec4:	e7e1      	b.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6ec6:	f7be f869 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6eca:	2300      	movs	r3, #0
  2c6ecc:	21d9      	movs	r1, #217
  2c6ece:	1c22      	adds	r2, r4, #0
  2c6ed0:	9300      	str	r3, [sp, #0]
  2c6ed2:	f0a7 fd2b 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6ed6:	e7d8      	b.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6ed8:	f7be f860 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6edc:	2300      	movs	r3, #0
  2c6ede:	21d8      	movs	r1, #216
  2c6ee0:	1c22      	adds	r2, r4, #0
  2c6ee2:	9300      	str	r3, [sp, #0]
  2c6ee4:	f0a7 fd22 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6ee8:	e7cf      	b.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6eea:	f7be f857 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6eee:	2300      	movs	r3, #0
  2c6ef0:	21fc      	movs	r1, #252
  2c6ef2:	1c22      	adds	r2, r4, #0
  2c6ef4:	9300      	str	r3, [sp, #0]
  2c6ef6:	f0a7 fd19 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6efa:	e7c6      	b.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6efc:	f7be f84e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6f00:	2300      	movs	r3, #0
  2c6f02:	4913      	ldr	r1, [pc, #76]	(2c6f50 <_ZN6Weapon15playReloadSoundEP9Character+0x138>)
  2c6f04:	1c22      	adds	r2, r4, #0
  2c6f06:	9300      	str	r3, [sp, #0]
  2c6f08:	f0a7 fd10 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6f0c:	e7bd      	b.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6f0e:	f7be f845 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6f12:	2180      	movs	r1, #128
  2c6f14:	2300      	movs	r3, #0
  2c6f16:	0049      	lsls	r1, r1, #1
  2c6f18:	1c22      	adds	r2, r4, #0
  2c6f1a:	9300      	str	r3, [sp, #0]
  2c6f1c:	f0a7 fd06 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6f20:	e7b3      	b.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6f22:	f7be f83b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6f26:	2300      	movs	r3, #0
  2c6f28:	21ce      	movs	r1, #206
  2c6f2a:	1c22      	adds	r2, r4, #0
  2c6f2c:	9300      	str	r3, [sp, #0]
  2c6f2e:	f0a7 fcfd 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6f32:	e7aa      	b.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6f34:	f7be f832 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6f38:	2300      	movs	r3, #0
  2c6f3a:	21fa      	movs	r1, #250
  2c6f3c:	1c22      	adds	r2, r4, #0
  2c6f3e:	9300      	str	r3, [sp, #0]
  2c6f40:	f0a7 fcf4 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6f44:	e7a1      	b.n	2c6e8a <_ZN6Weapon15playReloadSoundEP9Character+0x72>
  2c6f46:	46c0      	nop			(mov r8, r8)
  2c6f48:	003acd62 	.word	0x003acd62
  2c6f4c:	fff468ec 	.word	0xfff468ec
  2c6f50:	00000101 	.word	0x00000101
