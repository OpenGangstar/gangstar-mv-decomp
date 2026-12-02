/* _ZN13WeaponManager14getWeaponInfosEv
 * WeaponManager::getWeaponInfos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49659
 * Address: 0x002c7ed1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49659
 * Status: analysis listing
 */

002c7ed0 <_ZN13WeaponManager14getWeaponInfosEv>:
  2c7ed0:	b570      	push	{r4, r5, r6, lr}
  2c7ed2:	4b0a      	ldr	r3, [pc, #40]	(2c7efc <_ZN13WeaponManager14getWeaponInfosEv+0x2c>)
  2c7ed4:	490a      	ldr	r1, [pc, #40]	(2c7f00 <_ZN13WeaponManager14getWeaponInfosEv+0x30>)
  2c7ed6:	1c05      	adds	r5, r0, #0
  2c7ed8:	447b      	add	r3, pc
  2c7eda:	1859      	adds	r1, r3, r1
  2c7edc:	4a09      	ldr	r2, [pc, #36]	(2c7f04 <_ZN13WeaponManager14getWeaponInfosEv+0x34>)
  2c7ede:	2074      	movs	r0, #116
  2c7ee0:	2301      	movs	r3, #1
  2c7ee2:	f7b9 fb1d 	bl	281520 <_Z11CustomAllocjPKcii>
  2c7ee6:	2272      	movs	r2, #114
  2c7ee8:	1c04      	adds	r4, r0, #0
  2c7eea:	2100      	movs	r1, #0
  2c7eec:	f7b6 ed34 	blx	27e958 <_stack+0x1fe958>
  2c7ef0:	1c28      	adds	r0, r5, #0
  2c7ef2:	1c21      	adds	r1, r4, #0
  2c7ef4:	f7ff ffd2 	bl	2c7e9c <_ZN13WeaponManager11initWeaponsER11WeaponInfos>
  2c7ef8:	1c20      	adds	r0, r4, #0
  2c7efa:	bd70      	pop	{r4, r5, r6, pc}
  2c7efc:	003abcac 	.word	0x003abcac
  2c7f00:	fff46bfc 	.word	0xfff46bfc
  2c7f04:	000001ed 	.word	0x000001ed
