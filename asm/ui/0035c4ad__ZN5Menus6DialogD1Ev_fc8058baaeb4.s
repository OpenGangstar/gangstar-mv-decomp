/* _ZN5Menus6DialogD1Ev
 * Menus::Dialog::~Dialog()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70970
 * Address: 0x0035c4ad  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70970
 * Status: analysis listing
 */

0035c4ac <_ZN5Menus6DialogD1Ev>:
  35c4ac:	b510      	push	{r4, lr}
  35c4ae:	4b05      	ldr	r3, [pc, #20]	(35c4c4 <_ZN5Menus6DialogD1Ev+0x18>)
  35c4b0:	4a05      	ldr	r2, [pc, #20]	(35c4c8 <_ZN5Menus6DialogD1Ev+0x1c>)
  35c4b2:	1c04      	adds	r4, r0, #0
  35c4b4:	447b      	add	r3, pc
  35c4b6:	589a      	ldr	r2, [r3, r2]
  35c4b8:	3208      	adds	r2, #8
  35c4ba:	6002      	str	r2, [r0, #0]
  35c4bc:	f7ff fe68 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c4c0:	1c20      	adds	r0, r4, #0
  35c4c2:	bd10      	pop	{r4, pc}
  35c4c4:	003176d0 	.word	0x003176d0
  35c4c8:	000020dc 	.word	0x000020dc
