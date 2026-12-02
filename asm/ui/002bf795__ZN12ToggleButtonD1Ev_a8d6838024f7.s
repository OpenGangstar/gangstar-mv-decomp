/* _ZN12ToggleButtonD1Ev
 * ToggleButton::~ToggleButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61655
 * Address: 0x002bf795  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: ToggleButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61655
 * Status: analysis listing
 */

002bf794 <_ZN12ToggleButtonD1Ev>:
  2bf794:	b510      	push	{r4, lr}
  2bf796:	4b08      	ldr	r3, [pc, #32]	(2bf7b8 <_ZN12ToggleButtonD1Ev+0x24>)
  2bf798:	4a08      	ldr	r2, [pc, #32]	(2bf7bc <_ZN12ToggleButtonD1Ev+0x28>)
  2bf79a:	1c04      	adds	r4, r0, #0
  2bf79c:	447b      	add	r3, pc
  2bf79e:	589a      	ldr	r2, [r3, r2]
  2bf7a0:	1c13      	adds	r3, r2, #0
  2bf7a2:	3308      	adds	r3, #8
  2bf7a4:	3270      	adds	r2, #112
  2bf7a6:	6003      	str	r3, [r0, #0]
  2bf7a8:	334c      	adds	r3, #76
  2bf7aa:	6043      	str	r3, [r0, #4]
  2bf7ac:	6082      	str	r2, [r0, #8]
  2bf7ae:	f7fb f849 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bf7b2:	1c20      	adds	r0, r4, #0
  2bf7b4:	bd10      	pop	{r4, pc}
  2bf7b6:	46c0      	nop			(mov r8, r8)
  2bf7b8:	003b43e8 	.word	0x003b43e8
  2bf7bc:	0000329c 	.word	0x0000329c
