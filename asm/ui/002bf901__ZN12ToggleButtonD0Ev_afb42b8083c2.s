/* _ZN12ToggleButtonD0Ev
 * ToggleButton::~ToggleButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69418
 * Address: 0x002bf901  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: ToggleButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69418
 * Status: analysis listing
 */

002bf900 <_ZN12ToggleButtonD0Ev>:
  2bf900:	b510      	push	{r4, lr}
  2bf902:	4b09      	ldr	r3, [pc, #36]	(2bf928 <_ZN12ToggleButtonD0Ev+0x28>)
  2bf904:	4a09      	ldr	r2, [pc, #36]	(2bf92c <_ZN12ToggleButtonD0Ev+0x2c>)
  2bf906:	1c04      	adds	r4, r0, #0
  2bf908:	447b      	add	r3, pc
  2bf90a:	589a      	ldr	r2, [r3, r2]
  2bf90c:	1c13      	adds	r3, r2, #0
  2bf90e:	3308      	adds	r3, #8
  2bf910:	3270      	adds	r2, #112
  2bf912:	6003      	str	r3, [r0, #0]
  2bf914:	334c      	adds	r3, #76
  2bf916:	6043      	str	r3, [r0, #4]
  2bf918:	6082      	str	r2, [r0, #8]
  2bf91a:	f7fa ff93 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bf91e:	1c20      	adds	r0, r4, #0
  2bf920:	f7c1 fd80 	bl	281424 <_ZdlPv>
  2bf924:	1c20      	adds	r0, r4, #0
  2bf926:	bd10      	pop	{r4, pc}
  2bf928:	003b427c 	.word	0x003b427c
  2bf92c:	0000329c 	.word	0x0000329c
