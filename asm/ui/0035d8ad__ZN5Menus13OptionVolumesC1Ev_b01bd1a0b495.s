/* _ZN5Menus13OptionVolumesC1Ev
 * Menus::OptionVolumes::OptionVolumes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55187
 * Address: 0x0035d8ad  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55187
 * Status: analysis listing
 */

0035d8ac <_ZN5Menus13OptionVolumesC1Ev>:
  35d8ac:	b530      	push	{r4, r5, lr}
  35d8ae:	4d0d      	ldr	r5, [pc, #52]	(35d8e4 <_ZN5Menus13OptionVolumesC1Ev+0x38>)
  35d8b0:	490d      	ldr	r1, [pc, #52]	(35d8e8 <_ZN5Menus13OptionVolumesC1Ev+0x3c>)
  35d8b2:	b083      	sub	sp, #12
  35d8b4:	447d      	add	r5, pc
  35d8b6:	1869      	adds	r1, r5, r1
  35d8b8:	1c04      	adds	r4, r0, #0
  35d8ba:	f7ff fdd3 	bl	35d464 <_ZN5Menus7OptionsC2EPKc>
  35d8be:	4b0b      	ldr	r3, [pc, #44]	(35d8ec <_ZN5Menus13OptionVolumesC1Ev+0x40>)
  35d8c0:	1c20      	adds	r0, r4, #0
  35d8c2:	a901      	add	r1, sp, #4
  35d8c4:	58eb      	ldr	r3, [r5, r3]
  35d8c6:	305c      	adds	r0, #92
  35d8c8:	2201      	movs	r2, #1
  35d8ca:	3308      	adds	r3, #8
  35d8cc:	6023      	str	r3, [r4, #0]
  35d8ce:	2302      	movs	r3, #2
  35d8d0:	425b      	negs	r3, r3
  35d8d2:	6723      	str	r3, [r4, #112]
  35d8d4:	2307      	movs	r3, #7
  35d8d6:	9301      	str	r3, [sp, #4]
  35d8d8:	f7ff fa18 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d8dc:	b003      	add	sp, #12
  35d8de:	1c20      	adds	r0, r4, #0
  35d8e0:	bd30      	pop	{r4, r5, pc}
  35d8e2:	46c0      	nop			(mov r8, r8)
  35d8e4:	003162d0 	.word	0x003162d0
  35d8e8:	fff43b30 	.word	0xfff43b30
  35d8ec:	00001320 	.word	0x00001320
