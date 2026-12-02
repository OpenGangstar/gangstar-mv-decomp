/* _ZN5Menus8InfoHelpD0Ev
 * Menus::InfoHelp::~InfoHelp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68650
 * Address: 0x0035cab1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68650
 * Status: analysis listing
 */

0035cab0 <_ZN5Menus8InfoHelpD0Ev>:
  35cab0:	b510      	push	{r4, lr}
  35cab2:	4b07      	ldr	r3, [pc, #28]	(35cad0 <_ZN5Menus8InfoHelpD0Ev+0x20>)
  35cab4:	4a07      	ldr	r2, [pc, #28]	(35cad4 <_ZN5Menus8InfoHelpD0Ev+0x24>)
  35cab6:	1c04      	adds	r4, r0, #0
  35cab8:	447b      	add	r3, pc
  35caba:	589a      	ldr	r2, [r3, r2]
  35cabc:	3208      	adds	r2, #8
  35cabe:	6002      	str	r2, [r0, #0]
  35cac0:	f7ff fb66 	bl	35c190 <_ZN9MenuStateD2Ev>
  35cac4:	1c20      	adds	r0, r4, #0
  35cac6:	f724 fcad 	bl	281424 <_ZdlPv>
  35caca:	1c20      	adds	r0, r4, #0
  35cacc:	bd10      	pop	{r4, pc}
  35cace:	46c0      	nop			(mov r8, r8)
  35cad0:	003170cc 	.word	0x003170cc
  35cad4:	000032c4 	.word	0x000032c4
