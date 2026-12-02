/* _ZN14ScriptCommands18VehicleChasePlayerD1Ev
 * ScriptCommands::VehicleChasePlayer::~VehicleChasePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64969
 * Address: 0x002ef9e9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64969
 * Status: analysis listing
 */

002ef9e8 <_ZN14ScriptCommands18VehicleChasePlayerD1Ev>:
  2ef9e8:	b510      	push	{r4, lr}
  2ef9ea:	4b07      	ldr	r3, [pc, #28]	(2efa08 <_ZN14ScriptCommands18VehicleChasePlayerD1Ev+0x20>)
  2ef9ec:	4a07      	ldr	r2, [pc, #28]	(2efa0c <_ZN14ScriptCommands18VehicleChasePlayerD1Ev+0x24>)
  2ef9ee:	1c04      	adds	r4, r0, #0
  2ef9f0:	447b      	add	r3, pc
  2ef9f2:	589a      	ldr	r2, [r3, r2]
  2ef9f4:	1c13      	adds	r3, r2, #0
  2ef9f6:	3308      	adds	r3, #8
  2ef9f8:	323c      	adds	r2, #60
  2ef9fa:	6003      	str	r3, [r0, #0]
  2ef9fc:	6082      	str	r2, [r0, #8]
  2ef9fe:	3008      	adds	r0, #8
  2efa00:	f7ff ffd0 	bl	2ef9a4 <_ZN4Data18VehicleChasePlayerD2Ev>
  2efa04:	1c20      	adds	r0, r4, #0
  2efa06:	bd10      	pop	{r4, pc}
  2efa08:	00384194 	.word	0x00384194
  2efa0c:	000026bc 	.word	0x000026bc
