/* _ZN14ScriptCommands18VehicleChasePlayerD0Ev
 * ScriptCommands::VehicleChasePlayer::~VehicleChasePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57424
 * Address: 0x002f50d5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57424
 * Status: analysis listing
 */

002f50d4 <_ZN14ScriptCommands18VehicleChasePlayerD0Ev>:
  2f50d4:	b510      	push	{r4, lr}
  2f50d6:	4b09      	ldr	r3, [pc, #36]	(2f50fc <_ZN14ScriptCommands18VehicleChasePlayerD0Ev+0x28>)
  2f50d8:	4a09      	ldr	r2, [pc, #36]	(2f5100 <_ZN14ScriptCommands18VehicleChasePlayerD0Ev+0x2c>)
  2f50da:	1c04      	adds	r4, r0, #0
  2f50dc:	447b      	add	r3, pc
  2f50de:	589a      	ldr	r2, [r3, r2]
  2f50e0:	1c13      	adds	r3, r2, #0
  2f50e2:	3308      	adds	r3, #8
  2f50e4:	323c      	adds	r2, #60
  2f50e6:	6003      	str	r3, [r0, #0]
  2f50e8:	6082      	str	r2, [r0, #8]
  2f50ea:	3008      	adds	r0, #8
  2f50ec:	f7fa fc5a 	bl	2ef9a4 <_ZN4Data18VehicleChasePlayerD2Ev>
  2f50f0:	1c20      	adds	r0, r4, #0
  2f50f2:	f78c f997 	bl	281424 <_ZdlPv>
  2f50f6:	1c20      	adds	r0, r4, #0
  2f50f8:	bd10      	pop	{r4, pc}
  2f50fa:	46c0      	nop			(mov r8, r8)
  2f50fc:	0037eaa8 	.word	0x0037eaa8
  2f5100:	000026bc 	.word	0x000026bc
