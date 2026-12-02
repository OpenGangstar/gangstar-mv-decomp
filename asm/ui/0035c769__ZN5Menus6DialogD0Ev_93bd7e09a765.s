/* _ZN5Menus6DialogD0Ev
 * Menus::Dialog::~Dialog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52669
 * Address: 0x0035c769  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52669
 * Status: analysis listing
 */

0035c768 <_ZN5Menus6DialogD0Ev>:
  35c768:	b510      	push	{r4, lr}
  35c76a:	4b07      	ldr	r3, [pc, #28]	(35c788 <_ZN5Menus6DialogD0Ev+0x20>)
  35c76c:	4a07      	ldr	r2, [pc, #28]	(35c78c <_ZN5Menus6DialogD0Ev+0x24>)
  35c76e:	1c04      	adds	r4, r0, #0
  35c770:	447b      	add	r3, pc
  35c772:	589a      	ldr	r2, [r3, r2]
  35c774:	3208      	adds	r2, #8
  35c776:	6002      	str	r2, [r0, #0]
  35c778:	f7ff fd0a 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c77c:	1c20      	adds	r0, r4, #0
  35c77e:	f724 fe51 	bl	281424 <_ZdlPv>
  35c782:	1c20      	adds	r0, r4, #0
  35c784:	bd10      	pop	{r4, pc}
  35c786:	46c0      	nop			(mov r8, r8)
  35c788:	00317414 	.word	0x00317414
  35c78c:	000020dc 	.word	0x000020dc
