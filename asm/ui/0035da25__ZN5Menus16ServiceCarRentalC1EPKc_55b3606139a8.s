/* _ZN5Menus16ServiceCarRentalC1EPKc
 * Menus::ServiceCarRental::ServiceCarRental(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52250
 * Address: 0x0035da25  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52250
 * Status: analysis listing
 */

0035da24 <_ZN5Menus16ServiceCarRentalC1EPKc>:
  35da24:	b570      	push	{r4, r5, r6, lr}
  35da26:	b084      	sub	sp, #16
  35da28:	4d0f      	ldr	r5, [pc, #60]	(35da68 <_ZN5Menus16ServiceCarRentalC1EPKc+0x44>)
  35da2a:	1c04      	adds	r4, r0, #0
  35da2c:	f7ff ff9e 	bl	35d96c <_ZN5Menus8ServicesC2EPKc>
  35da30:	4b0e      	ldr	r3, [pc, #56]	(35da6c <_ZN5Menus16ServiceCarRentalC1EPKc+0x48>)
  35da32:	447d      	add	r5, pc
  35da34:	4669      	mov	r1, sp
  35da36:	58eb      	ldr	r3, [r5, r3]
  35da38:	3308      	adds	r3, #8
  35da3a:	6023      	str	r3, [r4, #0]
  35da3c:	23fe      	movs	r3, #254
  35da3e:	059b      	lsls	r3, r3, #22
  35da40:	6723      	str	r3, [r4, #112]
  35da42:	2301      	movs	r3, #1
  35da44:	425b      	negs	r3, r3
  35da46:	6763      	str	r3, [r4, #116]
  35da48:	4b09      	ldr	r3, [pc, #36]	(35da70 <_ZN5Menus16ServiceCarRentalC1EPKc+0x4c>)
  35da4a:	18ed      	adds	r5, r5, r3
  35da4c:	3560      	adds	r5, #96
  35da4e:	466b      	mov	r3, sp
  35da50:	cd45      	ldmia	r5!, {r0, r2, r6}
  35da52:	c345      	stmia	r3!, {r0, r2, r6}
  35da54:	682a      	ldr	r2, [r5, #0]
  35da56:	1c20      	adds	r0, r4, #0
  35da58:	305c      	adds	r0, #92
  35da5a:	601a      	str	r2, [r3, #0]
  35da5c:	2204      	movs	r2, #4
  35da5e:	f7ff f955 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35da62:	b004      	add	sp, #16
  35da64:	1c20      	adds	r0, r4, #0
  35da66:	bd70      	pop	{r4, r5, r6, pc}
  35da68:	00316152 	.word	0x00316152
  35da6c:	00000958 	.word	0x00000958
  35da70:	fff4fcf4 	.word	0xfff4fcf4
