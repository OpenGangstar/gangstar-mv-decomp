/* _ZN5Menus7OptionsD0Ev
 * Menus::Options::~Options()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67040
 * Address: 0x0035c809  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67040
 * Status: analysis listing
 */

0035c808 <_ZN5Menus7OptionsD0Ev>:
  35c808:	b510      	push	{r4, lr}
  35c80a:	4b07      	ldr	r3, [pc, #28]	(35c828 <_ZN5Menus7OptionsD0Ev+0x20>)
  35c80c:	4a07      	ldr	r2, [pc, #28]	(35c82c <_ZN5Menus7OptionsD0Ev+0x24>)
  35c80e:	1c04      	adds	r4, r0, #0
  35c810:	447b      	add	r3, pc
  35c812:	589a      	ldr	r2, [r3, r2]
  35c814:	3208      	adds	r2, #8
  35c816:	6002      	str	r2, [r0, #0]
  35c818:	f7ff fcba 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c81c:	1c20      	adds	r0, r4, #0
  35c81e:	f724 fe01 	bl	281424 <_ZdlPv>
  35c822:	1c20      	adds	r0, r4, #0
  35c824:	bd10      	pop	{r4, pc}
  35c826:	46c0      	nop			(mov r8, r8)
  35c828:	00317374 	.word	0x00317374
  35c82c:	000032c4 	.word	0x000032c4
