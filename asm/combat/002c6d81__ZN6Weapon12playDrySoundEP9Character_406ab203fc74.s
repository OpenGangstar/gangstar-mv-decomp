/* _ZN6Weapon12playDrySoundEP9Character
 * Weapon::playDrySound(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61803
 * Address: 0x002c6d81  Size: 0x96
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61803
 * Status: analysis listing
 */

002c6d80 <_ZN6Weapon12playDrySoundEP9Character>:
  2c6d80:	b570      	push	{r4, r5, r6, lr}
  2c6d82:	b08c      	sub	sp, #48
  2c6d84:	2300      	movs	r3, #0
  2c6d86:	ac09      	add	r4, sp, #36
  2c6d88:	1c05      	adds	r5, r0, #0
  2c6d8a:	1c0e      	adds	r6, r1, #0
  2c6d8c:	9309      	str	r3, [sp, #36]
  2c6d8e:	6063      	str	r3, [r4, #4]
  2c6d90:	60a3      	str	r3, [r4, #8]
  2c6d92:	2900      	cmp	r1, #0
  2c6d94:	d004      	beq.n	2c6da0 <_ZN6Weapon12playDrySoundEP9Character+0x20>
  2c6d96:	1c08      	adds	r0, r1, #0
  2c6d98:	f7c7 fcda 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2c6d9c:	2800      	cmp	r0, #0
  2c6d9e:	d11b      	bne.n	2c6dd8 <_ZN6Weapon12playDrySoundEP9Character+0x58>
  2c6da0:	682b      	ldr	r3, [r5, #0]
  2c6da2:	ae03      	add	r6, sp, #12
  2c6da4:	1c30      	adds	r0, r6, #0
  2c6da6:	6ddb      	ldr	r3, [r3, #92]
  2c6da8:	1c29      	adds	r1, r5, #0
  2c6daa:	4798      	blx	r3
  2c6dac:	9b03      	ldr	r3, [sp, #12]
  2c6dae:	1c28      	adds	r0, r5, #0
  2c6db0:	9309      	str	r3, [sp, #36]
  2c6db2:	6873      	ldr	r3, [r6, #4]
  2c6db4:	6063      	str	r3, [r4, #4]
  2c6db6:	68b3      	ldr	r3, [r6, #8]
  2c6db8:	60a3      	str	r3, [r4, #8]
  2c6dba:	f7fe fbb3 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c6dbe:	280a      	cmp	r0, #10
  2c6dc0:	d021      	beq.n	2c6e06 <_ZN6Weapon12playDrySoundEP9Character+0x86>
  2c6dc2:	f7be f8eb 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6dc6:	2182      	movs	r1, #130
  2c6dc8:	2300      	movs	r3, #0
  2c6dca:	0049      	lsls	r1, r1, #1
  2c6dcc:	1c22      	adds	r2, r4, #0
  2c6dce:	9300      	str	r3, [sp, #0]
  2c6dd0:	f0a7 fdac 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6dd4:	b00c      	add	sp, #48
  2c6dd6:	bd70      	pop	{r4, r5, r6, pc}
  2c6dd8:	6832      	ldr	r2, [r6, #0]
  2c6dda:	2386      	movs	r3, #134
  2c6ddc:	005b      	lsls	r3, r3, #1
  2c6dde:	58d3      	ldr	r3, [r2, r3]
  2c6de0:	1c30      	adds	r0, r6, #0
  2c6de2:	4798      	blx	r3
  2c6de4:	6803      	ldr	r3, [r0, #0]
  2c6de6:	ae06      	add	r6, sp, #24
  2c6de8:	1c01      	adds	r1, r0, #0
  2c6dea:	6ddb      	ldr	r3, [r3, #92]
  2c6dec:	1c30      	adds	r0, r6, #0
  2c6dee:	4798      	blx	r3
  2c6df0:	9b06      	ldr	r3, [sp, #24]
  2c6df2:	1c28      	adds	r0, r5, #0
  2c6df4:	6023      	str	r3, [r4, #0]
  2c6df6:	6873      	ldr	r3, [r6, #4]
  2c6df8:	6063      	str	r3, [r4, #4]
  2c6dfa:	68b3      	ldr	r3, [r6, #8]
  2c6dfc:	60a3      	str	r3, [r4, #8]
  2c6dfe:	f7fe fb91 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c6e02:	280a      	cmp	r0, #10
  2c6e04:	d1dd      	bne.n	2c6dc2 <_ZN6Weapon12playDrySoundEP9Character+0x42>
  2c6e06:	2388      	movs	r3, #136
  2c6e08:	58eb      	ldr	r3, [r5, r3]
  2c6e0a:	2b00      	cmp	r3, #0
  2c6e0c:	dbd9      	blt.n	2c6dc2 <_ZN6Weapon12playDrySoundEP9Character+0x42>
  2c6e0e:	1c28      	adds	r0, r5, #0
  2c6e10:	f7ff ffa2 	bl	2c6d58 <_ZN6Weapon14stopShootSoundEv>
  2c6e14:	e7d5      	b.n	2c6dc2 <_ZN6Weapon12playDrySoundEP9Character+0x42>
