/* _ZN5Menus8TutorialD1Ev
 * Menus::Tutorial::~Tutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50482
 * Address: 0x0035c20d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50482
 * Status: analysis listing
 */

0035c20c <_ZN5Menus8TutorialD1Ev>:
  35c20c:	b510      	push	{r4, lr}
  35c20e:	4b05      	ldr	r3, [pc, #20]	(35c224 <_ZN5Menus8TutorialD1Ev+0x18>)
  35c210:	4a05      	ldr	r2, [pc, #20]	(35c228 <_ZN5Menus8TutorialD1Ev+0x1c>)
  35c212:	1c04      	adds	r4, r0, #0
  35c214:	447b      	add	r3, pc
  35c216:	589a      	ldr	r2, [r3, r2]
  35c218:	3208      	adds	r2, #8
  35c21a:	6002      	str	r2, [r0, #0]
  35c21c:	f7ff ffb8 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c220:	1c20      	adds	r0, r4, #0
  35c222:	bd10      	pop	{r4, pc}
  35c224:	00317970 	.word	0x00317970
  35c228:	000021c0 	.word	0x000021c0
