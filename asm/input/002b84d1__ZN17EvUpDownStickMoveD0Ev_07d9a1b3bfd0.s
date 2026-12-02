/* _ZN17EvUpDownStickMoveD0Ev
 * EvUpDownStickMove::~EvUpDownStickMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46514
 * Address: 0x002b84d1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvUpDownStickMove
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46514
 * Status: analysis listing
 */

002b84d0 <_ZN17EvUpDownStickMoveD0Ev>:
  2b84d0:	b510      	push	{r4, lr}
  2b84d2:	4b05      	ldr	r3, [pc, #20]	(2b84e8 <_ZN17EvUpDownStickMoveD0Ev+0x18>)
  2b84d4:	4a05      	ldr	r2, [pc, #20]	(2b84ec <_ZN17EvUpDownStickMoveD0Ev+0x1c>)
  2b84d6:	1c04      	adds	r4, r0, #0
  2b84d8:	447b      	add	r3, pc
  2b84da:	589a      	ldr	r2, [r3, r2]
  2b84dc:	3208      	adds	r2, #8
  2b84de:	6002      	str	r2, [r0, #0]
  2b84e0:	f7c8 ffa0 	bl	281424 <_ZdlPv>
  2b84e4:	1c20      	adds	r0, r4, #0
  2b84e6:	bd10      	pop	{r4, pc}
  2b84e8:	003bb6ac 	.word	0x003bb6ac
  2b84ec:	0000092c 	.word	0x0000092c
