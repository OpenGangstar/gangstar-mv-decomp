/* _ZN5Menus10InGameMenuD0Ev
 * Menus::InGameMenu::~InGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54154
 * Address: 0x0035c741  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54154
 * Status: analysis listing
 */

0035c740 <_ZN5Menus10InGameMenuD0Ev>:
  35c740:	b510      	push	{r4, lr}
  35c742:	4b07      	ldr	r3, [pc, #28]	(35c760 <_ZN5Menus10InGameMenuD0Ev+0x20>)
  35c744:	4a07      	ldr	r2, [pc, #28]	(35c764 <_ZN5Menus10InGameMenuD0Ev+0x24>)
  35c746:	1c04      	adds	r4, r0, #0
  35c748:	447b      	add	r3, pc
  35c74a:	589a      	ldr	r2, [r3, r2]
  35c74c:	3208      	adds	r2, #8
  35c74e:	6002      	str	r2, [r0, #0]
  35c750:	f7ff fd1e 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c754:	1c20      	adds	r0, r4, #0
  35c756:	f724 fe65 	bl	281424 <_ZdlPv>
  35c75a:	1c20      	adds	r0, r4, #0
  35c75c:	bd10      	pop	{r4, pc}
  35c75e:	46c0      	nop			(mov r8, r8)
  35c760:	0031743c 	.word	0x0031743c
  35c764:	000032c4 	.word	0x000032c4
