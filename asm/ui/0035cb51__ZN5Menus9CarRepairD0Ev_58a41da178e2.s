/* _ZN5Menus9CarRepairD0Ev
 * Menus::CarRepair::~CarRepair()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63846
 * Address: 0x0035cb51  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63846
 * Status: analysis listing
 */

0035cb50 <_ZN5Menus9CarRepairD0Ev>:
  35cb50:	b510      	push	{r4, lr}
  35cb52:	4b07      	ldr	r3, [pc, #28]	(35cb70 <_ZN5Menus9CarRepairD0Ev+0x20>)
  35cb54:	4a07      	ldr	r2, [pc, #28]	(35cb74 <_ZN5Menus9CarRepairD0Ev+0x24>)
  35cb56:	1c04      	adds	r4, r0, #0
  35cb58:	447b      	add	r3, pc
  35cb5a:	589a      	ldr	r2, [r3, r2]
  35cb5c:	3208      	adds	r2, #8
  35cb5e:	6002      	str	r2, [r0, #0]
  35cb60:	f7ff fb16 	bl	35c190 <_ZN9MenuStateD2Ev>
  35cb64:	1c20      	adds	r0, r4, #0
  35cb66:	f724 fc5d 	bl	281424 <_ZdlPv>
  35cb6a:	1c20      	adds	r0, r4, #0
  35cb6c:	bd10      	pop	{r4, pc}
  35cb6e:	46c0      	nop			(mov r8, r8)
  35cb70:	0031702c 	.word	0x0031702c
  35cb74:	000020dc 	.word	0x000020dc
