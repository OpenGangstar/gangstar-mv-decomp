/* _ZN13WeaponManager14hasUnlockedGunER11WeaponInfos
 * WeaponManager::hasUnlockedGun(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62980
 * Address: 0x002c7b25  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62980
 * Status: analysis listing
 */

002c7b24 <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos>:
  2c7b24:	b570      	push	{r4, r5, r6, lr}
  2c7b26:	1c0c      	adds	r4, r1, #0
  2c7b28:	2501      	movs	r5, #1
  2c7b2a:	6860      	ldr	r0, [r4, #4]
  2c7b2c:	f7fd fd30 	bl	2c5590 <_ZNK6Weapon5isGunEv>
  2c7b30:	2800      	cmp	r0, #0
  2c7b32:	d105      	bne.n	2c7b40 <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos+0x1c>
  2c7b34:	3501      	adds	r5, #1
  2c7b36:	3404      	adds	r4, #4
  2c7b38:	2d10      	cmp	r5, #16
  2c7b3a:	d1f6      	bne.n	2c7b2a <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos+0x6>
  2c7b3c:	2000      	movs	r0, #0
  2c7b3e:	bd70      	pop	{r4, r5, r6, pc}
  2c7b40:	6860      	ldr	r0, [r4, #4]
  2c7b42:	f7fd fd07 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7b46:	2800      	cmp	r0, #0
  2c7b48:	d1f4      	bne.n	2c7b34 <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos+0x10>
  2c7b4a:	2001      	movs	r0, #1
  2c7b4c:	e7f7      	b.n	2c7b3e <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos+0x1a>
