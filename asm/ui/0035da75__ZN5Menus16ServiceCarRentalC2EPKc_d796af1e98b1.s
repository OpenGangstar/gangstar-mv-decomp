/* _ZN5Menus16ServiceCarRentalC2EPKc
 * Menus::ServiceCarRental::ServiceCarRental(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49091
 * Address: 0x0035da75  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49091
 * Status: analysis listing
 */

0035da74 <_ZN5Menus16ServiceCarRentalC2EPKc>:
  35da74:	b570      	push	{r4, r5, r6, lr}
  35da76:	b084      	sub	sp, #16
  35da78:	4d0f      	ldr	r5, [pc, #60]	(35dab8 <_ZN5Menus16ServiceCarRentalC2EPKc+0x44>)
  35da7a:	1c04      	adds	r4, r0, #0
  35da7c:	f7ff ff76 	bl	35d96c <_ZN5Menus8ServicesC2EPKc>
  35da80:	4b0e      	ldr	r3, [pc, #56]	(35dabc <_ZN5Menus16ServiceCarRentalC2EPKc+0x48>)
  35da82:	447d      	add	r5, pc
  35da84:	4669      	mov	r1, sp
  35da86:	58eb      	ldr	r3, [r5, r3]
  35da88:	3308      	adds	r3, #8
  35da8a:	6023      	str	r3, [r4, #0]
  35da8c:	23fe      	movs	r3, #254
  35da8e:	059b      	lsls	r3, r3, #22
  35da90:	6723      	str	r3, [r4, #112]
  35da92:	2301      	movs	r3, #1
  35da94:	425b      	negs	r3, r3
  35da96:	6763      	str	r3, [r4, #116]
  35da98:	4b09      	ldr	r3, [pc, #36]	(35dac0 <_ZN5Menus16ServiceCarRentalC2EPKc+0x4c>)
  35da9a:	18ed      	adds	r5, r5, r3
  35da9c:	3560      	adds	r5, #96
  35da9e:	466b      	mov	r3, sp
  35daa0:	cd45      	ldmia	r5!, {r0, r2, r6}
  35daa2:	c345      	stmia	r3!, {r0, r2, r6}
  35daa4:	682a      	ldr	r2, [r5, #0]
  35daa6:	1c20      	adds	r0, r4, #0
  35daa8:	305c      	adds	r0, #92
  35daaa:	601a      	str	r2, [r3, #0]
  35daac:	2204      	movs	r2, #4
  35daae:	f7ff f92d 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35dab2:	b004      	add	sp, #16
  35dab4:	1c20      	adds	r0, r4, #0
  35dab6:	bd70      	pop	{r4, r5, r6, pc}
  35dab8:	00316102 	.word	0x00316102
  35dabc:	00000958 	.word	0x00000958
  35dac0:	fff4fcf4 	.word	0xfff4fcf4
