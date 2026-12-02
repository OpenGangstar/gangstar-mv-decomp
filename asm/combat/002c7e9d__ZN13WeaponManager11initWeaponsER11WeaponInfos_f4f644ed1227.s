/* _ZN13WeaponManager11initWeaponsER11WeaponInfos
 * WeaponManager::initWeapons(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57685
 * Address: 0x002c7e9d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57685
 * Status: analysis listing
 */

002c7e9c <_ZN13WeaponManager11initWeaponsER11WeaponInfos>:
  2c7e9c:	b570      	push	{r4, r5, r6, lr}
  2c7e9e:	1c0e      	adds	r6, r1, #0
  2c7ea0:	1c0d      	adds	r5, r1, #0
  2c7ea2:	2400      	movs	r4, #0
  2c7ea4:	1c20      	adds	r0, r4, #0
  2c7ea6:	f7ff fee1 	bl	2c7c6c <_ZN13WeaponManager12createWeaponEi>
  2c7eaa:	3401      	adds	r4, #1
  2c7eac:	c501      	stmia	r5!, {r0}
  2c7eae:	2c10      	cmp	r4, #16
  2c7eb0:	d1f8      	bne.n	2c7ea4 <_ZN13WeaponManager11initWeaponsER11WeaponInfos+0x8>
  2c7eb2:	6870      	ldr	r0, [r6, #4]
  2c7eb4:	f7fd fc74 	bl	2c57a0 <_ZN6Weapon6unlockEv>
  2c7eb8:	2300      	movs	r3, #0
  2c7eba:	2100      	movs	r1, #0
  2c7ebc:	18f2      	adds	r2, r6, r3
  2c7ebe:	3304      	adds	r3, #4
  2c7ec0:	6411      	str	r1, [r2, #64]
  2c7ec2:	2b2c      	cmp	r3, #44
  2c7ec4:	d1fa      	bne.n	2c7ebc <_ZN13WeaponManager11initWeaponsER11WeaponInfos+0x20>
  2c7ec6:	2301      	movs	r3, #1
  2c7ec8:	66f3      	str	r3, [r6, #108]
  2c7eca:	2370      	movs	r3, #112
  2c7ecc:	54f1      	strb	r1, [r6, r3]
  2c7ece:	bd70      	pop	{r4, r5, r6, pc}
