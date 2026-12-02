/* _ZN14WeaponSelectorD1Ev
 * WeaponSelector::~WeaponSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51385
 * Address: 0x002c07e5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51385
 * Status: analysis listing
 */

002c07e4 <_ZN14WeaponSelectorD1Ev>:
  2c07e4:	b570      	push	{r4, r5, r6, lr}
  2c07e6:	4b0e      	ldr	r3, [pc, #56]	(2c0820 <_ZN14WeaponSelectorD1Ev+0x3c>)
  2c07e8:	4a0e      	ldr	r2, [pc, #56]	(2c0824 <_ZN14WeaponSelectorD1Ev+0x40>)
  2c07ea:	6e45      	ldr	r5, [r0, #100]
  2c07ec:	447b      	add	r3, pc
  2c07ee:	589a      	ldr	r2, [r3, r2]
  2c07f0:	1c04      	adds	r4, r0, #0
  2c07f2:	1c13      	adds	r3, r2, #0
  2c07f4:	3308      	adds	r3, #8
  2c07f6:	6003      	str	r3, [r0, #0]
  2c07f8:	3270      	adds	r2, #112
  2c07fa:	334c      	adds	r3, #76
  2c07fc:	6043      	str	r3, [r0, #4]
  2c07fe:	6082      	str	r2, [r0, #8]
  2c0800:	2d00      	cmp	r5, #0
  2c0802:	d005      	beq.n	2c0810 <_ZN14WeaponSelectorD1Ev+0x2c>
  2c0804:	1c28      	adds	r0, r5, #0
  2c0806:	f0a2 fc57 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2c080a:	1c28      	adds	r0, r5, #0
  2c080c:	f7c0 fe0a 	bl	281424 <_ZdlPv>
  2c0810:	2300      	movs	r3, #0
  2c0812:	6663      	str	r3, [r4, #100]
  2c0814:	1c20      	adds	r0, r4, #0
  2c0816:	f7ff ff8d 	bl	2c0734 <_ZN14AnimatedButtonD2Ev>
  2c081a:	1c20      	adds	r0, r4, #0
  2c081c:	bd70      	pop	{r4, r5, r6, pc}
  2c081e:	46c0      	nop			(mov r8, r8)
  2c0820:	003b3398 	.word	0x003b3398
  2c0824:	00002730 	.word	0x00002730
