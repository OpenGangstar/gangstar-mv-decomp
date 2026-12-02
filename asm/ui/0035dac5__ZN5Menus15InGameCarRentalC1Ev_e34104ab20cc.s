/* _ZN5Menus15InGameCarRentalC1Ev
 * Menus::InGameCarRental::InGameCarRental()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47821
 * Address: 0x0035dac5  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47821
 * Status: analysis listing
 */

0035dac4 <_ZN5Menus15InGameCarRentalC1Ev>:
  35dac4:	b570      	push	{r4, r5, r6, lr}
  35dac6:	4d13      	ldr	r5, [pc, #76]	(35db14 <_ZN5Menus15InGameCarRentalC1Ev+0x50>)
  35dac8:	4913      	ldr	r1, [pc, #76]	(35db18 <_ZN5Menus15InGameCarRentalC1Ev+0x54>)
  35daca:	1c04      	adds	r4, r0, #0
  35dacc:	447d      	add	r5, pc
  35dace:	1869      	adds	r1, r5, r1
  35dad0:	f7ff ffd0 	bl	35da74 <_ZN5Menus16ServiceCarRentalC2EPKc>
  35dad4:	4b11      	ldr	r3, [pc, #68]	(35db1c <_ZN5Menus15InGameCarRentalC1Ev+0x58>)
  35dad6:	6e20      	ldr	r0, [r4, #96]
  35dad8:	58eb      	ldr	r3, [r5, r3]
  35dada:	3308      	adds	r3, #8
  35dadc:	6023      	str	r3, [r4, #0]
  35dade:	2800      	cmp	r0, #0
  35dae0:	dd0d      	ble.n	35dafe <_ZN5Menus15InGameCarRentalC1Ev+0x3a>
  35dae2:	6de3      	ldr	r3, [r4, #92]
  35dae4:	2100      	movs	r1, #0
  35dae6:	681a      	ldr	r2, [r3, #0]
  35dae8:	2a13      	cmp	r2, #19
  35daea:	d00d      	beq.n	35db08 <_ZN5Menus15InGameCarRentalC1Ev+0x44>
  35daec:	3304      	adds	r3, #4
  35daee:	2100      	movs	r1, #0
  35daf0:	e002      	b.n	35daf8 <_ZN5Menus15InGameCarRentalC1Ev+0x34>
  35daf2:	cb04      	ldmia	r3!, {r2}
  35daf4:	2a13      	cmp	r2, #19
  35daf6:	d007      	beq.n	35db08 <_ZN5Menus15InGameCarRentalC1Ev+0x44>
  35daf8:	3101      	adds	r1, #1
  35dafa:	4281      	cmp	r1, r0
  35dafc:	dbf9      	blt.n	35daf2 <_ZN5Menus15InGameCarRentalC1Ev+0x2e>
  35dafe:	23fd      	movs	r3, #253
  35db00:	059b      	lsls	r3, r3, #22
  35db02:	1c20      	adds	r0, r4, #0
  35db04:	6723      	str	r3, [r4, #112]
  35db06:	bd70      	pop	{r4, r5, r6, pc}
  35db08:	1c20      	adds	r0, r4, #0
  35db0a:	305c      	adds	r0, #92
  35db0c:	f7fb f9a2 	bl	358e54 <_ZN7gameswf5arrayIiE6removeEi>
  35db10:	e7f5      	b.n	35dafe <_ZN5Menus15InGameCarRentalC1Ev+0x3a>
  35db12:	46c0      	nop			(mov r8, r8)
  35db14:	003160b8 	.word	0x003160b8
  35db18:	fff44bec 	.word	0xfff44bec
  35db1c:	000010b8 	.word	0x000010b8
