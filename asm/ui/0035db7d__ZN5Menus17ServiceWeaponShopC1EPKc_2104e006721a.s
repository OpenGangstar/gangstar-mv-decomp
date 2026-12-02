/* _ZN5Menus17ServiceWeaponShopC1EPKc
 * Menus::ServiceWeaponShop::ServiceWeaponShop(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68817
 * Address: 0x0035db7d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68817
 * Status: analysis listing
 */

0035db7c <_ZN5Menus17ServiceWeaponShopC1EPKc>:
  35db7c:	b570      	push	{r4, r5, r6, lr}
  35db7e:	b086      	sub	sp, #24
  35db80:	4d11      	ldr	r5, [pc, #68]	(35dbc8 <_ZN5Menus17ServiceWeaponShopC1EPKc+0x4c>)
  35db82:	1c04      	adds	r4, r0, #0
  35db84:	f7ff fef2 	bl	35d96c <_ZN5Menus8ServicesC2EPKc>
  35db88:	4b10      	ldr	r3, [pc, #64]	(35dbcc <_ZN5Menus17ServiceWeaponShopC1EPKc+0x50>)
  35db8a:	447d      	add	r5, pc
  35db8c:	2200      	movs	r2, #0
  35db8e:	58eb      	ldr	r3, [r5, r3]
  35db90:	a901      	add	r1, sp, #4
  35db92:	3308      	adds	r3, #8
  35db94:	6023      	str	r3, [r4, #0]
  35db96:	23fe      	movs	r3, #254
  35db98:	059b      	lsls	r3, r3, #22
  35db9a:	6723      	str	r3, [r4, #112]
  35db9c:	2374      	movs	r3, #116
  35db9e:	54e2      	strb	r2, [r4, r3]
  35dba0:	2301      	movs	r3, #1
  35dba2:	425b      	negs	r3, r3
  35dba4:	67a3      	str	r3, [r4, #120]
  35dba6:	4b0a      	ldr	r3, [pc, #40]	(35dbd0 <_ZN5Menus17ServiceWeaponShopC1EPKc+0x54>)
  35dba8:	18ed      	adds	r5, r5, r3
  35dbaa:	3570      	adds	r5, #112
  35dbac:	1c0b      	adds	r3, r1, #0
  35dbae:	cd45      	ldmia	r5!, {r0, r2, r6}
  35dbb0:	c345      	stmia	r3!, {r0, r2, r6}
  35dbb2:	cd05      	ldmia	r5!, {r0, r2}
  35dbb4:	c305      	stmia	r3!, {r0, r2}
  35dbb6:	1c20      	adds	r0, r4, #0
  35dbb8:	305c      	adds	r0, #92
  35dbba:	2205      	movs	r2, #5
  35dbbc:	f7ff f8a6 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35dbc0:	b006      	add	sp, #24
  35dbc2:	1c20      	adds	r0, r4, #0
  35dbc4:	bd70      	pop	{r4, r5, r6, pc}
  35dbc6:	46c0      	nop			(mov r8, r8)
  35dbc8:	00315ffa 	.word	0x00315ffa
  35dbcc:	00001c14 	.word	0x00001c14
  35dbd0:	fff4fcf4 	.word	0xfff4fcf4
