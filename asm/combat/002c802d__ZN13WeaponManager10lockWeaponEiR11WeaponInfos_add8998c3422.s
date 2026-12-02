/* _ZN13WeaponManager10lockWeaponEiR11WeaponInfos
 * WeaponManager::lockWeapon(int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49188
 * Address: 0x002c802d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49188
 * Status: analysis listing
 */

002c802c <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>:
  2c802c:	b570      	push	{r4, r5, r6, lr}
  2c802e:	0089      	lsls	r1, r1, #2
  2c8030:	5888      	ldr	r0, [r1, r2]
  2c8032:	1c16      	adds	r6, r2, #0
  2c8034:	f7fd fbca 	bl	2c57cc <_ZN6Weapon4lockEv>
  2c8038:	2200      	movs	r2, #0
  2c803a:	2370      	movs	r3, #112
  2c803c:	54f2      	strb	r2, [r6, r3]
  2c803e:	1c34      	adds	r4, r6, #0
  2c8040:	2501      	movs	r5, #1
  2c8042:	6860      	ldr	r0, [r4, #4]
  2c8044:	f7fd fa6e 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c8048:	2801      	cmp	r0, #1
  2c804a:	d008      	beq.n	2c805e <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos+0x32>
  2c804c:	6860      	ldr	r0, [r4, #4]
  2c804e:	f7fd fa81 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c8052:	2800      	cmp	r0, #0
  2c8054:	d103      	bne.n	2c805e <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos+0x32>
  2c8056:	2201      	movs	r2, #1
  2c8058:	2370      	movs	r3, #112
  2c805a:	54f2      	strb	r2, [r6, r3]
  2c805c:	bd70      	pop	{r4, r5, r6, pc}
  2c805e:	3501      	adds	r5, #1
  2c8060:	3404      	adds	r4, #4
  2c8062:	2d10      	cmp	r5, #16
  2c8064:	d1ed      	bne.n	2c8042 <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos+0x16>
  2c8066:	e7f9      	b.n	2c805c <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos+0x30>
