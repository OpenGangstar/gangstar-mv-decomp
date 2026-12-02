/* _ZN5Menus17ServiceWeaponShopC2EPKc
 * Menus::ServiceWeaponShop::ServiceWeaponShop(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70433
 * Address: 0x0035dbd5  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70433
 * Status: analysis listing
 */

0035dbd4 <_ZN5Menus17ServiceWeaponShopC2EPKc>:
  35dbd4:	b570      	push	{r4, r5, r6, lr}
  35dbd6:	b086      	sub	sp, #24
  35dbd8:	4d11      	ldr	r5, [pc, #68]	(35dc20 <_ZN5Menus17ServiceWeaponShopC2EPKc+0x4c>)
  35dbda:	1c04      	adds	r4, r0, #0
  35dbdc:	f7ff fec6 	bl	35d96c <_ZN5Menus8ServicesC2EPKc>
  35dbe0:	4b10      	ldr	r3, [pc, #64]	(35dc24 <_ZN5Menus17ServiceWeaponShopC2EPKc+0x50>)
  35dbe2:	447d      	add	r5, pc
  35dbe4:	2200      	movs	r2, #0
  35dbe6:	58eb      	ldr	r3, [r5, r3]
  35dbe8:	a901      	add	r1, sp, #4
  35dbea:	3308      	adds	r3, #8
  35dbec:	6023      	str	r3, [r4, #0]
  35dbee:	23fe      	movs	r3, #254
  35dbf0:	059b      	lsls	r3, r3, #22
  35dbf2:	6723      	str	r3, [r4, #112]
  35dbf4:	2374      	movs	r3, #116
  35dbf6:	54e2      	strb	r2, [r4, r3]
  35dbf8:	2301      	movs	r3, #1
  35dbfa:	425b      	negs	r3, r3
  35dbfc:	67a3      	str	r3, [r4, #120]
  35dbfe:	4b0a      	ldr	r3, [pc, #40]	(35dc28 <_ZN5Menus17ServiceWeaponShopC2EPKc+0x54>)
  35dc00:	18ed      	adds	r5, r5, r3
  35dc02:	3570      	adds	r5, #112
  35dc04:	1c0b      	adds	r3, r1, #0
  35dc06:	cd45      	ldmia	r5!, {r0, r2, r6}
  35dc08:	c345      	stmia	r3!, {r0, r2, r6}
  35dc0a:	cd05      	ldmia	r5!, {r0, r2}
  35dc0c:	c305      	stmia	r3!, {r0, r2}
  35dc0e:	1c20      	adds	r0, r4, #0
  35dc10:	305c      	adds	r0, #92
  35dc12:	2205      	movs	r2, #5
  35dc14:	f7ff f87a 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35dc18:	b006      	add	sp, #24
  35dc1a:	1c20      	adds	r0, r4, #0
  35dc1c:	bd70      	pop	{r4, r5, r6, pc}
  35dc1e:	46c0      	nop			(mov r8, r8)
  35dc20:	00315fa2 	.word	0x00315fa2
  35dc24:	00001c14 	.word	0x00001c14
  35dc28:	fff4fcf4 	.word	0xfff4fcf4
