/* _ZN5Menus6SplashD0Ev
 * Menus::Splash::~Splash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57501
 * Address: 0x0035c7b9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57501
 * Status: analysis listing
 */

0035c7b8 <_ZN5Menus6SplashD0Ev>:
  35c7b8:	b510      	push	{r4, lr}
  35c7ba:	4b07      	ldr	r3, [pc, #28]	(35c7d8 <_ZN5Menus6SplashD0Ev+0x20>)
  35c7bc:	4a07      	ldr	r2, [pc, #28]	(35c7dc <_ZN5Menus6SplashD0Ev+0x24>)
  35c7be:	1c04      	adds	r4, r0, #0
  35c7c0:	447b      	add	r3, pc
  35c7c2:	589a      	ldr	r2, [r3, r2]
  35c7c4:	3208      	adds	r2, #8
  35c7c6:	6002      	str	r2, [r0, #0]
  35c7c8:	f7ff fce2 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c7cc:	1c20      	adds	r0, r4, #0
  35c7ce:	f724 fe29 	bl	281424 <_ZdlPv>
  35c7d2:	1c20      	adds	r0, r4, #0
  35c7d4:	bd10      	pop	{r4, pc}
  35c7d6:	46c0      	nop			(mov r8, r8)
  35c7d8:	003173c4 	.word	0x003173c4
  35c7dc:	0000182c 	.word	0x0000182c
