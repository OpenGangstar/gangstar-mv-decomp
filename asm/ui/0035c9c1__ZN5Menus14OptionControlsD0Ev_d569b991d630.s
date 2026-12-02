/* _ZN5Menus14OptionControlsD0Ev
 * Menus::OptionControls::~OptionControls()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63906
 * Address: 0x0035c9c1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63906
 * Status: analysis listing
 */

0035c9c0 <_ZN5Menus14OptionControlsD0Ev>:
  35c9c0:	b510      	push	{r4, lr}
  35c9c2:	4b07      	ldr	r3, [pc, #28]	(35c9e0 <_ZN5Menus14OptionControlsD0Ev+0x20>)
  35c9c4:	4a07      	ldr	r2, [pc, #28]	(35c9e4 <_ZN5Menus14OptionControlsD0Ev+0x24>)
  35c9c6:	1c04      	adds	r4, r0, #0
  35c9c8:	447b      	add	r3, pc
  35c9ca:	589a      	ldr	r2, [r3, r2]
  35c9cc:	3208      	adds	r2, #8
  35c9ce:	6002      	str	r2, [r0, #0]
  35c9d0:	f7ff fbde 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c9d4:	1c20      	adds	r0, r4, #0
  35c9d6:	f724 fd25 	bl	281424 <_ZdlPv>
  35c9da:	1c20      	adds	r0, r4, #0
  35c9dc:	bd10      	pop	{r4, pc}
  35c9de:	46c0      	nop			(mov r8, r8)
  35c9e0:	003171bc 	.word	0x003171bc
  35c9e4:	000032c4 	.word	0x000032c4
