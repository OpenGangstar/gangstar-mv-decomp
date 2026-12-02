/* _ZN11EvStickMoveD0Ev
 * EvStickMove::~EvStickMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48174
 * Address: 0x002b84f1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvStickMove
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48174
 * Status: analysis listing
 */

002b84f0 <_ZN11EvStickMoveD0Ev>:
  2b84f0:	b510      	push	{r4, lr}
  2b84f2:	4b05      	ldr	r3, [pc, #20]	(2b8508 <_ZN11EvStickMoveD0Ev+0x18>)
  2b84f4:	4a05      	ldr	r2, [pc, #20]	(2b850c <_ZN11EvStickMoveD0Ev+0x1c>)
  2b84f6:	1c04      	adds	r4, r0, #0
  2b84f8:	447b      	add	r3, pc
  2b84fa:	589a      	ldr	r2, [r3, r2]
  2b84fc:	3208      	adds	r2, #8
  2b84fe:	6002      	str	r2, [r0, #0]
  2b8500:	f7c8 ff90 	bl	281424 <_ZdlPv>
  2b8504:	1c20      	adds	r0, r4, #0
  2b8506:	bd10      	pop	{r4, pc}
  2b8508:	003bb68c 	.word	0x003bb68c
  2b850c:	0000092c 	.word	0x0000092c
