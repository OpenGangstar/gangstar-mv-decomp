/* _ZN14ScriptCommands13VehicleBounceD0Ev
 * ScriptCommands::VehicleBounce::~VehicleBounce()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68123
 * Address: 0x002f91b5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68123
 * Status: analysis listing
 */

002f91b4 <_ZN14ScriptCommands13VehicleBounceD0Ev>:
  2f91b4:	b510      	push	{r4, lr}
  2f91b6:	4b0a      	ldr	r3, [pc, #40]	(2f91e0 <_ZN14ScriptCommands13VehicleBounceD0Ev+0x2c>)
  2f91b8:	4a0a      	ldr	r2, [pc, #40]	(2f91e4 <_ZN14ScriptCommands13VehicleBounceD0Ev+0x30>)
  2f91ba:	1c04      	adds	r4, r0, #0
  2f91bc:	447b      	add	r3, pc
  2f91be:	589a      	ldr	r2, [r3, r2]
  2f91c0:	3208      	adds	r2, #8
  2f91c2:	6002      	str	r2, [r0, #0]
  2f91c4:	4a08      	ldr	r2, [pc, #32]	(2f91e8 <_ZN14ScriptCommands13VehicleBounceD0Ev+0x34>)
  2f91c6:	589a      	ldr	r2, [r3, r2]
  2f91c8:	3208      	adds	r2, #8
  2f91ca:	6082      	str	r2, [r0, #8]
  2f91cc:	69c0      	ldr	r0, [r0, #28]
  2f91ce:	2800      	cmp	r0, #0
  2f91d0:	d001      	beq.n	2f91d6 <_ZN14ScriptCommands13VehicleBounceD0Ev+0x22>
  2f91d2:	f788 f921 	bl	281418 <_ZdaPv>
  2f91d6:	1c20      	adds	r0, r4, #0
  2f91d8:	f788 f924 	bl	281424 <_ZdlPv>
  2f91dc:	1c20      	adds	r0, r4, #0
  2f91de:	bd10      	pop	{r4, pc}
  2f91e0:	0037a9c8 	.word	0x0037a9c8
  2f91e4:	0000234c 	.word	0x0000234c
  2f91e8:	00001e6c 	.word	0x00001e6c
