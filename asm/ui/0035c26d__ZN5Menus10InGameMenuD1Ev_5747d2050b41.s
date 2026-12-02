/* _ZN5Menus10InGameMenuD1Ev
 * Menus::InGameMenu::~InGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59076
 * Address: 0x0035c26d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59076
 * Status: analysis listing
 */

0035c26c <_ZN5Menus10InGameMenuD1Ev>:
  35c26c:	b510      	push	{r4, lr}
  35c26e:	4b05      	ldr	r3, [pc, #20]	(35c284 <_ZN5Menus10InGameMenuD1Ev+0x18>)
  35c270:	4a05      	ldr	r2, [pc, #20]	(35c288 <_ZN5Menus10InGameMenuD1Ev+0x1c>)
  35c272:	1c04      	adds	r4, r0, #0
  35c274:	447b      	add	r3, pc
  35c276:	589a      	ldr	r2, [r3, r2]
  35c278:	3208      	adds	r2, #8
  35c27a:	6002      	str	r2, [r0, #0]
  35c27c:	f7ff ff88 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c280:	1c20      	adds	r0, r4, #0
  35c282:	bd10      	pop	{r4, pc}
  35c284:	00317910 	.word	0x00317910
  35c288:	000032c4 	.word	0x000032c4
