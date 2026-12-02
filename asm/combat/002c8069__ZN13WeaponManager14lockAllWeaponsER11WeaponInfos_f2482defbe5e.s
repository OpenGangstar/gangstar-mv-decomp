/* _ZN13WeaponManager14lockAllWeaponsER11WeaponInfos
 * WeaponManager::lockAllWeapons(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49364
 * Address: 0x002c8069  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49364
 * Status: analysis listing
 */

002c8068 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>:
  2c8068:	b570      	push	{r4, r5, r6, lr}
  2c806a:	1c0e      	adds	r6, r1, #0
  2c806c:	1c0d      	adds	r5, r1, #0
  2c806e:	2402      	movs	r4, #2
  2c8070:	e001      	b.n	2c8076 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0xe>
  2c8072:	3401      	adds	r4, #1
  2c8074:	3504      	adds	r5, #4
  2c8076:	2c02      	cmp	r4, #2
  2c8078:	d0fb      	beq.n	2c8072 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0xa>
  2c807a:	6868      	ldr	r0, [r5, #4]
  2c807c:	2800      	cmp	r0, #0
  2c807e:	d001      	beq.n	2c8084 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0x1c>
  2c8080:	f7fd fba4 	bl	2c57cc <_ZN6Weapon4lockEv>
  2c8084:	2c0f      	cmp	r4, #15
  2c8086:	ddf4      	ble.n	2c8072 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0xa>
  2c8088:	2300      	movs	r3, #0
  2c808a:	2100      	movs	r1, #0
  2c808c:	18f2      	adds	r2, r6, r3
  2c808e:	3304      	adds	r3, #4
  2c8090:	6411      	str	r1, [r2, #64]
  2c8092:	2b2c      	cmp	r3, #44
  2c8094:	d1fa      	bne.n	2c808c <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0x24>
  2c8096:	2370      	movs	r3, #112
  2c8098:	54f1      	strb	r1, [r6, r3]
  2c809a:	bd70      	pop	{r4, r5, r6, pc}
