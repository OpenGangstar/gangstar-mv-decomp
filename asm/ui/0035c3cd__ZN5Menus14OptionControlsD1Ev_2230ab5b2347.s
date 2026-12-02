/* _ZN5Menus14OptionControlsD1Ev
 * Menus::OptionControls::~OptionControls()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69159
 * Address: 0x0035c3cd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69159
 * Status: analysis listing
 */

0035c3cc <_ZN5Menus14OptionControlsD1Ev>:
  35c3cc:	b510      	push	{r4, lr}
  35c3ce:	4b05      	ldr	r3, [pc, #20]	(35c3e4 <_ZN5Menus14OptionControlsD1Ev+0x18>)
  35c3d0:	4a05      	ldr	r2, [pc, #20]	(35c3e8 <_ZN5Menus14OptionControlsD1Ev+0x1c>)
  35c3d2:	1c04      	adds	r4, r0, #0
  35c3d4:	447b      	add	r3, pc
  35c3d6:	589a      	ldr	r2, [r3, r2]
  35c3d8:	3208      	adds	r2, #8
  35c3da:	6002      	str	r2, [r0, #0]
  35c3dc:	f7ff fed8 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c3e0:	1c20      	adds	r0, r4, #0
  35c3e2:	bd10      	pop	{r4, pc}
  35c3e4:	003177b0 	.word	0x003177b0
  35c3e8:	000032c4 	.word	0x000032c4
