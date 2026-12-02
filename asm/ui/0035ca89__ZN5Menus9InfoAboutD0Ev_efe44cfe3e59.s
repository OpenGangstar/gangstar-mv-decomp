/* _ZN5Menus9InfoAboutD0Ev
 * Menus::InfoAbout::~InfoAbout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50461
 * Address: 0x0035ca89  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50461
 * Status: analysis listing
 */

0035ca88 <_ZN5Menus9InfoAboutD0Ev>:
  35ca88:	b510      	push	{r4, lr}
  35ca8a:	4b07      	ldr	r3, [pc, #28]	(35caa8 <_ZN5Menus9InfoAboutD0Ev+0x20>)
  35ca8c:	4a07      	ldr	r2, [pc, #28]	(35caac <_ZN5Menus9InfoAboutD0Ev+0x24>)
  35ca8e:	1c04      	adds	r4, r0, #0
  35ca90:	447b      	add	r3, pc
  35ca92:	589a      	ldr	r2, [r3, r2]
  35ca94:	3208      	adds	r2, #8
  35ca96:	6002      	str	r2, [r0, #0]
  35ca98:	f7ff fb7a 	bl	35c190 <_ZN9MenuStateD2Ev>
  35ca9c:	1c20      	adds	r0, r4, #0
  35ca9e:	f724 fcc1 	bl	281424 <_ZdlPv>
  35caa2:	1c20      	adds	r0, r4, #0
  35caa4:	bd10      	pop	{r4, pc}
  35caa6:	46c0      	nop			(mov r8, r8)
  35caa8:	003170f4 	.word	0x003170f4
  35caac:	000032c4 	.word	0x000032c4
