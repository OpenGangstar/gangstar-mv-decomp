/* _ZN5Menus15InGameCarRentalD0Ev
 * Menus::InGameCarRental::~InGameCarRental()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62057
 * Address: 0x0035cad9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62057
 * Status: analysis listing
 */

0035cad8 <_ZN5Menus15InGameCarRentalD0Ev>:
  35cad8:	b510      	push	{r4, lr}
  35cada:	4b07      	ldr	r3, [pc, #28]	(35caf8 <_ZN5Menus15InGameCarRentalD0Ev+0x20>)
  35cadc:	4a07      	ldr	r2, [pc, #28]	(35cafc <_ZN5Menus15InGameCarRentalD0Ev+0x24>)
  35cade:	1c04      	adds	r4, r0, #0
  35cae0:	447b      	add	r3, pc
  35cae2:	589a      	ldr	r2, [r3, r2]
  35cae4:	3208      	adds	r2, #8
  35cae6:	6002      	str	r2, [r0, #0]
  35cae8:	f7ff fb52 	bl	35c190 <_ZN9MenuStateD2Ev>
  35caec:	1c20      	adds	r0, r4, #0
  35caee:	f724 fc99 	bl	281424 <_ZdlPv>
  35caf2:	1c20      	adds	r0, r4, #0
  35caf4:	bd10      	pop	{r4, pc}
  35caf6:	46c0      	nop			(mov r8, r8)
  35caf8:	003170a4 	.word	0x003170a4
  35cafc:	000032c4 	.word	0x000032c4
