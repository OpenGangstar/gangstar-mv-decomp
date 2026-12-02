/* _ZN20EvLeftRightStickMoveD0Ev
 * EvLeftRightStickMove::~EvLeftRightStickMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48752
 * Address: 0x002b84b1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvLeftRightStickMove
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48752
 * Status: analysis listing
 */

002b84b0 <_ZN20EvLeftRightStickMoveD0Ev>:
  2b84b0:	b510      	push	{r4, lr}
  2b84b2:	4b05      	ldr	r3, [pc, #20]	(2b84c8 <_ZN20EvLeftRightStickMoveD0Ev+0x18>)
  2b84b4:	4a05      	ldr	r2, [pc, #20]	(2b84cc <_ZN20EvLeftRightStickMoveD0Ev+0x1c>)
  2b84b6:	1c04      	adds	r4, r0, #0
  2b84b8:	447b      	add	r3, pc
  2b84ba:	589a      	ldr	r2, [r3, r2]
  2b84bc:	3208      	adds	r2, #8
  2b84be:	6002      	str	r2, [r0, #0]
  2b84c0:	f7c8 ffb0 	bl	281424 <_ZdlPv>
  2b84c4:	1c20      	adds	r0, r4, #0
  2b84c6:	bd10      	pop	{r4, pc}
  2b84c8:	003bb6cc 	.word	0x003bb6cc
  2b84cc:	0000092c 	.word	0x0000092c
