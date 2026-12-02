/* _ZN5Menus14OptionLanguageD0Ev
 * Menus::OptionLanguage::~OptionLanguage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62572
 * Address: 0x0035c999  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62572
 * Status: analysis listing
 */

0035c998 <_ZN5Menus14OptionLanguageD0Ev>:
  35c998:	b510      	push	{r4, lr}
  35c99a:	4b07      	ldr	r3, [pc, #28]	(35c9b8 <_ZN5Menus14OptionLanguageD0Ev+0x20>)
  35c99c:	4a07      	ldr	r2, [pc, #28]	(35c9bc <_ZN5Menus14OptionLanguageD0Ev+0x24>)
  35c99e:	1c04      	adds	r4, r0, #0
  35c9a0:	447b      	add	r3, pc
  35c9a2:	589a      	ldr	r2, [r3, r2]
  35c9a4:	3208      	adds	r2, #8
  35c9a6:	6002      	str	r2, [r0, #0]
  35c9a8:	f7ff fbf2 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c9ac:	1c20      	adds	r0, r4, #0
  35c9ae:	f724 fd39 	bl	281424 <_ZdlPv>
  35c9b2:	1c20      	adds	r0, r4, #0
  35c9b4:	bd10      	pop	{r4, pc}
  35c9b6:	46c0      	nop			(mov r8, r8)
  35c9b8:	003171e4 	.word	0x003171e4
  35c9bc:	000032c4 	.word	0x000032c4
