/* _ZN5Menus8CopBribeD0Ev
 * Menus::CopBribe::~CopBribe()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53102
 * Address: 0x0035cb29  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53102
 * Status: analysis listing
 */

0035cb28 <_ZN5Menus8CopBribeD0Ev>:
  35cb28:	b510      	push	{r4, lr}
  35cb2a:	4b07      	ldr	r3, [pc, #28]	(35cb48 <_ZN5Menus8CopBribeD0Ev+0x20>)
  35cb2c:	4a07      	ldr	r2, [pc, #28]	(35cb4c <_ZN5Menus8CopBribeD0Ev+0x24>)
  35cb2e:	1c04      	adds	r4, r0, #0
  35cb30:	447b      	add	r3, pc
  35cb32:	589a      	ldr	r2, [r3, r2]
  35cb34:	3208      	adds	r2, #8
  35cb36:	6002      	str	r2, [r0, #0]
  35cb38:	f7ff fb2a 	bl	35c190 <_ZN9MenuStateD2Ev>
  35cb3c:	1c20      	adds	r0, r4, #0
  35cb3e:	f724 fc71 	bl	281424 <_ZdlPv>
  35cb42:	1c20      	adds	r0, r4, #0
  35cb44:	bd10      	pop	{r4, pc}
  35cb46:	46c0      	nop			(mov r8, r8)
  35cb48:	00317054 	.word	0x00317054
  35cb4c:	000020dc 	.word	0x000020dc
