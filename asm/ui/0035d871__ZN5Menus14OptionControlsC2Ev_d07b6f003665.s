/* _ZN5Menus14OptionControlsC2Ev
 * Menus::OptionControls::OptionControls()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55966
 * Address: 0x0035d871  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55966
 * Status: analysis listing
 */

0035d870 <_ZN5Menus14OptionControlsC2Ev>:
  35d870:	b530      	push	{r4, r5, lr}
  35d872:	4c0b      	ldr	r4, [pc, #44]	(35d8a0 <_ZN5Menus14OptionControlsC2Ev+0x30>)
  35d874:	490b      	ldr	r1, [pc, #44]	(35d8a4 <_ZN5Menus14OptionControlsC2Ev+0x34>)
  35d876:	b083      	sub	sp, #12
  35d878:	447c      	add	r4, pc
  35d87a:	1861      	adds	r1, r4, r1
  35d87c:	1c05      	adds	r5, r0, #0
  35d87e:	f7ff fdf1 	bl	35d464 <_ZN5Menus7OptionsC2EPKc>
  35d882:	4b09      	ldr	r3, [pc, #36]	(35d8a8 <_ZN5Menus14OptionControlsC2Ev+0x38>)
  35d884:	1c28      	adds	r0, r5, #0
  35d886:	a901      	add	r1, sp, #4
  35d888:	58e3      	ldr	r3, [r4, r3]
  35d88a:	305c      	adds	r0, #92
  35d88c:	2201      	movs	r2, #1
  35d88e:	3308      	adds	r3, #8
  35d890:	602b      	str	r3, [r5, #0]
  35d892:	2308      	movs	r3, #8
  35d894:	9301      	str	r3, [sp, #4]
  35d896:	f7ff fa39 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d89a:	b003      	add	sp, #12
  35d89c:	1c28      	adds	r0, r5, #0
  35d89e:	bd30      	pop	{r4, r5, pc}
  35d8a0:	0031630c 	.word	0x0031630c
  35d8a4:	fff4fdc4 	.word	0xfff4fdc4
  35d8a8:	00002c1c 	.word	0x00002c1c
