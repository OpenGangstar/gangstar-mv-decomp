/* _ZN5Menus16InGameWeaponShopC1Ev
 * Menus::InGameWeaponShop::InGameWeaponShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51131
 * Address: 0x0035dc2d  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51131
 * Status: analysis listing
 */

0035dc2c <_ZN5Menus16InGameWeaponShopC1Ev>:
  35dc2c:	b570      	push	{r4, r5, r6, lr}
  35dc2e:	4d14      	ldr	r5, [pc, #80]	(35dc80 <_ZN5Menus16InGameWeaponShopC1Ev+0x54>)
  35dc30:	4914      	ldr	r1, [pc, #80]	(35dc84 <_ZN5Menus16InGameWeaponShopC1Ev+0x58>)
  35dc32:	1c04      	adds	r4, r0, #0
  35dc34:	447d      	add	r5, pc
  35dc36:	1869      	adds	r1, r5, r1
  35dc38:	f7ff ffcc 	bl	35dbd4 <_ZN5Menus17ServiceWeaponShopC2EPKc>
  35dc3c:	4b12      	ldr	r3, [pc, #72]	(35dc88 <_ZN5Menus16InGameWeaponShopC1Ev+0x5c>)
  35dc3e:	6e20      	ldr	r0, [r4, #96]
  35dc40:	58eb      	ldr	r3, [r5, r3]
  35dc42:	3308      	adds	r3, #8
  35dc44:	6023      	str	r3, [r4, #0]
  35dc46:	2800      	cmp	r0, #0
  35dc48:	dd0d      	ble.n	35dc66 <_ZN5Menus16InGameWeaponShopC1Ev+0x3a>
  35dc4a:	6de3      	ldr	r3, [r4, #92]
  35dc4c:	2100      	movs	r1, #0
  35dc4e:	681a      	ldr	r2, [r3, #0]
  35dc50:	2a13      	cmp	r2, #19
  35dc52:	d010      	beq.n	35dc76 <_ZN5Menus16InGameWeaponShopC1Ev+0x4a>
  35dc54:	3304      	adds	r3, #4
  35dc56:	2100      	movs	r1, #0
  35dc58:	e002      	b.n	35dc60 <_ZN5Menus16InGameWeaponShopC1Ev+0x34>
  35dc5a:	cb04      	ldmia	r3!, {r2}
  35dc5c:	2a13      	cmp	r2, #19
  35dc5e:	d00a      	beq.n	35dc76 <_ZN5Menus16InGameWeaponShopC1Ev+0x4a>
  35dc60:	3101      	adds	r1, #1
  35dc62:	4281      	cmp	r1, r0
  35dc64:	dbf9      	blt.n	35dc5a <_ZN5Menus16InGameWeaponShopC1Ev+0x2e>
  35dc66:	23fd      	movs	r3, #253
  35dc68:	059b      	lsls	r3, r3, #22
  35dc6a:	6723      	str	r3, [r4, #112]
  35dc6c:	2201      	movs	r2, #1
  35dc6e:	2374      	movs	r3, #116
  35dc70:	1c20      	adds	r0, r4, #0
  35dc72:	54e2      	strb	r2, [r4, r3]
  35dc74:	bd70      	pop	{r4, r5, r6, pc}
  35dc76:	1c20      	adds	r0, r4, #0
  35dc78:	305c      	adds	r0, #92
  35dc7a:	f7fb f8eb 	bl	358e54 <_ZN7gameswf5arrayIiE6removeEi>
  35dc7e:	e7f2      	b.n	35dc66 <_ZN5Menus16InGameWeaponShopC1Ev+0x3a>
  35dc80:	00315f50 	.word	0x00315f50
  35dc84:	fff45428 	.word	0xfff45428
  35dc88:	00001dc4 	.word	0x00001dc4
