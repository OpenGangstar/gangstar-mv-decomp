/* _ZN13WeaponManager13isMeleeWeaponEi
 * WeaponManager::isMeleeWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56248
 * Address: 0x002c78c5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56248
 * Status: analysis listing
 */

002c78c4 <_ZN13WeaponManager13isMeleeWeaponEi>:
  2c78c4:	4b06      	ldr	r3, [pc, #24]	(2c78e0 <_ZN13WeaponManager13isMeleeWeaponEi+0x1c>)
  2c78c6:	1e41      	subs	r1, r0, #1
  2c78c8:	2200      	movs	r2, #0
  2c78ca:	447b      	add	r3, pc
  2c78cc:	2901      	cmp	r1, #1
  2c78ce:	d804      	bhi.n	2c78da <_ZN13WeaponManager13isMeleeWeaponEi+0x16>
  2c78d0:	4a04      	ldr	r2, [pc, #16]	(2c78e4 <_ZN13WeaponManager13isMeleeWeaponEi+0x20>)
  2c78d2:	189b      	adds	r3, r3, r2
  2c78d4:	1818      	adds	r0, r3, r0
  2c78d6:	3801      	subs	r0, #1
  2c78d8:	7802      	ldrb	r2, [r0, #0]
  2c78da:	1c10      	adds	r0, r2, #0
  2c78dc:	4770      	bx	lr
  2c78de:	46c0      	nop			(mov r8, r8)
  2c78e0:	003ac2ba 	.word	0x003ac2ba
  2c78e4:	fff46aac 	.word	0xfff46aac
