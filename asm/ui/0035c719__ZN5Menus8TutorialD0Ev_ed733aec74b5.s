/* _ZN5Menus8TutorialD0Ev
 * Menus::Tutorial::~Tutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72046
 * Address: 0x0035c719  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72046
 * Status: analysis listing
 */

0035c718 <_ZN5Menus8TutorialD0Ev>:
  35c718:	b510      	push	{r4, lr}
  35c71a:	4b07      	ldr	r3, [pc, #28]	(35c738 <_ZN5Menus8TutorialD0Ev+0x20>)
  35c71c:	4a07      	ldr	r2, [pc, #28]	(35c73c <_ZN5Menus8TutorialD0Ev+0x24>)
  35c71e:	1c04      	adds	r4, r0, #0
  35c720:	447b      	add	r3, pc
  35c722:	589a      	ldr	r2, [r3, r2]
  35c724:	3208      	adds	r2, #8
  35c726:	6002      	str	r2, [r0, #0]
  35c728:	f7ff fd32 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c72c:	1c20      	adds	r0, r4, #0
  35c72e:	f724 fe79 	bl	281424 <_ZdlPv>
  35c732:	1c20      	adds	r0, r4, #0
  35c734:	bd10      	pop	{r4, pc}
  35c736:	46c0      	nop			(mov r8, r8)
  35c738:	00317464 	.word	0x00317464
  35c73c:	000021c0 	.word	0x000021c0
