/* _ZN5Menus5InfosD0Ev
 * Menus::Infos::~Infos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71904
 * Address: 0x0035c8a9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71904
 * Status: analysis listing
 */

0035c8a8 <_ZN5Menus5InfosD0Ev>:
  35c8a8:	b510      	push	{r4, lr}
  35c8aa:	4b07      	ldr	r3, [pc, #28]	(35c8c8 <_ZN5Menus5InfosD0Ev+0x20>)
  35c8ac:	4a07      	ldr	r2, [pc, #28]	(35c8cc <_ZN5Menus5InfosD0Ev+0x24>)
  35c8ae:	1c04      	adds	r4, r0, #0
  35c8b0:	447b      	add	r3, pc
  35c8b2:	589a      	ldr	r2, [r3, r2]
  35c8b4:	3208      	adds	r2, #8
  35c8b6:	6002      	str	r2, [r0, #0]
  35c8b8:	f7ff fc6a 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c8bc:	1c20      	adds	r0, r4, #0
  35c8be:	f724 fdb1 	bl	281424 <_ZdlPv>
  35c8c2:	1c20      	adds	r0, r4, #0
  35c8c4:	bd10      	pop	{r4, pc}
  35c8c6:	46c0      	nop			(mov r8, r8)
  35c8c8:	003172d4 	.word	0x003172d4
  35c8cc:	000032c4 	.word	0x000032c4
