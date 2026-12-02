/* _ZN13WeaponManager7setAmmoEiiR11WeaponInfos
 * WeaponManager::setAmmo(int, int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70150
 * Address: 0x002c792d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70150
 * Status: analysis listing
 */

002c792c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>:
  2c792c:	2900      	cmp	r1, #0
  2c792e:	db08      	blt.n	2c7942 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0x16>
  2c7930:	2071      	movs	r0, #113
  2c7932:	5c18      	ldrb	r0, [r3, r0]
  2c7934:	2800      	cmp	r0, #0
  2c7936:	d105      	bne.n	2c7944 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0x18>
  2c7938:	2909      	cmp	r1, #9
  2c793a:	d002      	beq.n	2c7942 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0x16>
  2c793c:	3110      	adds	r1, #16
  2c793e:	0089      	lsls	r1, r1, #2
  2c7940:	50ca      	str	r2, [r1, r3]
  2c7942:	4770      	bx	lr
  2c7944:	1c08      	adds	r0, r1, #0
  2c7946:	3010      	adds	r0, #16
  2c7948:	0080      	lsls	r0, r0, #2
  2c794a:	58c0      	ldr	r0, [r0, r3]
  2c794c:	4290      	cmp	r0, r2
  2c794e:	dbf3      	blt.n	2c7938 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0xc>
  2c7950:	e7f7      	b.n	2c7942 <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos+0x16>
