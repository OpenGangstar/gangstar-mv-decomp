/* _ZN11EvWheelTurnD0Ev
 * EvWheelTurn::~EvWheelTurn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63174
 * Address: 0x002c08c1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvWheelTurn; source-marker subsystem differs:vehicles
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63174
 * Status: analysis listing
 */

002c08c0 <_ZN11EvWheelTurnD0Ev>:
  2c08c0:	b510      	push	{r4, lr}
  2c08c2:	4b05      	ldr	r3, [pc, #20]	(2c08d8 <_ZN11EvWheelTurnD0Ev+0x18>)
  2c08c4:	4a05      	ldr	r2, [pc, #20]	(2c08dc <_ZN11EvWheelTurnD0Ev+0x1c>)
  2c08c6:	1c04      	adds	r4, r0, #0
  2c08c8:	447b      	add	r3, pc
  2c08ca:	589a      	ldr	r2, [r3, r2]
  2c08cc:	3208      	adds	r2, #8
  2c08ce:	6002      	str	r2, [r0, #0]
  2c08d0:	f7c0 fda8 	bl	281424 <_ZdlPv>
  2c08d4:	1c20      	adds	r0, r4, #0
  2c08d6:	bd10      	pop	{r4, pc}
  2c08d8:	003b32bc 	.word	0x003b32bc
  2c08dc:	0000092c 	.word	0x0000092c
