/* _ZN5Menus15InGameCarRentalC2Ev
 * Menus::InGameCarRental::InGameCarRental()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72225
 * Address: 0x0035db21  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72225
 * Status: analysis listing
 */

0035db20 <_ZN5Menus15InGameCarRentalC2Ev>:
  35db20:	b570      	push	{r4, r5, r6, lr}
  35db22:	4d13      	ldr	r5, [pc, #76]	(35db70 <_ZN5Menus15InGameCarRentalC2Ev+0x50>)
  35db24:	4913      	ldr	r1, [pc, #76]	(35db74 <_ZN5Menus15InGameCarRentalC2Ev+0x54>)
  35db26:	1c04      	adds	r4, r0, #0
  35db28:	447d      	add	r5, pc
  35db2a:	1869      	adds	r1, r5, r1
  35db2c:	f7ff ffa2 	bl	35da74 <_ZN5Menus16ServiceCarRentalC2EPKc>
  35db30:	4b11      	ldr	r3, [pc, #68]	(35db78 <_ZN5Menus15InGameCarRentalC2Ev+0x58>)
  35db32:	6e20      	ldr	r0, [r4, #96]
  35db34:	58eb      	ldr	r3, [r5, r3]
  35db36:	3308      	adds	r3, #8
  35db38:	6023      	str	r3, [r4, #0]
  35db3a:	2800      	cmp	r0, #0
  35db3c:	dd0d      	ble.n	35db5a <_ZN5Menus15InGameCarRentalC2Ev+0x3a>
  35db3e:	6de3      	ldr	r3, [r4, #92]
  35db40:	2100      	movs	r1, #0
  35db42:	681a      	ldr	r2, [r3, #0]
  35db44:	2a13      	cmp	r2, #19
  35db46:	d00d      	beq.n	35db64 <_ZN5Menus15InGameCarRentalC2Ev+0x44>
  35db48:	3304      	adds	r3, #4
  35db4a:	2100      	movs	r1, #0
  35db4c:	e002      	b.n	35db54 <_ZN5Menus15InGameCarRentalC2Ev+0x34>
  35db4e:	cb04      	ldmia	r3!, {r2}
  35db50:	2a13      	cmp	r2, #19
  35db52:	d007      	beq.n	35db64 <_ZN5Menus15InGameCarRentalC2Ev+0x44>
  35db54:	3101      	adds	r1, #1
  35db56:	4281      	cmp	r1, r0
  35db58:	dbf9      	blt.n	35db4e <_ZN5Menus15InGameCarRentalC2Ev+0x2e>
  35db5a:	23fd      	movs	r3, #253
  35db5c:	059b      	lsls	r3, r3, #22
  35db5e:	1c20      	adds	r0, r4, #0
  35db60:	6723      	str	r3, [r4, #112]
  35db62:	bd70      	pop	{r4, r5, r6, pc}
  35db64:	1c20      	adds	r0, r4, #0
  35db66:	305c      	adds	r0, #92
  35db68:	f7fb f974 	bl	358e54 <_ZN7gameswf5arrayIiE6removeEi>
  35db6c:	e7f5      	b.n	35db5a <_ZN5Menus15InGameCarRentalC2Ev+0x3a>
  35db6e:	46c0      	nop			(mov r8, r8)
  35db70:	0031605c 	.word	0x0031605c
  35db74:	fff44bec 	.word	0xfff44bec
  35db78:	000010b8 	.word	0x000010b8
