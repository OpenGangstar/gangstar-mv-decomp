/* _ZN5Menus8MainMenuD0Ev
 * Menus::MainMenu::~MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56219
 * Address: 0x0035c791  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56219
 * Status: analysis listing
 */

0035c790 <_ZN5Menus8MainMenuD0Ev>:
  35c790:	b510      	push	{r4, lr}
  35c792:	4b07      	ldr	r3, [pc, #28]	(35c7b0 <_ZN5Menus8MainMenuD0Ev+0x20>)
  35c794:	4a07      	ldr	r2, [pc, #28]	(35c7b4 <_ZN5Menus8MainMenuD0Ev+0x24>)
  35c796:	1c04      	adds	r4, r0, #0
  35c798:	447b      	add	r3, pc
  35c79a:	589a      	ldr	r2, [r3, r2]
  35c79c:	3208      	adds	r2, #8
  35c79e:	6002      	str	r2, [r0, #0]
  35c7a0:	f7ff fcf6 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c7a4:	1c20      	adds	r0, r4, #0
  35c7a6:	f724 fe3d 	bl	281424 <_ZdlPv>
  35c7aa:	1c20      	adds	r0, r4, #0
  35c7ac:	bd10      	pop	{r4, pc}
  35c7ae:	46c0      	nop			(mov r8, r8)
  35c7b0:	003173ec 	.word	0x003173ec
  35c7b4:	00001c54 	.word	0x00001c54
