/* _ZNK6Weapon7hasAmmoEP11WeaponInfos
 * Weapon::hasAmmo(WeaponInfos*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57434
 * Address: 0x002c5a45  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57434
 * Status: analysis listing
 */

002c5a44 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>:
  2c5a44:	b570      	push	{r4, r5, r6, lr}
  2c5a46:	4b0e      	ldr	r3, [pc, #56]	(2c5a80 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x3c>)
  2c5a48:	1c06      	adds	r6, r0, #0
  2c5a4a:	447b      	add	r3, pc
  2c5a4c:	1e0c      	subs	r4, r1, #0
  2c5a4e:	d008      	beq.n	2c5a62 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x1e>
  2c5a50:	4a0c      	ldr	r2, [pc, #48]	(2c5a84 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x40>)
  2c5a52:	1c21      	adds	r1, r4, #0
  2c5a54:	589b      	ldr	r3, [r3, r2]
  2c5a56:	681d      	ldr	r5, [r3, #0]
  2c5a58:	1c28      	adds	r0, r5, #0
  2c5a5a:	f001 ff57 	bl	2c790c <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  2c5a5e:	2800      	cmp	r0, #0
  2c5a60:	d001      	beq.n	2c5a66 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x22>
  2c5a62:	2001      	movs	r0, #1
  2c5a64:	bd70      	pop	{r4, r5, r6, pc}
  2c5a66:	1c30      	adds	r0, r6, #0
  2c5a68:	f7ff fd5e 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2c5a6c:	1c22      	adds	r2, r4, #0
  2c5a6e:	1c01      	adds	r1, r0, #0
  2c5a70:	1c28      	adds	r0, r5, #0
  2c5a72:	f001 ff4f 	bl	2c7914 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  2c5a76:	17c3      	asrs	r3, r0, #31
  2c5a78:	1a18      	subs	r0, r3, r0
  2c5a7a:	0fc0      	lsrs	r0, r0, #31
  2c5a7c:	e7f2      	b.n	2c5a64 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x20>
  2c5a7e:	46c0      	nop			(mov r8, r8)
  2c5a80:	003ae13a 	.word	0x003ae13a
  2c5a84:	00001224 	.word	0x00001224
