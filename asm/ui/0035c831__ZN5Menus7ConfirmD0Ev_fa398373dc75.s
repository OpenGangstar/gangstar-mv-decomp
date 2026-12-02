/* _ZN5Menus7ConfirmD0Ev
 * Menus::Confirm::~Confirm()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62785
 * Address: 0x0035c831  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62785
 * Status: analysis listing
 */

0035c830 <_ZN5Menus7ConfirmD0Ev>:
  35c830:	b510      	push	{r4, lr}
  35c832:	4b07      	ldr	r3, [pc, #28]	(35c850 <_ZN5Menus7ConfirmD0Ev+0x20>)
  35c834:	4a07      	ldr	r2, [pc, #28]	(35c854 <_ZN5Menus7ConfirmD0Ev+0x24>)
  35c836:	1c04      	adds	r4, r0, #0
  35c838:	447b      	add	r3, pc
  35c83a:	589a      	ldr	r2, [r3, r2]
  35c83c:	3208      	adds	r2, #8
  35c83e:	6002      	str	r2, [r0, #0]
  35c840:	f7ff fca6 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c844:	1c20      	adds	r0, r4, #0
  35c846:	f724 fded 	bl	281424 <_ZdlPv>
  35c84a:	1c20      	adds	r0, r4, #0
  35c84c:	bd10      	pop	{r4, pc}
  35c84e:	46c0      	nop			(mov r8, r8)
  35c850:	0031734c 	.word	0x0031734c
  35c854:	000020dc 	.word	0x000020dc
