/* _ZN14WeaponSelectorD2Ev
 * WeaponSelector::~WeaponSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59910
 * Address: 0x002c078d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59910
 * Status: analysis listing
 */

002c078c <_ZN14WeaponSelectorD2Ev>:
  2c078c:	b570      	push	{r4, r5, r6, lr}
  2c078e:	4b0e      	ldr	r3, [pc, #56]	(2c07c8 <_ZN14WeaponSelectorD2Ev+0x3c>)
  2c0790:	4a0e      	ldr	r2, [pc, #56]	(2c07cc <_ZN14WeaponSelectorD2Ev+0x40>)
  2c0792:	6e45      	ldr	r5, [r0, #100]
  2c0794:	447b      	add	r3, pc
  2c0796:	589a      	ldr	r2, [r3, r2]
  2c0798:	1c04      	adds	r4, r0, #0
  2c079a:	1c13      	adds	r3, r2, #0
  2c079c:	3308      	adds	r3, #8
  2c079e:	6003      	str	r3, [r0, #0]
  2c07a0:	3270      	adds	r2, #112
  2c07a2:	334c      	adds	r3, #76
  2c07a4:	6043      	str	r3, [r0, #4]
  2c07a6:	6082      	str	r2, [r0, #8]
  2c07a8:	2d00      	cmp	r5, #0
  2c07aa:	d005      	beq.n	2c07b8 <_ZN14WeaponSelectorD2Ev+0x2c>
  2c07ac:	1c28      	adds	r0, r5, #0
  2c07ae:	f0a2 fc83 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2c07b2:	1c28      	adds	r0, r5, #0
  2c07b4:	f7c0 fe36 	bl	281424 <_ZdlPv>
  2c07b8:	2300      	movs	r3, #0
  2c07ba:	6663      	str	r3, [r4, #100]
  2c07bc:	1c20      	adds	r0, r4, #0
  2c07be:	f7ff ffb9 	bl	2c0734 <_ZN14AnimatedButtonD2Ev>
  2c07c2:	1c20      	adds	r0, r4, #0
  2c07c4:	bd70      	pop	{r4, r5, r6, pc}
  2c07c6:	46c0      	nop			(mov r8, r8)
  2c07c8:	003b33f0 	.word	0x003b33f0
  2c07cc:	00002730 	.word	0x00002730
