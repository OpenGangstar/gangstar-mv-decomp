/* _ZNK13WeaponManager16getCurrentWeaponER11WeaponInfos
 * WeaponManager::getCurrentWeapon(WeaponInfos&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56050
 * Address: 0x002c7969  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56050
 * Status: analysis listing
 */

002c7968 <_ZNK13WeaponManager16getCurrentWeaponER11WeaponInfos>:
  2c7968:	6ecb      	ldr	r3, [r1, #108]
  2c796a:	009b      	lsls	r3, r3, #2
  2c796c:	5858      	ldr	r0, [r3, r1]
  2c796e:	4770      	bx	lr
