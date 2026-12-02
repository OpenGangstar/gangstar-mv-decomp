/* _ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti
 * Menus::ServiceWeaponShop::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50470
 * Address: 0x0035a085  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50470
 * Status: analysis listing
 */

0035a084 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti>:
  35a084:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35a086:	4657      	mov	r7, sl
  35a088:	4646      	mov	r6, r8
  35a08a:	b4c0      	push	{r6, r7}
  35a08c:	1c07      	adds	r7, r0, #0
  35a08e:	1c0d      	adds	r5, r1, #0
  35a090:	1c16      	adds	r6, r2, #0
  35a092:	f7ff fe31 	bl	359cf8 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti>
  35a096:	4c2a      	ldr	r4, [pc, #168]	(35a140 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0xbc>)
  35a098:	2301      	movs	r3, #1
  35a09a:	447c      	add	r4, pc
  35a09c:	2800      	cmp	r0, #0
  35a09e:	d004      	beq.n	35a0aa <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x26>
  35a0a0:	1c18      	adds	r0, r3, #0
  35a0a2:	bc0c      	pop	{r2, r3}
  35a0a4:	4690      	mov	r8, r2
  35a0a6:	469a      	mov	sl, r3
  35a0a8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35a0aa:	f7fb ff17 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a0ae:	23f6      	movs	r3, #246
  35a0b0:	005b      	lsls	r3, r3, #1
  35a0b2:	58c3      	ldr	r3, [r0, r3]
  35a0b4:	4680      	mov	r8, r0
  35a0b6:	2b12      	cmp	r3, #18
  35a0b8:	dc0a      	bgt.n	35a0d0 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x4c>
  35a0ba:	2b03      	cmp	r3, #3
  35a0bc:	dc3c      	bgt.n	35a138 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0xb4>
  35a0be:	2200      	movs	r2, #0
  35a0c0:	4692      	mov	sl, r2
  35a0c2:	2300      	movs	r3, #0
  35a0c4:	4555      	cmp	r5, sl
  35a0c6:	d02f      	beq.n	35a128 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0xa4>
  35a0c8:	429d      	cmp	r5, r3
  35a0ca:	d00c      	beq.n	35a0e6 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x62>
  35a0cc:	2300      	movs	r3, #0
  35a0ce:	e7e7      	b.n	35a0a0 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x1c>
  35a0d0:	23f4      	movs	r3, #244
  35a0d2:	005b      	lsls	r3, r3, #1
  35a0d4:	58c3      	ldr	r3, [r0, r3]
  35a0d6:	6c9b      	ldr	r3, [r3, #72]
  35a0d8:	469a      	mov	sl, r3
  35a0da:	23f4      	movs	r3, #244
  35a0dc:	005b      	lsls	r3, r3, #1
  35a0de:	4642      	mov	r2, r8
  35a0e0:	58d3      	ldr	r3, [r2, r3]
  35a0e2:	68db      	ldr	r3, [r3, #12]
  35a0e4:	e7ee      	b.n	35a0c4 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x40>
  35a0e6:	2e01      	cmp	r6, #1
  35a0e8:	d1f0      	bne.n	35a0cc <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x48>
  35a0ea:	4b16      	ldr	r3, [pc, #88]	(35a144 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0xc0>)
  35a0ec:	58e3      	ldr	r3, [r4, r3]
  35a0ee:	781b      	ldrb	r3, [r3, #0]
  35a0f0:	2b00      	cmp	r3, #0
  35a0f2:	d1eb      	bne.n	35a0cc <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x48>
  35a0f4:	1c28      	adds	r0, r5, #0
  35a0f6:	f004 f827 	bl	35e148 <_ZNK7Widgets4Shop15GetSelectedItemEv>
  35a0fa:	1c05      	adds	r5, r0, #0
  35a0fc:	4650      	mov	r0, sl
  35a0fe:	f004 f81d 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  35a102:	4b11      	ldr	r3, [pc, #68]	(35a148 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0xc4>)
  35a104:	0080      	lsls	r0, r0, #2
  35a106:	1945      	adds	r5, r0, r5
  35a108:	18e4      	adds	r4, r4, r3
  35a10a:	1c21      	adds	r1, r4, #0
  35a10c:	67bd      	str	r5, [r7, #120]
  35a10e:	4640      	mov	r0, r8
  35a110:	f7fb f908 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35a114:	490d      	ldr	r1, [pc, #52]	(35a14c <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0xc8>)
  35a116:	f7fe fef1 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  35a11a:	4640      	mov	r0, r8
  35a11c:	1c21      	adds	r1, r4, #0
  35a11e:	2200      	movs	r2, #0
  35a120:	f7fb f9a0 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  35a124:	2301      	movs	r3, #1
  35a126:	e7bb      	b.n	35a0a0 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x1c>
  35a128:	3e01      	subs	r6, #1
  35a12a:	2e01      	cmp	r6, #1
  35a12c:	d8ce      	bhi.n	35a0cc <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x48>
  35a12e:	1c38      	adds	r0, r7, #0
  35a130:	f7ff f880 	bl	359234 <_ZN5Menus17ServiceWeaponShop7RefreshEv>
  35a134:	2301      	movs	r3, #1
  35a136:	e7b3      	b.n	35a0a0 <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x1c>
  35a138:	2300      	movs	r3, #0
  35a13a:	469a      	mov	sl, r3
  35a13c:	e7cd      	b.n	35a0da <_ZN5Menus17ServiceWeaponShop6NotifyEPK10MenuWidgeti+0x56>
  35a13e:	46c0      	nop			(mov r8, r8)
  35a140:	00319aea 	.word	0x00319aea
  35a144:	000020a0 	.word	0x000020a0
  35a148:	fff453bc 	.word	0xfff453bc
  35a14c:	00001028 	.word	0x00001028
