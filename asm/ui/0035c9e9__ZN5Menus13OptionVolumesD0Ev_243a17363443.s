/* _ZN5Menus13OptionVolumesD0Ev
 * Menus::OptionVolumes::~OptionVolumes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68367
 * Address: 0x0035c9e9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68367
 * Status: analysis listing
 */

0035c9e8 <_ZN5Menus13OptionVolumesD0Ev>:
  35c9e8:	b510      	push	{r4, lr}
  35c9ea:	4b07      	ldr	r3, [pc, #28]	(35ca08 <_ZN5Menus13OptionVolumesD0Ev+0x20>)
  35c9ec:	4a07      	ldr	r2, [pc, #28]	(35ca0c <_ZN5Menus13OptionVolumesD0Ev+0x24>)
  35c9ee:	1c04      	adds	r4, r0, #0
  35c9f0:	447b      	add	r3, pc
  35c9f2:	589a      	ldr	r2, [r3, r2]
  35c9f4:	3208      	adds	r2, #8
  35c9f6:	6002      	str	r2, [r0, #0]
  35c9f8:	f7ff fbca 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c9fc:	1c20      	adds	r0, r4, #0
  35c9fe:	f724 fd11 	bl	281424 <_ZdlPv>
  35ca02:	1c20      	adds	r0, r4, #0
  35ca04:	bd10      	pop	{r4, pc}
  35ca06:	46c0      	nop			(mov r8, r8)
  35ca08:	00317194 	.word	0x00317194
  35ca0c:	000032c4 	.word	0x000032c4
