/* _ZN13WeaponManager7getAmmoEiR11WeaponInfos
 * WeaponManager::getAmmo(int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72320
 * Address: 0x002c7915  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72320
 * Status: analysis listing
 */

002c7914 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>:
  2c7914:	3110      	adds	r1, #16
  2c7916:	0089      	lsls	r1, r1, #2
  2c7918:	5888      	ldr	r0, [r1, r2]
  2c791a:	2800      	cmp	r0, #0
  2c791c:	dd00      	ble.n	2c7920 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos+0xc>
  2c791e:	4770      	bx	lr
  2c7920:	2371      	movs	r3, #113
  2c7922:	5cd3      	ldrb	r3, [r2, r3]
  2c7924:	2b00      	cmp	r3, #0
  2c7926:	d0fa      	beq.n	2c791e <_ZN13WeaponManager7getAmmoEiR11WeaponInfos+0xa>
  2c7928:	2001      	movs	r0, #1
  2c792a:	e7f8      	b.n	2c791e <_ZN13WeaponManager7getAmmoEiR11WeaponInfos+0xa>
