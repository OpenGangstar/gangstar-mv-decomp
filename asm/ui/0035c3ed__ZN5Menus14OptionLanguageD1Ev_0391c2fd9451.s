/* _ZN5Menus14OptionLanguageD1Ev
 * Menus::OptionLanguage::~OptionLanguage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60483
 * Address: 0x0035c3ed  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60483
 * Status: analysis listing
 */

0035c3ec <_ZN5Menus14OptionLanguageD1Ev>:
  35c3ec:	b510      	push	{r4, lr}
  35c3ee:	4b05      	ldr	r3, [pc, #20]	(35c404 <_ZN5Menus14OptionLanguageD1Ev+0x18>)
  35c3f0:	4a05      	ldr	r2, [pc, #20]	(35c408 <_ZN5Menus14OptionLanguageD1Ev+0x1c>)
  35c3f2:	1c04      	adds	r4, r0, #0
  35c3f4:	447b      	add	r3, pc
  35c3f6:	589a      	ldr	r2, [r3, r2]
  35c3f8:	3208      	adds	r2, #8
  35c3fa:	6002      	str	r2, [r0, #0]
  35c3fc:	f7ff fec8 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c400:	1c20      	adds	r0, r4, #0
  35c402:	bd10      	pop	{r4, pc}
  35c404:	00317790 	.word	0x00317790
  35c408:	000032c4 	.word	0x000032c4
