/* _ZN13WeaponManager12isBetterThanEii
 * WeaponManager::isBetterThan(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60933
 * Address: 0x002c7979  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60933
 * Status: analysis listing
 */

002c7978 <_ZN13WeaponManager12isBetterThanEii>:
  2c7978:	1c10      	adds	r0, r2, #0
  2c797a:	380f      	subs	r0, #15
  2c797c:	4243      	negs	r3, r0
  2c797e:	4158      	adcs	r0, r3
  2c7980:	2301      	movs	r3, #1
  2c7982:	4291      	cmp	r1, r2
  2c7984:	dc00      	bgt.n	2c7988 <_ZN13WeaponManager12isBetterThanEii+0x10>
  2c7986:	2300      	movs	r3, #0
  2c7988:	4303      	orrs	r3, r0
  2c798a:	0618      	lsls	r0, r3, #24
  2c798c:	0e00      	lsrs	r0, r0, #24
  2c798e:	4770      	bx	lr
