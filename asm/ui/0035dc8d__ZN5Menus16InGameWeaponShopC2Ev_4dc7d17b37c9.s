/* _ZN5Menus16InGameWeaponShopC2Ev
 * Menus::InGameWeaponShop::InGameWeaponShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62747
 * Address: 0x0035dc8d  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62747
 * Status: analysis listing
 */

0035dc8c <_ZN5Menus16InGameWeaponShopC2Ev>:
  35dc8c:	b570      	push	{r4, r5, r6, lr}
  35dc8e:	4d14      	ldr	r5, [pc, #80]	(35dce0 <_ZN5Menus16InGameWeaponShopC2Ev+0x54>)
  35dc90:	4914      	ldr	r1, [pc, #80]	(35dce4 <_ZN5Menus16InGameWeaponShopC2Ev+0x58>)
  35dc92:	1c04      	adds	r4, r0, #0
  35dc94:	447d      	add	r5, pc
  35dc96:	1869      	adds	r1, r5, r1
  35dc98:	f7ff ff9c 	bl	35dbd4 <_ZN5Menus17ServiceWeaponShopC2EPKc>
  35dc9c:	4b12      	ldr	r3, [pc, #72]	(35dce8 <_ZN5Menus16InGameWeaponShopC2Ev+0x5c>)
  35dc9e:	6e20      	ldr	r0, [r4, #96]
  35dca0:	58eb      	ldr	r3, [r5, r3]
  35dca2:	3308      	adds	r3, #8
  35dca4:	6023      	str	r3, [r4, #0]
  35dca6:	2800      	cmp	r0, #0
  35dca8:	dd0d      	ble.n	35dcc6 <_ZN5Menus16InGameWeaponShopC2Ev+0x3a>
  35dcaa:	6de3      	ldr	r3, [r4, #92]
  35dcac:	2100      	movs	r1, #0
  35dcae:	681a      	ldr	r2, [r3, #0]
  35dcb0:	2a13      	cmp	r2, #19
  35dcb2:	d010      	beq.n	35dcd6 <_ZN5Menus16InGameWeaponShopC2Ev+0x4a>
  35dcb4:	3304      	adds	r3, #4
  35dcb6:	2100      	movs	r1, #0
  35dcb8:	e002      	b.n	35dcc0 <_ZN5Menus16InGameWeaponShopC2Ev+0x34>
  35dcba:	cb04      	ldmia	r3!, {r2}
  35dcbc:	2a13      	cmp	r2, #19
  35dcbe:	d00a      	beq.n	35dcd6 <_ZN5Menus16InGameWeaponShopC2Ev+0x4a>
  35dcc0:	3101      	adds	r1, #1
  35dcc2:	4281      	cmp	r1, r0
  35dcc4:	dbf9      	blt.n	35dcba <_ZN5Menus16InGameWeaponShopC2Ev+0x2e>
  35dcc6:	23fd      	movs	r3, #253
  35dcc8:	059b      	lsls	r3, r3, #22
  35dcca:	6723      	str	r3, [r4, #112]
  35dccc:	2201      	movs	r2, #1
  35dcce:	2374      	movs	r3, #116
  35dcd0:	1c20      	adds	r0, r4, #0
  35dcd2:	54e2      	strb	r2, [r4, r3]
  35dcd4:	bd70      	pop	{r4, r5, r6, pc}
  35dcd6:	1c20      	adds	r0, r4, #0
  35dcd8:	305c      	adds	r0, #92
  35dcda:	f7fb f8bb 	bl	358e54 <_ZN7gameswf5arrayIiE6removeEi>
  35dcde:	e7f2      	b.n	35dcc6 <_ZN5Menus16InGameWeaponShopC2Ev+0x3a>
  35dce0:	00315ef0 	.word	0x00315ef0
  35dce4:	fff45428 	.word	0xfff45428
  35dce8:	00001dc4 	.word	0x00001dc4
