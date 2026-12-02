/* _ZN13VirtualButtonD1Ev
 * VirtualButton::~VirtualButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59136
 * Address: 0x002bf99d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: VirtualButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59136
 * Status: analysis listing
 */

002bf99c <_ZN13VirtualButtonD1Ev>:
  2bf99c:	b510      	push	{r4, lr}
  2bf99e:	4b08      	ldr	r3, [pc, #32]	(2bf9c0 <_ZN13VirtualButtonD1Ev+0x24>)
  2bf9a0:	4a08      	ldr	r2, [pc, #32]	(2bf9c4 <_ZN13VirtualButtonD1Ev+0x28>)
  2bf9a2:	1c04      	adds	r4, r0, #0
  2bf9a4:	447b      	add	r3, pc
  2bf9a6:	589a      	ldr	r2, [r3, r2]
  2bf9a8:	1c13      	adds	r3, r2, #0
  2bf9aa:	3308      	adds	r3, #8
  2bf9ac:	3270      	adds	r2, #112
  2bf9ae:	6003      	str	r3, [r0, #0]
  2bf9b0:	334c      	adds	r3, #76
  2bf9b2:	6043      	str	r3, [r0, #4]
  2bf9b4:	6082      	str	r2, [r0, #8]
  2bf9b6:	f7fa ff45 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bf9ba:	1c20      	adds	r0, r4, #0
  2bf9bc:	bd10      	pop	{r4, pc}
  2bf9be:	46c0      	nop			(mov r8, r8)
  2bf9c0:	003b41e0 	.word	0x003b41e0
  2bf9c4:	0000329c 	.word	0x0000329c
