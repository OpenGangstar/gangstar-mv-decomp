/* _ZN5Menus9InfoAboutD1Ev
 * Menus::InfoAbout::~InfoAbout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68798
 * Address: 0x0035c44d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68798
 * Status: analysis listing
 */

0035c44c <_ZN5Menus9InfoAboutD1Ev>:
  35c44c:	b510      	push	{r4, lr}
  35c44e:	4b05      	ldr	r3, [pc, #20]	(35c464 <_ZN5Menus9InfoAboutD1Ev+0x18>)
  35c450:	4a05      	ldr	r2, [pc, #20]	(35c468 <_ZN5Menus9InfoAboutD1Ev+0x1c>)
  35c452:	1c04      	adds	r4, r0, #0
  35c454:	447b      	add	r3, pc
  35c456:	589a      	ldr	r2, [r3, r2]
  35c458:	3208      	adds	r2, #8
  35c45a:	6002      	str	r2, [r0, #0]
  35c45c:	f7ff fe98 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c460:	1c20      	adds	r0, r4, #0
  35c462:	bd10      	pop	{r4, pc}
  35c464:	00317730 	.word	0x00317730
  35c468:	000032c4 	.word	0x000032c4
