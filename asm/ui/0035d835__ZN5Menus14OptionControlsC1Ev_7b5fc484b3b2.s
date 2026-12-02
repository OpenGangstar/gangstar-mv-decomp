/* _ZN5Menus14OptionControlsC1Ev
 * Menus::OptionControls::OptionControls()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50629
 * Address: 0x0035d835  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50629
 * Status: analysis listing
 */

0035d834 <_ZN5Menus14OptionControlsC1Ev>:
  35d834:	b530      	push	{r4, r5, lr}
  35d836:	4c0b      	ldr	r4, [pc, #44]	(35d864 <_ZN5Menus14OptionControlsC1Ev+0x30>)
  35d838:	490b      	ldr	r1, [pc, #44]	(35d868 <_ZN5Menus14OptionControlsC1Ev+0x34>)
  35d83a:	b083      	sub	sp, #12
  35d83c:	447c      	add	r4, pc
  35d83e:	1861      	adds	r1, r4, r1
  35d840:	1c05      	adds	r5, r0, #0
  35d842:	f7ff fe0f 	bl	35d464 <_ZN5Menus7OptionsC2EPKc>
  35d846:	4b09      	ldr	r3, [pc, #36]	(35d86c <_ZN5Menus14OptionControlsC1Ev+0x38>)
  35d848:	1c28      	adds	r0, r5, #0
  35d84a:	a901      	add	r1, sp, #4
  35d84c:	58e3      	ldr	r3, [r4, r3]
  35d84e:	305c      	adds	r0, #92
  35d850:	2201      	movs	r2, #1
  35d852:	3308      	adds	r3, #8
  35d854:	602b      	str	r3, [r5, #0]
  35d856:	2308      	movs	r3, #8
  35d858:	9301      	str	r3, [sp, #4]
  35d85a:	f7ff fa57 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d85e:	b003      	add	sp, #12
  35d860:	1c28      	adds	r0, r5, #0
  35d862:	bd30      	pop	{r4, r5, pc}
  35d864:	00316348 	.word	0x00316348
  35d868:	fff4fdc4 	.word	0xfff4fdc4
  35d86c:	00002c1c 	.word	0x00002c1c
